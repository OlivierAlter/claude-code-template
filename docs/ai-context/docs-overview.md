# Documentation Overview

This document provides a comprehensive guide to the project's documentation structure and serves as a central reference for AI agents working with the codebase.

## Documentation Philosophy

### Principles
- **Living Documentation**: Documentation that evolves with the code
- **Context-Driven**: Different audiences need different levels of detail
- **Searchable**: Easy to find relevant information quickly
- **Actionable**: Documentation should enable action, not just understanding

### Documentation Types
1. **Code Documentation**: Inline comments and docstrings
2. **API Documentation**: Endpoint specifications and examples
3. **Architecture Documentation**: High-level system design
4. **User Documentation**: How-to guides and tutorials
5. **AI Context Documentation**: Information specifically for AI agents

## Document Structure & Organization

### Primary Documentation Locations

#### `/docs/` - Main Documentation
```
docs/
├── api/                     # API specifications
│   ├── openapi.yaml        # OpenAPI specification
│   ├── authentication.md   # Auth documentation
│   └── examples/           # Request/response examples
├── architecture/           # System design docs
│   ├── decisions/          # Architecture Decision Records (ADRs)
│   ├── diagrams/           # System diagrams and flowcharts
│   └── patterns/           # Design patterns used
├── guides/                 # User and developer guides
│   ├── setup.md           # Getting started guide
│   ├── deployment.md      # Deployment instructions
│   └── troubleshooting.md # Common issues and solutions
└── ai-context/            # AI-specific documentation
    ├── project-structure.md
    ├── coding-standards.md
    └── docs-overview.md    # This file
```

#### `/README.md` - Project Overview
Central entry point containing:
- Project description and purpose
- Quick start instructions
- Key features overview
- Links to detailed documentation

#### Inline Code Documentation
```typescript
/**
 * Calculates the total price including tax and discounts
 * @param basePrice - The original price before modifications
 * @param taxRate - Tax rate as decimal (0.1 = 10%)
 * @param discountCode - Optional discount code to apply
 * @returns Final price after tax and discounts
 * @throws {ValidationError} When basePrice is negative
 * @example
 * ```typescript
 * const total = calculateTotalPrice(100, 0.08, 'SAVE10');
 * console.log(total); // 97.20
 * ```
 */
function calculateTotalPrice(
  basePrice: number, 
  taxRate: number, 
  discountCode?: string
): number {
  // Implementation...
}
```

## AI Context Documentation

### Purpose
The `docs/ai-context/` directory contains documentation specifically designed to provide AI agents with the context they need to work effectively with the codebase.

### Key Files

#### `project-structure.md`
- Architecture overview and design principles
- Directory structure and organization
- Module patterns and conventions
- Data flow and component communication
- Testing and deployment strategies

#### `coding-standards.md`
- Language-specific coding conventions
- Component and function patterns
- Testing standards and practices
- API design guidelines
- Security and performance standards

#### `docs-overview.md` (This File)
- Documentation organization and structure
- How to find and use different types of documentation
- Documentation maintenance guidelines
- AI agent guidance for documentation tasks

### AI Agent Guidelines

#### When Creating Documentation
1. **Follow Established Patterns**: Use existing documentation as templates
2. **Maintain Consistency**: Match the tone and structure of existing docs
3. **Provide Examples**: Include code examples and use cases
4. **Link Related Content**: Cross-reference related documentation
5. **Update Indexes**: Update overview documents when adding new docs

#### When Updating Documentation
1. **Check Dependencies**: Ensure changes don't break documentation links
2. **Maintain Version Alignment**: Keep docs in sync with code changes
3. **Preserve Context**: Don't remove valuable context when editing
4. **Test Examples**: Verify code examples still work
5. **Update Timestamps**: Mark when documentation was last updated

## Documentation Maintenance

### Automated Processes
- **API Documentation**: Generated from OpenAPI specifications
- **Type Documentation**: Generated from TypeScript interfaces
- **Dependency Documentation**: Updated via automated scripts
- **Link Checking**: Automated validation of internal and external links

### Manual Maintenance Tasks
- Architecture Decision Records (ADRs) for significant changes
- User guide updates for new features
- Troubleshooting guide updates based on support issues
- Performance benchmark updates

### Review Process
1. **Technical Review**: Accuracy and completeness check
2. **Editorial Review**: Grammar, clarity, and consistency
3. **User Testing**: Validation with actual users
4. **Stakeholder Approval**: Sign-off from relevant teams

## Documentation Standards

### Writing Style
- **Clear and Concise**: Avoid unnecessary jargon
- **Active Voice**: Use active voice when possible
- **Present Tense**: Describe current state, not past or future
- **Consistent Terminology**: Use established terms throughout
- **Inclusive Language**: Ensure documentation is accessible to all

### Formatting Guidelines
- **Headings**: Use hierarchical heading structure (H1 → H6)
- **Code Blocks**: Include language specification for syntax highlighting
- **Lists**: Use bullet points for unordered items, numbers for sequences
- **Links**: Use descriptive link text, not "click here"
- **Images**: Include alt text and captions

### Content Requirements
- **Purpose Statement**: What this document covers and why
- **Prerequisites**: What readers need to know beforehand
- **Step-by-Step Instructions**: Clear, actionable steps
- **Examples**: Real-world usage examples
- **Troubleshooting**: Common issues and solutions

## Finding Information

### Quick Reference
- **Setup Instructions**: `/README.md` and `/docs/guides/setup.md`
- **API Reference**: `/docs/api/`
- **Architecture Overview**: `/docs/ai-context/project-structure.md`
- **Coding Standards**: `/docs/ai-context/coding-standards.md`
- **Troubleshooting**: `/docs/guides/troubleshooting.md`

### Search Strategies
1. **Global Search**: Use IDE or command-line tools to search across all docs
2. **Keyword Scanning**: Look for specific terms in relevant directories
3. **Link Following**: Follow cross-references to related content
4. **Version History**: Check git history for documentation changes
5. **Issue Tracking**: Search issues for documentation discussions

### When Documentation is Missing
1. **Check Recent Changes**: Documentation might be in development
2. **Look at Code**: Sometimes the code is self-documenting
3. **Ask the Team**: Reach out to developers or maintainers
4. **Create Placeholder**: Document what you've learned for others
5. **Follow Up**: Ensure proper documentation gets created

## Integration with Development Workflow

### Documentation in Pull Requests
- Update relevant documentation when making code changes
- Include documentation changes in the same PR as code changes
- Review documentation changes as part of code review process
- Ensure examples and tutorials still work with changes

### Continuous Documentation
- Document decisions as they're made (ADRs)
- Update user guides when adding features
- Maintain API documentation with code changes
- Keep troubleshooting guides current with known issues

This overview ensures that both human developers and AI agents can effectively navigate and contribute to the project's documentation ecosystem.