Please analyze and fix the GitHub issue: $ARGUMENTS

## Workflow with Sub-Agents

Use specialized sub-agents for different aspects of the fix:
- **@security-reviewer**: For security-related issues
- **@test-writer**: For test creation and TDD guidance
- **@code-reviewer**: For code quality validation
- **@performance-optimizer**: For performance-related fixes

## Step-by-Step Process

1. **Issue Analysis**
   - Read the issue description and understand requirements
   - Identify issue type (bug, feature, security, performance)
   - Determine which sub-agents to involve

2. **Research & Planning**
   - Research relevant code files and current implementation
   - Use appropriate sub-agent for specialized analysis
   - Create implementation plan without coding yet

3. **Implementation**
   - Implement solution following project coding standards
   - Consult @code-reviewer for best practices
   - Ensure security compliance with @security-reviewer

4. **Testing**
   - Work with @test-writer to create comprehensive tests
   - Ensure TDD principles are followed
   - Cover edge cases and error scenarios

5. **Quality Assurance**
   - Run linting and type checking
   - Performance validation with @performance-optimizer
   - Final code review with @code-reviewer

6. **Documentation & Commit**
   - Update relevant documentation
   - Create meaningful commit message following conventional format
   - Provide summary of changes made