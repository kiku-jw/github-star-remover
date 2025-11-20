# Security Policy

## Supported Versions

We actively support the latest version of the script. Please ensure you're using the most recent version from the `main` branch.

## Reporting a Vulnerability

If you discover a security vulnerability, please **do not** open a public issue. Instead, please email security@kikuai.dev with the following information:

- Description of the vulnerability
- Steps to reproduce
- Potential impact
- Suggested fix (if any)

We will respond within 48 hours and work with you to resolve the issue before making it public.

## Security Considerations

This script:
- Uses GitHub CLI for authentication (no tokens stored)
- Only accesses your starred repositories
- Requires explicit confirmation before making changes
- Does not store or transmit any data externally
- All operations use official GitHub API endpoints

## Best Practices

- Always review the script before running it
- Use GitHub CLI's official authentication method
- Keep GitHub CLI updated to the latest version
- Run the script in a trusted environment

