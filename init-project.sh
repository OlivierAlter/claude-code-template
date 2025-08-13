#!/bin/bash

# Claude Code Project Template Initialization Script
# This script customizes the template for a new project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Helper functions
print_header() {
    echo -e "${BLUE}=====================================${NC}"
    echo -e "${BLUE}  Claude Code Project Initialization${NC}"
    echo -e "${BLUE}=====================================${NC}"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Check if script is run from template directory
check_template_directory() {
    if [[ ! -f "CLAUDE.md" ]] || [[ ! -d ".claude" ]]; then
        print_error "This script must be run from the NewProjectTemplate directory"
        exit 1
    fi
}

# Get user input with validation
get_user_input() {
    print_header
    
    # Project Name
    while [[ -z "$PROJECT_NAME" ]]; do
        read -p "Project name (e.g., my-awesome-app): " PROJECT_NAME
        if [[ ! "$PROJECT_NAME" =~ ^[a-z0-9-]+$ ]]; then
            print_warning "Project name should only contain lowercase letters, numbers, and hyphens"
            PROJECT_NAME=""
        fi
    done
    
    # Project Description
    read -p "Project description (optional): " PROJECT_DESCRIPTION
    if [[ -z "$PROJECT_DESCRIPTION" ]]; then
        PROJECT_DESCRIPTION="A project built with Claude Code"
    fi
    
    # Technology Stack
    echo ""
    print_info "Select your technology stack:"
    echo "1) Node.js + TypeScript"
    echo "2) Node.js + JavaScript"
    echo "3) Python"
    echo "4) Go"
    echo "5) Java"
    echo "6) Other/Custom"
    
    while [[ -z "$TECH_STACK" ]]; do
        read -p "Choose stack (1-6): " choice
        case $choice in
            1) TECH_STACK="typescript" ;;
            2) TECH_STACK="javascript" ;;
            3) TECH_STACK="python" ;;
            4) TECH_STACK="go" ;;
            5) TECH_STACK="java" ;;
            6) TECH_STACK="custom" ;;
            *) print_warning "Please choose a number between 1-6" ;;
        esac
    done
    
    # Node.js specific options
    if [[ "$TECH_STACK" == "typescript" ]] || [[ "$TECH_STACK" == "javascript" ]]; then
        echo ""
        print_info "Node.js configuration:"
        
        # Node.js version
        read -p "Node.js version (default: 18.x): " NODE_VERSION
        NODE_VERSION=${NODE_VERSION:-"18.x"}
        
        # Package manager
        echo "Choose package manager:"
        echo "1) npm"
        echo "2) yarn"
        echo "3) pnpm"
        
        while [[ -z "$PACKAGE_MANAGER" ]]; do
            read -p "Choose package manager (1-3): " pm_choice
            case $pm_choice in
                1) PACKAGE_MANAGER="npm" ;;
                2) PACKAGE_MANAGER="yarn" ;;
                3) PACKAGE_MANAGER="pnpm" ;;
                *) print_warning "Please choose 1, 2, or 3" ;;
            esac
        done
        
        # Framework
        echo ""
        echo "Choose framework (optional):"
        echo "1) React"
        echo "2) Next.js"
        echo "3) Express"
        echo "4) Fastify"
        echo "5) None/Custom"
        
        read -p "Choose framework (1-5, default: 5): " fw_choice
        case ${fw_choice:-5} in
            1) FRAMEWORK="react" ;;
            2) FRAMEWORK="nextjs" ;;
            3) FRAMEWORK="express" ;;
            4) FRAMEWORK="fastify" ;;
            5) FRAMEWORK="none" ;;
        esac
    fi
    
    # Author information
    echo ""
    read -p "Author name (optional): " AUTHOR_NAME
    read -p "Author email (optional): " AUTHOR_EMAIL
    
    # Git repository
    echo ""
    read -p "Git repository URL (optional): " GIT_REPO
    
    # License
    echo ""
    echo "Choose license:"
    echo "1) MIT"
    echo "2) Apache-2.0"
    echo "3) GPL-3.0"
    echo "4) BSD-3-Clause"
    echo "5) Custom/None"
    
    read -p "Choose license (1-5, default: 1): " license_choice
    case ${license_choice:-1} in
        1) LICENSE="MIT" ;;
        2) LICENSE="Apache-2.0" ;;
        3) LICENSE="GPL-3.0" ;;
        4) LICENSE="BSD-3-Clause" ;;
        5) LICENSE="Custom" ;;
    esac
}

# Update CLAUDE.md with project-specific information
update_claude_md() {
    print_info "Updating CLAUDE.md with project configuration..."
    
    # Create backup
    cp CLAUDE.md CLAUDE.md.backup
    
    # Replace template variables
    sed -i.tmp "s/\[specify version\]/$NODE_VERSION/g" CLAUDE.md
    sed -i.tmp "s/\[npm\/yarn\/pnpm\]/$PACKAGE_MANAGER/g" CLAUDE.md
    
    # Add project-specific information at the top
    {
        echo "# $PROJECT_NAME"
        echo ""
        echo "$PROJECT_DESCRIPTION"
        echo ""
        echo "## Project Information"
        echo "- **Technology Stack**: $TECH_STACK"
        if [[ "$TECH_STACK" == "typescript" ]] || [[ "$TECH_STACK" == "javascript" ]]; then
            echo "- **Node.js Version**: $NODE_VERSION"
            echo "- **Package Manager**: $PACKAGE_MANAGER"
            echo "- **Framework**: $FRAMEWORK"
        fi
        [[ -n "$AUTHOR_NAME" ]] && echo "- **Author**: $AUTHOR_NAME"
        [[ -n "$AUTHOR_EMAIL" ]] && echo "- **Author Email**: $AUTHOR_EMAIL"
        [[ -n "$GIT_REPO" ]] && echo "- **Repository**: $GIT_REPO"
        echo "- **License**: $LICENSE"
        echo ""
        echo "---"
        echo ""
        cat CLAUDE.md
    } > CLAUDE.md.new
    
    mv CLAUDE.md.new CLAUDE.md
    rm -f CLAUDE.md.tmp
    
    print_success "CLAUDE.md updated successfully"
}

# Create package.json for Node.js projects
create_package_json() {
    if [[ "$TECH_STACK" != "typescript" ]] && [[ "$TECH_STACK" != "javascript" ]]; then
        return
    fi
    
    print_info "Creating package.json..."
    
    cat > package.json << EOF
{
  "name": "$PROJECT_NAME",
  "version": "1.0.0",
  "description": "$PROJECT_DESCRIPTION",
  "main": "$([ "$TECH_STACK" == "typescript" ] && echo "dist/index.js" || echo "src/index.js")",
  "scripts": {
    "dev": "$([ "$FRAMEWORK" == "nextjs" ] && echo "next dev" || echo "nodemon src/index.$([ "$TECH_STACK" == "typescript" ] && echo "ts" || echo "js")")",
    "build": "$([ "$TECH_STACK" == "typescript" ] && echo "tsc" || echo "echo 'No build step required'")",
    "start": "$([ "$TECH_STACK" == "typescript" ] && echo "node dist/index.js" || echo "node src/index.js")",
    "test": "jest",
    "test:watch": "jest --watch",
    "test:coverage": "jest --coverage",
    "lint": "eslint $([ "$TECH_STACK" == "typescript" ] && echo "src/**/*.{ts,tsx}" || echo "src/**/*.{js,jsx}")",
    "lint:fix": "eslint $([ "$TECH_STACK" == "typescript" ] && echo "src/**/*.{ts,tsx}" || echo "src/**/*.{js,jsx}") --fix",
    "format": "prettier --write $([ "$TECH_STACK" == "typescript" ] && echo "src/**/*.{ts,tsx,json,md}" || echo "src/**/*.{js,jsx,json,md}")",
    "typecheck": "$([ "$TECH_STACK" == "typescript" ] && echo "tsc --noEmit" || echo "echo 'No typecheck needed'")"
  },
  "keywords": [],
  "author": "$([ -n "$AUTHOR_NAME" ] && echo "$AUTHOR_NAME" || echo "")$([ -n "$AUTHOR_EMAIL" ] && echo " <$AUTHOR_EMAIL>" || echo "")",
  "license": "$LICENSE",
  $([ -n "$GIT_REPO" ] && echo "\"repository\": {
    \"type\": \"git\",
    \"url\": \"$GIT_REPO\"
  }," || echo "")
  "engines": {
    "node": ">=$NODE_VERSION"
  },
  "devDependencies": {
    "@types/node": "^20.0.0",
    "nodemon": "^3.0.0",
    "jest": "^29.0.0",
    "eslint": "^8.0.0",
    "prettier": "^3.0.0"$([ "$TECH_STACK" == "typescript" ] && echo ",
    \"typescript\": \"^5.0.0\",
    \"@types/jest\": \"^29.0.0\",
    \"ts-jest\": \"^29.0.0\",
    \"@typescript-eslint/eslint-plugin\": \"^6.0.0\",
    \"@typescript-eslint/parser\": \"^6.0.0\"" || echo "")
  },
  "dependencies": {
    $([ "$FRAMEWORK" == "react" ] && echo "\"react\": \"^18.0.0\",
    \"react-dom\": \"^18.0.0\"," || echo "")
    $([ "$FRAMEWORK" == "nextjs" ] && echo "\"next\": \"^14.0.0\",
    \"react\": \"^18.0.0\",
    \"react-dom\": \"^18.0.0\"," || echo "")
    $([ "$FRAMEWORK" == "express" ] && echo "\"express\": \"^4.18.0\"," || echo "")
    $([ "$FRAMEWORK" == "fastify" ] && echo "\"fastify\": \"^4.0.0\"," || echo "")
    "dotenv": "^16.0.0"
  }
}
EOF
    
    print_success "package.json created"
}

# Create .gitignore
create_gitignore() {
    print_info "Creating .gitignore..."
    
    case $TECH_STACK in
        "typescript"|"javascript")
            cat > .gitignore << 'EOF'
# Dependencies
node_modules/
npm-debug.log*
yarn-debug.log*
yarn-error.log*
lerna-debug.log*

# Runtime data
pids
*.pid
*.seed
*.pid.lock

# Coverage directory used by tools like istanbul
coverage/
*.lcov

# nyc test coverage
.nyc_output

# Dependency directories
jspm_packages/

# TypeScript cache
*.tsbuildinfo

# Optional npm cache directory
.npm

# Optional eslint cache
.eslintcache

# Optional REPL history
.node_repl_history

# Output of 'npm pack'
*.tgz

# Yarn Integrity file
.yarn-integrity

# dotenv environment variables file
.env
.env.test
.env.local
.env.production

# Build outputs
dist/
build/
.next/
out/

# Logs
logs
*.log

# Temporary folders
tmp/
temp/

# Editor directories and files
.vscode/
!.vscode/settings.json
!.vscode/tasks.json
!.vscode/launch.json
!.vscode/extensions.json
.idea/
*.swp
*.swo
*~

# OS generated files
.DS_Store
.DS_Store?
._*
.Spotlight-V100
.Trashes
ehthumbs.db
Thumbs.db

# Claude Code
.claude/local/
.claude/*.local.md

# Testing
coverage/

# Misc
*.tgz
*.tar.gz
EOF
            ;;
        "python")
            cat > .gitignore << 'EOF'
# Byte-compiled / optimized / DLL files
__pycache__/
*.py[cod]
*$py.class

# Distribution / packaging
.Python
build/
develop-eggs/
dist/
downloads/
eggs/
.eggs/
lib/
lib64/
parts/
sdist/
var/
wheels/
*.egg-info/
.installed.cfg
*.egg

# PyInstaller
*.manifest
*.spec

# Virtual environments
venv/
env/
ENV/
.venv/

# IDEs
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Environment variables
.env
.env.local

# Claude Code
.claude/local/
.claude/*.local.md

# Testing
.coverage
.pytest_cache/
htmlcov/

# Logs
*.log
EOF
            ;;
        "go")
            cat > .gitignore << 'EOF'
# Binaries for programs and plugins
*.exe
*.exe~
*.dll
*.so
*.dylib

# Test binary, built with `go test -c`
*.test

# Output of the go coverage tool
*.out

# Go workspace file
go.work

# Dependency directories (remove the comment below to include it)
vendor/

# Environment variables
.env
.env.local

# IDEs
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Claude Code
.claude/local/
.claude/*.local.md

# Build outputs
dist/
build/

# Logs
*.log
EOF
            ;;
        "java")
            cat > .gitignore << 'EOF'
# Compiled class file
*.class

# Log file
*.log

# BlueJ files
*.ctxt

# Mobile Tools for Java (J2ME)
.mtj.tmp/

# Package Files
*.jar
*.war
*.nar
*.ear
*.zip
*.tar.gz
*.rar

# Virtual machine crash logs
hs_err_pid*

# Maven
target/
pom.xml.tag
pom.xml.releaseBackup
pom.xml.versionsBackup
pom.xml.next
release.properties
dependency-reduced-pom.xml
buildNumber.properties
.mvn/timing.properties
.mvn/wrapper/maven-wrapper.jar

# Gradle
.gradle
build/
!gradle/wrapper/gradle-wrapper.jar

# Environment variables
.env
.env.local

# IDEs
.vscode/
.idea/
*.swp
*.swo
.metadata
bin/
tmp/
*.tmp
*.bak
*.swp
*~.nib
local.properties
.settings/
.loadpath
.recommenders
.project
.classpath

# OS
.DS_Store
Thumbs.db

# Claude Code
.claude/local/
.claude/*.local.md
EOF
            ;;
        *)
            cat > .gitignore << 'EOF'
# Environment variables
.env
.env.local

# IDEs
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Claude Code
.claude/local/
.claude/*.local.md

# Build outputs
dist/
build/

# Logs
*.log

# Dependencies
node_modules/
vendor/
target/
EOF
            ;;
    esac
    
    print_success ".gitignore created"
}

# Create TypeScript configuration
create_typescript_config() {
    if [[ "$TECH_STACK" != "typescript" ]]; then
        return
    fi
    
    print_info "Creating TypeScript configuration..."
    
    cat > tsconfig.json << EOF
{
  "compilerOptions": {
    "target": "ES2022",
    "lib": ["ES2022"],
    "module": "commonjs",
    "moduleResolution": "node",
    "esModuleInterop": true,
    "allowSyntheticDefaultImports": true,
    "strict": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true,
    "declaration": true,
    "outDir": "./dist",
    "rootDir": "./src",
    "resolveJsonModule": true,
    "experimentalDecorators": true,
    "emitDecoratorMetadata": true,
    $([ "$FRAMEWORK" == "react" ] || [ "$FRAMEWORK" == "nextjs" ] && echo '"jsx": "react-jsx",' || echo "")
    "baseUrl": "./",
    "paths": {
      "@/*": ["src/*"]
    }
  },
  "include": [
    "src/**/*",
    "tests/**/*"
  ],
  "exclude": [
    "node_modules",
    "dist",
    "**/*.test.ts",
    "**/*.spec.ts"
  ]
}
EOF
    
    print_success "tsconfig.json created"
}

# Create ESLint configuration
create_eslint_config() {
    if [[ "$TECH_STACK" != "typescript" ]] && [[ "$TECH_STACK" != "javascript" ]]; then
        return
    fi
    
    print_info "Creating ESLint configuration..."
    
    if [[ "$TECH_STACK" == "typescript" ]]; then
        cat > .eslintrc.js << 'EOF'
module.exports = {
  root: true,
  env: {
    node: true,
    es2022: true,
    jest: true,
  },
  extends: [
    'eslint:recommended',
    '@typescript-eslint/recommended',
  ],
  parser: '@typescript-eslint/parser',
  parserOptions: {
    ecmaVersion: 2022,
    sourceType: 'module',
  },
  plugins: ['@typescript-eslint'],
  rules: {
    // Code quality
    'no-console': 'warn',
    'no-debugger': 'error',
    'no-unused-vars': 'off',
    '@typescript-eslint/no-unused-vars': ['error', { argsIgnorePattern: '^_' }],
    
    // TypeScript specific
    '@typescript-eslint/explicit-function-return-type': 'warn',
    '@typescript-eslint/no-explicit-any': 'warn',
    '@typescript-eslint/no-non-null-assertion': 'warn',
    
    // Import organization
    'sort-imports': ['error', { ignoreDeclarationSort: true }],
  },
  overrides: [
    {
      files: ['**/*.test.ts', '**/*.spec.ts'],
      rules: {
        '@typescript-eslint/no-explicit-any': 'off',
      },
    },
  ],
};
EOF
    else
        cat > .eslintrc.js << 'EOF'
module.exports = {
  root: true,
  env: {
    node: true,
    es2022: true,
    jest: true,
  },
  extends: ['eslint:recommended'],
  parserOptions: {
    ecmaVersion: 2022,
    sourceType: 'module',
  },
  rules: {
    // Code quality
    'no-console': 'warn',
    'no-debugger': 'error',
    'no-unused-vars': ['error', { argsIgnorePattern: '^_' }],
    
    // Best practices
    'eqeqeq': 'error',
    'no-var': 'error',
    'prefer-const': 'error',
    
    // Import organization
    'sort-imports': ['error', { ignoreDeclarationSort: true }],
  },
};
EOF
    fi
    
    print_success ".eslintrc.js created"
}

# Create Prettier configuration
create_prettier_config() {
    if [[ "$TECH_STACK" != "typescript" ]] && [[ "$TECH_STACK" != "javascript" ]]; then
        return
    fi
    
    print_info "Creating Prettier configuration..."
    
    cat > .prettierrc << 'EOF'
{
  "semi": true,
  "trailingComma": "es5",
  "singleQuote": true,
  "printWidth": 80,
  "tabWidth": 2,
  "useTabs": false,
  "bracketSpacing": true,
  "arrowParens": "avoid",
  "endOfLine": "lf"
}
EOF
    
    cat > .prettierignore << 'EOF'
node_modules/
dist/
build/
coverage/
*.log
.env*
EOF
    
    print_success "Prettier configuration created"
}

# Create Jest configuration
create_jest_config() {
    if [[ "$TECH_STACK" != "typescript" ]] && [[ "$TECH_STACK" != "javascript" ]]; then
        return
    fi
    
    print_info "Creating Jest configuration..."
    
    if [[ "$TECH_STACK" == "typescript" ]]; then
        cat > jest.config.js << 'EOF'
module.exports = {
  preset: 'ts-jest',
  testEnvironment: 'node',
  roots: ['<rootDir>/src', '<rootDir>/tests'],
  testMatch: [
    '**/__tests__/**/*.test.ts',
    '**/?(*.)+(spec|test).ts',
  ],
  transform: {
    '^.+\\.ts$': 'ts-jest',
  },
  collectCoverageFrom: [
    'src/**/*.ts',
    '!src/**/*.d.ts',
    '!src/**/index.ts',
  ],
  coverageDirectory: 'coverage',
  coverageReporters: ['text', 'lcov', 'html'],
  coverageThreshold: {
    global: {
      branches: 70,
      functions: 70,
      lines: 70,
      statements: 70,
    },
  },
  moduleNameMapping: {
    '^@/(.*)$': '<rootDir>/src/$1',
  },
  setupFilesAfterEnv: ['<rootDir>/tests/setup.ts'],
};
EOF
    else
        cat > jest.config.js << 'EOF'
module.exports = {
  testEnvironment: 'node',
  roots: ['<rootDir>/src', '<rootDir>/tests'],
  testMatch: [
    '**/__tests__/**/*.test.js',
    '**/?(*.)+(spec|test).js',
  ],
  collectCoverageFrom: [
    'src/**/*.js',
    '!src/**/index.js',
  ],
  coverageDirectory: 'coverage',
  coverageReporters: ['text', 'lcov', 'html'],
  coverageThreshold: {
    global: {
      branches: 70,
      functions: 70,
      lines: 70,
      statements: 70,
    },
  },
  setupFilesAfterEnv: ['<rootDir>/tests/setup.js'],
};
EOF
    fi
    
    print_success "Jest configuration created"
}

# Create basic project structure
create_project_structure() {
    print_info "Creating project structure..."
    
    case $TECH_STACK in
        "typescript"|"javascript")
            mkdir -p src/{components,services,utils,types,config}
            mkdir -p tests/{unit,integration,e2e}
            mkdir -p public
            
            # Create basic files
            if [[ "$TECH_STACK" == "typescript" ]]; then
                echo 'console.log("Hello from TypeScript!");' > src/index.ts
                echo '// Test setup configuration' > tests/setup.ts
                echo 'export interface User {
  id: string;
  name: string;
  email: string;
}' > src/types/index.ts
            else
                echo 'console.log("Hello from JavaScript!");' > src/index.js
                echo '// Test setup configuration' > tests/setup.js
            fi
            ;;
        "python")
            mkdir -p src/{models,services,utils,config}
            mkdir -p tests/{unit,integration}
            echo 'print("Hello from Python!")' > src/main.py
            echo '# Test configuration' > tests/conftest.py
            
            # Create requirements.txt
            cat > requirements.txt << 'EOF'
# Production dependencies
requests>=2.28.0
python-dotenv>=1.0.0

# Development dependencies
pytest>=7.0.0
pytest-cov>=4.0.0
black>=22.0.0
flake8>=5.0.0
mypy>=1.0.0
EOF
            ;;
        "go")
            mkdir -p {cmd,internal,pkg,api,web,scripts,deployments}
            echo 'package main

import "fmt"

func main() {
    fmt.Println("Hello from Go!")
}' > main.go
            
            # Create go.mod
            cat > go.mod << EOF
module $PROJECT_NAME

go 1.21

require (
    // Add your dependencies here
)
EOF
            ;;
        "java")
            mkdir -p src/{main,test}/{java,resources}
            mkdir -p src/main/java/com/example/$PROJECT_NAME
            
            cat > src/main/java/com/example/$PROJECT_NAME/Main.java << EOF
package com.example.$PROJECT_NAME;

public class Main {
    public static void main(String[] args) {
        System.out.println("Hello from Java!");
    }
}
EOF
            ;;
    esac
    
    print_success "Project structure created"
}

# Create VS Code configuration
create_vscode_config() {
    print_info "Creating VS Code configuration..."
    
    mkdir -p .vscode
    
    # Settings
    cat > .vscode/settings.json << 'EOF'
{
  "editor.formatOnSave": true,
  "editor.codeActionsOnSave": {
    "source.fixAll.eslint": true
  },
  "files.exclude": {
    "node_modules": true,
    "dist": true,
    "coverage": true
  },
  "search.exclude": {
    "node_modules": true,
    "dist": true,
    "coverage": true
  }
}
EOF
    
    # Extensions recommendations
    case $TECH_STACK in
        "typescript"|"javascript")
            cat > .vscode/extensions.json << 'EOF'
{
  "recommendations": [
    "ms-vscode.vscode-typescript-next",
    "esbenp.prettier-vscode",
    "dbaeumer.vscode-eslint",
    "bradlc.vscode-tailwindcss",
    "ms-vscode.vscode-json",
    "ms-vscode.claude-dev"
  ]
}
EOF
            ;;
        "python")
            cat > .vscode/extensions.json << 'EOF'
{
  "recommendations": [
    "ms-python.python",
    "ms-python.black-formatter",
    "ms-python.flake8",
    "ms-python.mypy-type-checker",
    "ms-vscode.claude-dev"
  ]
}
EOF
            ;;
        *)
            cat > .vscode/extensions.json << 'EOF'
{
  "recommendations": [
    "ms-vscode.claude-dev"
  ]
}
EOF
            ;;
    esac
    
    print_success "VS Code configuration created"
}

# Update README with project-specific information
update_readme() {
    print_info "Updating README with project information..."
    
    # Create project-specific README
    cat > PROJECT_README.md << EOF
# $PROJECT_NAME

$PROJECT_DESCRIPTION

## Technology Stack

- **Language/Runtime**: $TECH_STACK
$([ "$TECH_STACK" == "typescript" ] || [ "$TECH_STACK" == "javascript" ] && echo "- **Node.js Version**: $NODE_VERSION
- **Package Manager**: $PACKAGE_MANAGER
- **Framework**: $FRAMEWORK")

## Getting Started

### Prerequisites

$(case $TECH_STACK in
  "typescript"|"javascript")
    echo "- Node.js $NODE_VERSION or higher
- $PACKAGE_MANAGER package manager"
    ;;
  "python")
    echo "- Python 3.8 or higher
- pip or poetry"
    ;;
  "go")
    echo "- Go 1.21 or higher"
    ;;
  "java")
    echo "- Java 11 or higher
- Maven or Gradle"
    ;;
esac)

### Installation

$(case $TECH_STACK in
  "typescript"|"javascript")
    echo "\`\`\`bash
# Install dependencies
$PACKAGE_MANAGER install

# Start development server
$PACKAGE_MANAGER run dev
\`\`\`"
    ;;
  "python")
    echo "\`\`\`bash
# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\\Scripts\\activate

# Install dependencies
pip install -r requirements.txt

# Run the application
python src/main.py
\`\`\`"
    ;;
  "go")
    echo "\`\`\`bash
# Install dependencies
go mod tidy

# Run the application
go run main.go
\`\`\`"
    ;;
  "java")
    echo "\`\`\`bash
# Compile and run
javac -d bin src/main/java/com/example/$PROJECT_NAME/Main.java
java -cp bin com.example.$PROJECT_NAME.Main
\`\`\`"
    ;;
esac)

### Available Scripts

$(case $TECH_STACK in
  "typescript"|"javascript")
    echo "- \`$PACKAGE_MANAGER run dev\` - Start development server
- \`$PACKAGE_MANAGER run build\` - Build for production
- \`$PACKAGE_MANAGER run test\` - Run tests
- \`$PACKAGE_MANAGER run lint\` - Run linting
- \`$PACKAGE_MANAGER run format\` - Format code"
    ;;
  "python")
    echo "- \`python src/main.py\` - Run the application
- \`pytest\` - Run tests
- \`black .\` - Format code
- \`flake8\` - Run linting"
    ;;
esac)

## Development with Claude Code

This project is configured to work with Claude Code AI assistance. Available sub-agents:

- **@security-reviewer** - Security analysis and compliance
- **@test-writer** - Test creation and TDD guidance  
- **@code-reviewer** - Code quality and architecture review
- **@performance-optimizer** - Performance analysis
- **@accessibility-auditor** - Accessibility compliance

### Custom Commands

- \`/project:add-feature <description>\` - Add new feature with TDD
- \`/project:code-review <file>\` - Multi-agent code review
- \`/project:security-review <area>\` - Security analysis
- \`/project:refactor <target>\` - Safe refactoring with validation

## Project Structure

\`\`\`
$PROJECT_NAME/
├── $(case $TECH_STACK in
  "typescript"|"javascript")
    echo "src/                    # Source code
│   ├── components/         # Reusable components
│   ├── services/          # Business logic
│   ├── utils/             # Utility functions
│   └── types/             # Type definitions
├── tests/                 # Test files
├── public/                # Static assets"
    ;;
  "python")
    echo "src/                    # Source code
│   ├── models/            # Data models
│   ├── services/          # Business logic
│   └── utils/             # Utility functions
├── tests/                 # Test files"
    ;;
  "go")
    echo "cmd/                    # Main applications
├── internal/              # Private application code
├── pkg/                   # Library code
├── api/                   # API definitions"
    ;;
  "java")
    echo "src/main/java/         # Java source code
├── src/main/resources/    # Resources
├── src/test/              # Test files"
    ;;
esac)
├── .claude/               # Claude Code configuration
│   ├── agents/            # Specialized AI assistants
│   └── commands/          # Custom workflows
└── docs/                  # Documentation
    └── ai-context/        # AI context files
\`\`\`

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and linting
5. Submit a pull request

## License

This project is licensed under the $LICENSE License.
EOF
    
    print_success "Project README created as PROJECT_README.md"
}

# Create environment file template
create_env_template() {
    print_info "Creating environment configuration..."
    
    cat > .env.example << EOF
# Environment Configuration
NODE_ENV=development

# Database
DATABASE_URL=postgresql://username:password@localhost:5432/database_name

# API Keys (Never commit actual values!)
API_KEY=your_api_key_here
JWT_SECRET=your_jwt_secret_here

# External Services
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=your_email@example.com
SMTP_PASS=your_password

# Application Configuration
PORT=3000
HOST=localhost

# Logging
LOG_LEVEL=info

# Feature Flags
ENABLE_FEATURE_X=false
EOF
    
    print_success "Environment template created (.env.example)"
}

# Main execution
main() {
    clear
    check_template_directory
    get_user_input
    
    echo ""
    print_info "Initializing project with the following configuration:"
    echo "  Project: $PROJECT_NAME"
    echo "  Stack: $TECH_STACK"
    [[ -n "$NODE_VERSION" ]] && echo "  Node.js: $NODE_VERSION"
    [[ -n "$PACKAGE_MANAGER" ]] && echo "  Package Manager: $PACKAGE_MANAGER"
    [[ -n "$FRAMEWORK" ]] && echo "  Framework: $FRAMEWORK"
    echo ""
    
    read -p "Continue with initialization? (y/N): " confirm
    if [[ "$confirm" != "y" ]] && [[ "$confirm" != "Y" ]]; then
        print_warning "Initialization cancelled"
        exit 0
    fi
    
    echo ""
    print_info "Starting project initialization..."
    echo ""
    
    # Execute initialization steps
    update_claude_md
    create_package_json
    create_gitignore
    create_typescript_config
    create_eslint_config
    create_prettier_config
    create_jest_config
    create_project_structure
    create_vscode_config
    create_env_template
    update_readme
    
    echo ""
    print_success "🎉 Project initialization complete!"
    echo ""
    print_info "Next steps:"
    echo "1. Review and customize the generated configuration files"
    echo "2. Install dependencies: $([[ "$TECH_STACK" == "typescript" ]] || [[ "$TECH_STACK" == "javascript" ]] && echo "$PACKAGE_MANAGER install" || echo "Follow README instructions")"
    echo "3. Set up your development environment variables (copy .env.example to .env)"
    echo "4. Initialize git repository: git init && git add . && git commit -m 'Initial commit'"
    echo "5. Start developing with Claude Code assistance!"
    echo ""
    print_info "Template README preserved as README.md"
    print_info "Project-specific README created as PROJECT_README.md"
    echo ""
}

# Run the script
main "$@"