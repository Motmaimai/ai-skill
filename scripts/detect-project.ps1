param([string]$ProjectRoot = '.')
. "$PSScriptRoot/common.ps1"
$root = (Resolve-Path -LiteralPath $ProjectRoot).Path
$patterns = @{
    'artisan' = 'PHP/Laravel entry point'; 'composer.lock' = 'Composer'; 'package-lock.json' = 'npm'
    'pnpm-lock.yaml' = 'pnpm'; 'yarn.lock' = 'Yarn'; 'bun.lock' = 'Bun'; 'bun.lockb' = 'Bun'
    'pyproject.toml' = 'Python'; 'Cargo.toml' = 'Rust/Cargo'; 'go.mod' = 'Go'
    'Gemfile' = 'Ruby/Bundler'; 'pom.xml' = 'Java/Maven'; 'global.json' = '.NET SDK'
    'app/Filament' = 'Filament admin'; 'app/Livewire' = 'Livewire components'
    'routes/api.php' = 'Laravel API routes'; 'routes/web.php' = 'Laravel web routes'
    'config/auth.php' = 'Laravel authentication configuration'; 'database/migrations' = 'Migrations'
    'src' = 'Source directory'; 'apps' = 'Possible monorepo applications'; 'tests' = 'Tests'
    'AGENTS.md' = 'Project conventions'; 'CLAUDE.md' = 'Project conventions'
}
$evidence = @(
    foreach ($name in $patterns.Keys | Sort-Object) {
        if (Test-Path -LiteralPath (Join-Path $root $name)) { [pscustomobject]@{ Path = $name; Signal = $patterns[$name] } }
    }
    foreach ($name in 'package.json','composer.json') {
        $manifest = Read-Json (Join-Path $root $name)
        if (!$manifest) { continue }
        if ($name -eq 'package.json') {
            [pscustomobject]@{ Path = $name; Signal = 'JavaScript package manifest' }
            $engines = $manifest.PSObject.Properties['engines']
            if ($engines -and $engines.Value) {
                $node = $engines.Value.PSObject.Properties['node']
                if ($node -and $node.Value) { [pscustomobject]@{ Path = $name; Signal = "Node.js engine: $($node.Value)" } }
            }
            $type = $manifest.PSObject.Properties['type']
            if ($type -and $type.Value -in @('module','commonjs')) {
                [pscustomobject]@{ Path = $name; Signal = "Module type: $($type.Value)" }
            }
        }
        $deps = foreach ($field in 'dependencies','devDependencies','require','require-dev') {
            $property = $manifest.PSObject.Properties[$field]
            if ($property -and $property.Value) { $property.Value.PSObject.Properties.Name }
        }
        foreach ($dep in $deps | Sort-Object -Unique) {
            if ($dep -match '^(php$|laravel/|filament/|livewire/|react$|vue$|next$|vite$|express$|fastify$|@nestjs/|tailwindcss$|mysql2$|mariadb$|pg$|mongodb$|mongoose$|better-sqlite3$|passport$|next-auth$)') {
                [pscustomobject]@{ Path = $name; Signal = "Dependency: $dep" }
            }
        }
    }
)
[pscustomobject]@{ Root = $root; Evidence = $evidence; Note = 'Verify the active database, authentication, package manager, modules and conventions from targeted config keys and entry points. Never print secrets.' } | ConvertTo-Json -Depth 5
