# Choosing a project profile

| Project | Starting scope |
| --- | --- |
| Public site, company site or blog | website-basic. Keep only the public modules the brief supports. |
| Public SaaS, booking site or site with accounts | website-business for the public area. Plan tenancy and booking availability independently. |
| Ecommerce or marketplace | ecommerce for catalog, order and payment flows. Model seller isolation and reconciliation separately for marketplaces. |
| Internal SaaS, internal app or MES/ERP | internal-system for permissions, activity history and domain workflows. |
| API-only | api-only for contracts, identity, validation and rate limiting. |
| Desktop | Choose runtime, local data boundaries, update strategy and deployment per platform. |

If the toolkit checkout is available, run its `scripts/profile.ps1 -Name <profile>` to resolve inheritance and checklists. Confirm the requested module list before implementing.
