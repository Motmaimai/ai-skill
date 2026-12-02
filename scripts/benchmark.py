"""Measure how much tool output is needed to recover the same synthetic events."""
import argparse
import json
import math
import os
from pathlib import Path
import re
import shutil
import statistics
import subprocess
import tempfile
import time


EVENT = re.compile(rb"CCGR_ERROR_[0-9]{4}")
EXPECTED = [f"CCGR_ERROR_{index:04d}".encode() for index in range(250, 3001, 250)]


def fixture():
    for index in range(1, 3001):
        if index % 250 == 0:
            yield f"CCGR_ERROR_{index:04d} request failed\n".encode()
        else:
            yield f"INFO request {index:04d} completed successfully\n".encode()


def command(args, env=None, cwd=None):
    completed = subprocess.run(args, capture_output=True, timeout=30, env=env, cwd=cwd)
    if completed.returncode:
        error = completed.stderr or completed.stdout
        raise RuntimeError(f"exit {completed.returncode}: {error[-1500:].decode(errors='replace')}")
    return completed.stdout, len(completed.stderr)


def measure(label, operation, runs):
    durations = []
    stdout_sizes = []
    stderr_sizes = []
    for _ in range(runs):
        start = time.perf_counter()
        output, stderr_bytes = operation()
        durations.append((time.perf_counter() - start) * 1000)
        if sorted(EVENT.findall(output)) != EXPECTED:
            return {"mode": label, "status": "FAIL", "reason": "event IDs differed from expected"}
        stdout_sizes.append(len(output))
        stderr_sizes.append(stderr_bytes)
    size = statistics.median(stdout_sizes)
    stderr_bytes = statistics.median(stderr_sizes)
    return {
        "mode": label, "status": "PASS", "stdout_bytes": size, "stderr_bytes": stderr_bytes,
        "stdout_byte_range": [min(stdout_sizes), max(stdout_sizes)],
        "stderr_byte_range": [min(stderr_sizes), max(stderr_sizes)],
        "median_ms": round(statistics.median(durations), 3),
        "approx_output_tokens_bytes_div_4": math.ceil((size + stderr_bytes) / 4),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--runs", type=int, default=5)
    parser.add_argument("--with-rtk", action="store_true")
    parser.add_argument("--write-fixture", type=Path)
    parser.add_argument("--context-output", type=Path, help="Raw Context Mode tool result for this fixture")
    parser.add_argument("--context-ms", type=float, help="Measured wall time of the captured Context Mode call")
    args = parser.parse_args()
    if args.runs < 1:
        parser.error("--runs must be positive")
    if args.context_ms is not None and (not args.context_output or not math.isfinite(args.context_ms) or args.context_ms < 0):
        parser.error("--context-ms requires --context-output and a finite nonnegative duration")
    if args.write_fixture:
        with args.write_fixture.open("xb") as output:
            output.writelines(fixture())
        return 0

    with tempfile.TemporaryDirectory(prefix="ccgr-benchmark-") as tmp:
        path = Path(tmp) / "events.log"
        path.write_bytes(b"".join(fixture()))

        def selective():
            with path.open("rb") as source:
                return b"".join(line for line in source if EVENT.search(line)), 0

        modes = [
            ("raw-file", lambda: (path.read_bytes(), 0)),
            ("selective-file", selective),
        ]
        results = []
        rg = shutil.which("rg")
        if rg:
            modes.append(("native-rg", lambda: command([rg, "--no-config", "--color=never", "CCGR_ERROR_", path.name], cwd=tmp)))
        else:
            results.append({"mode": "native-rg", "status": "SKIP", "reason": "rg unavailable"})
        rtk = shutil.which("rtk") if args.with_rtk else None
        env = {**os.environ, "RTK_DB_PATH": str(Path(tmp) / "rtk.db"), "NO_COLOR": "1"}
        if rtk and rg:
            modes.append(("rtk-rg", lambda: command([rtk, "rg", "CCGR_ERROR_", path.name], env, tmp)))
        else:
            results.append({"mode": "rtk-rg", "status": "SKIP", "reason": "opt-in, RTK and rg required"})
        for label, operation in modes:
            try:
                results.append(measure(label, operation, args.runs))
            except (RuntimeError, OSError, subprocess.TimeoutExpired) as error:
                results.append({"mode": label, "status": "FAIL", "reason": str(error)})
        if rtk and rg:
            try:
                data, _ = command([rtk, "gain", "--format", "json"], env, tmp)
                results.append({"mode": "rtk-gain", "status": "PASS", "statistics": json.loads(data)})
            except (ValueError, RuntimeError, OSError, subprocess.TimeoutExpired) as error:
                results.append({"mode": "rtk-gain", "status": "FAIL", "reason": str(error)})
        if args.context_output:
            row = measure("context-mode", lambda: (args.context_output.read_bytes(), 0), 1)
            row.pop("median_ms", None)
            row["captured_call_ms"] = args.context_ms
            results.append(row)
        else:
            results.append({"mode": "context-mode", "status": "SKIP", "reason": "requires a captured MCP tool reply"})
    print(json.dumps(results, indent=2))
    return int(any(result["status"] == "FAIL" for result in results))


if __name__ == "__main__":
    raise SystemExit(main())
