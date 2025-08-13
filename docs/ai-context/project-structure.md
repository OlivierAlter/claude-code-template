# Project Structure & Architecture

This document provides AI context about the project's architecture, patterns, and organizational principles.

## Architecture Overview

### Design Principles
- **Separation of Concerns**: Clear boundaries between different responsibilities
- **Single Responsibility**: Each module/component has one primary purpose
- **Dependency Injection**: Loosely coupled components for better testability
- **Configuration over Convention**: Explicit configuration for clarity

### Project Layout
```
project-root/
├── src/                          # Source code
│   ├── components/              # Reusable UI components
│   ├── services/                # Business logic and API calls
│   ├── utils/                   # Helper functions and utilities
│   ├── types/                   # Type definitions
│   └── config/                  # Application configuration
├── tests/                       # Test files
│   ├── unit/                    # Unit tests
│   ├── integration/             # Integration tests
│   └── e2e/                     # End-to-end tests
├── docs/                        # Documentation
│   ├── api/                     # API documentation
│   ├── architecture/            # Architecture decisions
│   └── ai-context/              # AI-specific context files
├── config/                      # Build and deployment config
├── .claude/                     # Claude Code configuration
│   ├── agents/                  # Sub-agent definitions
│   └── commands/                # Custom commands
└── public/                      # Static assets
```

## Coding Patterns & Conventions

### Module Structure
Each module should follow this pattern:
```
module-name/
├── index.ts                     # Public API exports
├── types.ts                     # Type definitions
├── service.ts                   # Core business logic
├── utils.ts                     # Module-specific utilities
└── __tests__/                   # Module tests
    ├── service.test.ts
    └── utils.test.ts
```

### Import Organization
1. External library imports
2. Internal absolute imports (from src/)
3. Relative imports
4. Type-only imports (when using TypeScript)

### Error Handling Patterns
- Use Result types or Error classes for expected errors
- Implement global error boundaries for unexpected errors
- Log errors with appropriate context and severity levels
- Provide user-friendly error messages

### State Management
- Local component state for UI-specific data
- Context API for shared application state
- External state management (Redux/Zustand) for complex state
- Server state management (React Query/SWR) for API data

## Data Flow Architecture

### Request/Response Cycle
1. **User Interaction** → Component Event Handler
2. **Event Handler** → Service Layer Call
3. **Service Layer** → API Client/Data Access
4. **Response Processing** → State Update
5. **State Update** → UI Re-render

### Component Communication
- **Props**: Parent to child data flow
- **Callbacks**: Child to parent communication
- **Context**: Cross-component shared state
- **Events**: Decoupled component communication

## Testing Strategy

### Test Pyramid
- **Unit Tests (70%)**: Individual functions and components
- **Integration Tests (20%)**: Component interactions and API integration
- **E2E Tests (10%)**: Complete user workflows

### Testing Patterns
- **Arrange-Act-Assert**: Structure for clear test organization
- **Given-When-Then**: BDD-style test descriptions
- **Test Doubles**: Mocks, stubs, and fakes for isolation
- **Page Object Model**: For E2E test maintainability

## Performance Considerations

### Optimization Strategies
- **Code Splitting**: Lazy load routes and components
- **Memoization**: Cache expensive computations
- **Virtualization**: Handle large lists efficiently
- **Bundle Analysis**: Monitor and optimize bundle sizes

### Monitoring Points
- Core Web Vitals (LCP, FID, CLS)
- API response times
- Error rates and types
- User interaction metrics

## Security Architecture

### Authentication & Authorization
- JWT token-based authentication
- Role-based access control (RBAC)
- Secure token storage (httpOnly cookies)
- Token refresh strategies

### Data Security
- Input validation and sanitization
- SQL injection prevention (parameterized queries)
- XSS protection (output encoding)
- CSRF protection (CSRF tokens)

## Development Workflow

### Branch Strategy
- `main`: Production-ready code
- `develop`: Integration branch for features
- `feature/*`: Individual feature development
- `hotfix/*`: Critical production fixes

### Code Review Process
1. Create feature branch from develop
2. Implement feature with tests
3. Run linting and type checking
4. Create pull request with description
5. Code review and automated testing
6. Merge after approval

This structure provides consistent patterns that AI agents can understand and follow when working with the codebase.