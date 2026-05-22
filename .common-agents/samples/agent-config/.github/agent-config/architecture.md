# Architecture Notes

Document the architecture rules the agent should enforce.

## Layers
Example:

- API/controller layer: request parsing, response mapping only.
- Service layer: business logic and orchestration.
- Repository/data layer: database access only.
- Integration layer: external systems and adapters.

## Allowed Dependencies
Example:

- API may call service.
- Service may call repository and integration adapters.
- Repository must not call API/controller.

## Restricted Patterns
- No direct database access from controller/UI layer.
- No hard-coded secrets.
- No business logic inside route definitions.
