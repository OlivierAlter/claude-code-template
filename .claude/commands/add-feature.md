Implement new feature: $ARGUMENTS

## Feature Development with Sub-Agents

Coordinate specialized sub-agents for comprehensive feature development:
- **@test-writer**: TDD guidance and test creation
- **@code-reviewer**: Code quality and architecture validation
- **@security-reviewer**: Security impact assessment
- **@performance-optimizer**: Performance considerations
- **@accessibility-auditor**: Accessibility compliance (for UI features)

## Development Workflow

1. **Requirements Analysis**
   - Understand feature requirements and acceptance criteria
   - Research existing codebase for similar patterns
   - Identify which sub-agents to involve based on feature type

2. **Design & Planning**
   - Design implementation approach with @code-reviewer
   - Security considerations with @security-reviewer
   - Performance planning with @performance-optimizer
   - Accessibility requirements with @accessibility-auditor

3. **TDD Implementation**
   - Work with @test-writer for test-first development
   - Create or update data models/types as needed
   - Implement core functionality following TDD principles
   - Ensure comprehensive test coverage (unit, integration, e2e)

4. **Quality Assurance**
   - Code review with @code-reviewer for architecture compliance
   - Security validation with @security-reviewer
   - Performance testing with @performance-optimizer
   - Accessibility audit with @accessibility-auditor

5. **Documentation & Integration**
   - Update relevant documentation and README
   - Run full test suite and linting
   - Create conventional commit message
   - Coordinate any cross-team impacts

## Quality Gates
- Architecture patterns followed
- Security implications addressed
- Performance impact evaluated
- Accessibility standards met
- Comprehensive test coverage
- Documentation updated