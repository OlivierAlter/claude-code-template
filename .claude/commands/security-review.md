Perform a comprehensive security review focusing on: $ARGUMENTS

## Sub-Agent Integration
This command works with the **@security-reviewer** sub-agent for specialized security analysis.

## Security Review Process

1. **Invoke Security Sub-Agent**
   - Use @security-reviewer for specialized vulnerability analysis
   - Provide specific focus area from $ARGUMENTS

2. **Comprehensive Analysis**
   - Authentication and authorization implementation
   - Input validation and sanitization
   - Injection vulnerabilities (SQL, XSS, Command)
   - CSRF and security headers
   - Secrets and sensitive data handling
   - Dependencies with known vulnerabilities
   - API security (rate limiting, HTTPS, etc.)
   - File upload and data processing security
   - Error handling and information disclosure

3. **Reporting Format**
   - Severity rating: Critical/High/Medium/Low
   - Location: File paths and line numbers
   - Issue description with impact assessment
   - Specific remediation steps
   - Secure implementation examples
   - Compliance considerations (OWASP, NIST)

4. **Follow-up Actions**
   - Coordinate with @code-reviewer for implementation
   - Work with @test-writer for security test creation
   - Document security decisions and patterns