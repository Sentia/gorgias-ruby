# Changelog

## [0.1.0] - 2026-03-10

### Added

- Initial release of `gorgias-ruby`
- `Gorgias::Client` with support for global and per-instance configuration
- Resource classes for all major Gorgias API endpoints:
  - Account, Customers, Events, Files, Integrations, Jobs, Macros, Rules
  - Satisfaction Surveys, Search, Statistics, Tags, Tickets, Ticket Messages
  - Users, Views, Widgets
- `Gorgias::Object` for method-style and hash-style attribute access on API responses
- Full error hierarchy (`APIError`, `AuthenticationError`, `NotFoundError`, `RateLimitError`, etc.)
- Basic auth via domain + username + API key
- Multipart file upload support via `faraday-multipart`
