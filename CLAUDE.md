# Project Guidelines

## Code Style
- Use ES modules (import/export) syntax, not CommonJS (require)
- Destructure imports when possible (eg. import { foo } from 'bar')
- Always run `prettier` on newly created files
- Always run linting and type checking before commits
- Follow existing code patterns and conventions in the codebase

## Commands
- `npm run build`: Build the project
- `npm run dev`: Start development server
- `npm run test`: Run test suite
- `npm run typecheck`: Run the typechecker
- `npm run lint`: Run linter
- `npm run lint:fix`: Auto-fix linting issues

## Workflow
- Research and plan before coding implementation
- Use Test-Driven Development (TDD) approach when possible
- Always typecheck and lint when done making changes
- Run tests to ensure no breaking changes
- Create meaningful commit messages following conventional format
- Request code review for security-sensitive changes

## Security Best Practices
- Never commit secrets, API keys, or sensitive data
- Always validate user inputs and sanitize data
- Use parameterized queries for database operations
- Implement proper authentication and authorization
- Run security scans before production deployment

## Project Structure
- `src/` - Source code
- `tests/` - Test files
- `docs/` - Documentation
  - `docs/ai-context/` - AI context and project patterns
- `config/` - Configuration files
- `.claude/commands/` - Custom Claude Code commands
- `.claude/agents/` - Native Claude Code sub-agents

## Git Conventions
- Use descriptive branch names (feature/add-login, fix/user-validation)
- Write clear commit messages with scope and description
- Use conventional commits format: type(scope): description
- Squash commits before merging to main
- Always pull latest changes before starting new work

## Development Environment
- Node.js version: [specify version]
- Package manager: [npm/yarn/pnpm]
- IDE extensions: [list recommended extensions]
- Required tools: [list any required tools]

## Dependencies
- Check existing dependencies before adding new ones
- Prefer well-maintained libraries with good documentation
- Keep dependencies up to date with security patches
- Document any critical dependencies and their purpose

## Testing Strategy
- Write unit tests for business logic
- Integration tests for API endpoints
- E2E tests for critical user flows
- Aim for meaningful test coverage, not just high percentages
- Mock external dependencies in tests

## Performance Guidelines
- Optimize for Core Web Vitals
- Use lazy loading for non-critical resources
- Implement proper caching strategies
- Monitor bundle size and performance metrics
- Profile and optimize bottlenecks

## Accessibility
- Follow WCAG 2.1 AA guidelines
- Use semantic HTML elements
- Provide proper ARIA labels and descriptions
- Ensure keyboard navigation support
- Test with screen readers

## Sub-Agents Configuration
- Use native Claude Code sub-agents for specialized tasks
- Store project sub-agents in `.claude/agents/` directory
- Create focused sub-agents with single responsibilities
- Use `/agents` command to create and manage sub-agents
- Let Claude intelligently select appropriate sub-agents
- Share sub-agents with team by committing to version control

## Available Sub-Agents
- `security-reviewer` - Security vulnerability analysis
- `test-writer` - Test creation and TDD guidance
- `code-reviewer` - Code quality and best practices review
- `performance-optimizer` - Performance analysis and optimization
- `accessibility-auditor` - Accessibility compliance checking

## Documentation
- Update README.md with setup instructions
- Document API endpoints and data models
- Include code examples for complex functions
- Maintain changelog for version updates
- Document any unusual or non-obvious code patterns
- Keep AI context documentation in `docs/ai-context/` updated