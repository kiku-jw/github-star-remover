# Contributing to GitHub Star Remover

Thank you for your interest in contributing! 🎉

## How to Contribute

### Reporting Bugs

1. Check if the issue already exists
2. Create a new issue with:
   - Clear description
   - Steps to reproduce
   - Expected vs actual behavior
   - Environment details (OS, GitHub CLI version)

### Suggesting Features

1. Open an issue with the `enhancement` label
2. Describe the feature and its use case
3. Discuss implementation approach if applicable

### Submitting Pull Requests

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Test thoroughly
5. Commit with clear messages (`git commit -m 'Add amazing feature'`)
6. Push to your fork (`git push origin feature/amazing-feature`)
7. Open a Pull Request

## Development Setup

```bash
# Clone the repository
git clone https://github.com/KikuAI-Lab/github-star-remover.git
cd github-star-remover

# Make script executable
chmod +x remove-stars.sh

# Test the script (use a test account or dry-run mode)
./remove-stars.sh
```

## Code Style

- Follow bash best practices
- Use meaningful variable names
- Add comments for complex logic
- Keep functions focused and small
- Test on multiple platforms (macOS, Linux, WSL)

## Testing

Before submitting:
- Test on macOS
- Test on Linux (if possible)
- Test with 0 stars
- Test with many stars (if safe)
- Verify error handling

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

