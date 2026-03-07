# Changelog

All notable changes to the BessAI Ruby SDK will be documented in this file.

## [0.1.0] - 2025-07-09

### Added
- Initial release
- 10 resource modules: Agents, Calls, PhoneNumbers, BatchCalls, Workflows, Analytics, Billing, Config, KnowledgeBases, APIKeys
- Full API coverage with ~95 methods
- HTTP client with automatic retry and exponential backoff
- WebSocket streaming client for real-time call events
- Typed response structs for all API responses
- Environment variable configuration (`BESSAI_API_KEY`, `BESSAI_BASE_URL`)
- Comprehensive error hierarchy mapping HTTP status codes
- File upload support for agent import, workflow import, and knowledge base documents
