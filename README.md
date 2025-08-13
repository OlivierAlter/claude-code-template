# Project Template

This template provides a comprehensive setup for new projects using Claude Code best practices.

## Getting Started

### Quick Start
1. Copy this template to your new project directory
2. Run the initialization script: `./init-project.sh`
3. Follow the interactive setup to customize your project
4. Install dependencies based on your chosen technology stack
5. Run `/init` in Claude Code to analyze your codebase
6. Set up GitHub integration with `/install-github-app`

### Manual Setup (Alternative)
If you prefer manual configuration:
1. Update the `CLAUDE.md` file with project-specific information
2. Copy and customize configuration files from templates
3. Install dependencies and set up your development environment

## Template Structure

```
NewProjectTemplate/
├── CLAUDE.md                     # Main Claude Code configuration
├── .claude/
│   ├── agents/                   # Native Claude Code sub-agents
│   │   ├── security-reviewer.md  # Security vulnerability analysis
│   │   ├── test-writer.md        # Test creation and TDD guidance
│   │   ├── code-reviewer.md      # Code quality review
│   │   ├── performance-optimizer.md # Performance optimization
│   │   └── accessibility-auditor.md # Accessibility compliance
│   └── commands/                 # Custom Claude Code commands
│       ├── fix-github-issue.md   # GitHub issue resolution workflow
│       ├── security-review.md    # Security review checklist
│       ├── code-review.md        # Code review guidelines
│       ├── add-feature.md        # Feature implementation workflow
│       └── refactor.md           # Code refactoring process
├── docs/
│   └── ai-context/              # AI context documentation
│       ├── project-structure.md # Architecture and patterns
│       ├── coding-standards.md  # Code standards and conventions
│       └── docs-overview.md     # Documentation guide
├── docker/                      # Docker development templates
│   ├── Dockerfile.dev.template  # Development container
│   ├── Dockerfile.prod.template # Production container
│   └── docker-compose.yml.template # Local development stack
├── init-project.sh              # Interactive project initialization
├── *.template                   # Configuration file templates
└── README.md                    # This file
```

## Project Initialization

### Automated Setup (Recommended)
The `init-project.sh` script provides an interactive setup process:

1. **Project Configuration**: Name, description, technology stack
2. **Technology Selection**: Node.js/TypeScript, Python, Go, Java, or custom
3. **Framework Selection**: React, Next.js, Express, Fastify, or none
4. **Development Tools**: Package manager, linting, formatting preferences
5. **File Generation**: Creates all configuration files automatically
6. **Project Structure**: Sets up appropriate directory structure

### Supported Technology Stacks
- **Node.js + TypeScript**: Full TypeScript setup with Jest, ESLint, Prettier
- **Node.js + JavaScript**: Modern JavaScript with ES modules
- **Python**: Python 3.8+ with pytest, black, flake8
- **Go**: Go 1.21+ with standard project layout
- **Java**: Java 11+ with Maven/Gradle structure
- **Custom**: Minimal setup for other technologies

### Manual Customization
If you need to customize after initialization:

#### CLAUDE.md Updates
- **Commands**: Replace with your actual build/dev/test commands
- **Project Structure**: Update with your actual directory structure
- **Development Environment**: Specify versions and tools
- **Dependencies**: Add project-specific dependency guidelines

### Sub-Agents
The `.claude/agents/` directory contains specialized AI assistants:
- **@security-reviewer**: Security vulnerability analysis and compliance
- **@test-writer**: Test creation, TDD guidance, and coverage analysis
- **@code-reviewer**: Code quality review and architecture validation
- **@performance-optimizer**: Performance analysis and optimization
- **@accessibility-auditor**: Accessibility compliance and WCAG validation

### Custom Commands
The `.claude/commands/` directory contains reusable workflow templates that coordinate sub-agents:
- Use `/project:fix-github-issue <issue-number>` to follow GitHub issue resolution workflow
- Use `/project:security-review <area>` to perform security analysis with @security-reviewer
- Use `/project:code-review <file-or-component>` to conduct multi-agent code reviews
- Use `/project:add-feature <feature-description>` to implement features with TDD
- Use `/project:refactor <target>` to refactor code with quality validation

## Configuration Templates

The template includes pre-configured files for common development tools:

### Core Configuration
- **package.json**: Node.js project configuration with scripts and dependencies
- **.gitignore**: Comprehensive exclusion patterns for different tech stacks
- **.env.example**: Environment variable templates with security best practices
- **tsconfig.json**: TypeScript configuration with modern settings
- **jest.config.js**: Jest testing framework setup with coverage thresholds

### Code Quality
- **.eslintrc.js**: ESLint configuration with TypeScript support
- **.prettierrc**: Code formatting rules for consistent style
- **VS Code Settings**: Editor configuration for optimal development experience

### Development Environment
- **Dockerfile.dev**: Development container with hot reloading
- **Dockerfile.prod**: Optimized production container
- **docker-compose.yml**: Full local development stack with database

## Best Practices Included

- **Multi-Agent Architecture**: Specialized sub-agents for different aspects of development
- **Automated Project Setup**: Interactive initialization with technology-specific configurations
- **Security-first approach**: Built-in security review processes with @security-reviewer
- **Test-driven development**: TDD workflows with @test-writer guidance
- **Code quality**: Comprehensive review criteria with @code-reviewer
- **Performance optimization**: Performance analysis with @performance-optimizer
- **Accessibility**: WCAG compliance with @accessibility-auditor
- **Documentation**: AI context management and comprehensive documentation standards
- **Git conventions**: Structured commit and branching guidelines
- **Container Support**: Docker development and production configurations

## GitHub Integration

After setting up GitHub integration:
1. Add `ANTHROPIC_API_KEY` to your repository secrets
2. Merge the auto-generated workflow PR
3. Use `@claude` mentions in PRs and issues for automated assistance

## Team Collaboration

- **Share Sub-Agents**: Commit the `.claude/agents/` directory to share specialized AI assistants
- **Workflow Consistency**: Commit `.claude/commands/` for consistent team workflows
- **Context Management**: Use `docs/ai-context/` for shared AI knowledge
- **Documentation Evolution**: Update `CLAUDE.md` as your project evolves
- **Hierarchical Context**: Use subdirectory `CLAUDE.md` files for specific contexts
- **Team Standards**: Establish coding standards in `docs/ai-context/coding-standards.md`

## Using Sub-Agents

### Getting Started with Sub-Agents
1. **Access Sub-Agents**: Use `/agents` command to see available sub-agents
2. **Invoke Specialists**: Use `@agent-name` to invoke specific sub-agents
3. **Multi-Agent Workflows**: Commands automatically coordinate relevant sub-agents
4. **Context Sharing**: Sub-agents automatically load project context from `docs/ai-context/`

### Sub-Agent Best Practices
- **Focused Responsibilities**: Each sub-agent has a specific domain of expertise
- **Intelligent Selection**: Claude automatically selects appropriate sub-agents based on context
- **Separate Context**: Sub-agents maintain separate conversation windows for context efficiency
- **Team Sharing**: Sub-agent configurations are version controlled and shared across the team

## Security Note

- Never commit API keys or sensitive data
- Always review AI-generated code before merging
- Implement mandatory security reviews for production code
- Use automated vulnerability scanning in your CI/CD pipeline