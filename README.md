# 🧹 GitHub Star Remover

> **Batch remove all starred repositories from your GitHub profile** — A lightweight CLI tool powered by GitHub CLI

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub CLI](https://img.shields.io/badge/GitHub-CLI-required-blue)](https://cli.github.com/)

**GitHub Star Remover** is a command-line utility that automates the removal of all starred repositories from your GitHub profile. Built with bash and GitHub CLI, it provides a safe, efficient way to clean up your GitHub stars in bulk.

## ✨ Features

- 🚀 **Fast & Efficient** — Removes stars in batches with automatic pagination
- 🔒 **Safe** — Requires explicit confirmation before removing stars
- 📊 **Progress Tracking** — Real-time feedback on removal progress
- ⚡ **Rate Limiting** — Built-in delays to respect GitHub API limits
- ✅ **Verification** — Counts and verifies stars before and after removal
- 🎨 **Colorful Output** — Clear, color-coded terminal output
- 🔍 **Pre-flight Checks** — Validates GitHub CLI installation and authentication

## 🎯 Use Cases

- **Profile Cleanup** — Remove all stars to start fresh
- **Privacy** — Clear your starred repositories list
- **Account Management** — Reset your GitHub activity history
- **Testing** — Clean slate for development workflows
- **Organization** — Remove outdated or irrelevant stars

## 📋 Prerequisites

- **GitHub CLI (gh)** — [Installation guide](https://cli.github.com/)
- **Bash** — Available on macOS, Linux, and Windows (WSL/Git Bash)
- **GitHub Account** — Authenticated with `gh auth login`

## 🚀 Quick Start

### 1. Install GitHub CLI

**macOS:**
```bash
brew install gh
```

**Linux:**
```bash
# Ubuntu/Debian
sudo apt install gh

# Fedora
sudo dnf install gh
```

**Windows:**
Download from [GitHub CLI releases](https://github.com/cli/cli/releases)

### 2. Authenticate with GitHub

```bash
gh auth login
```

Follow the prompts to authenticate your GitHub account.

### 3. Download and Run

```bash
# Download the script
curl -O https://raw.githubusercontent.com/kiku-jw/github-star-remover/main/remove-stars.sh

# Make it executable
chmod +x remove-stars.sh

# Run it
./remove-stars.sh
```

Or clone the repository:

```bash
git clone https://github.com/kiku-jw/github-star-remover.git
cd github-star-remover
chmod +x remove-stars.sh
./remove-stars.sh
```

## 📖 Usage

### Basic Usage

```bash
./remove-stars.sh
```

The script will:
1. Check for GitHub CLI installation
2. Verify authentication
3. Count your starred repositories
4. Ask for confirmation
5. Remove all stars with progress updates
6. Verify completion

### Example Output

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  🧹 GitHub Star Remover
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

ℹ️ Counting starred repositories...
ℹ️ Found 1420 starred repositories.

⚠️ You are about to remove stars from 1420 repositories.
Are you sure you want to continue? (yes/no): yes

ℹ️ Starting to remove stars...

📄 Fetching page 1...
⭐ Removing star from: owner/repo ... ✓
⭐ Removing star from: owner/repo2 ... ✓
...

✅ Done! Removed stars from 1420 repositories.
✅ All stars have been successfully removed!
```

## 🔧 How It Works

### Technical Details

1. **Authentication** — Uses GitHub CLI's authenticated session
2. **Pagination** — Fetches starred repos in pages of 100
3. **API Calls** — Uses `DELETE /user/starred/:owner/:repo` endpoint
4. **Rate Limiting** — 0.5 second delay between requests
5. **Error Handling** — Continues on individual failures, reports at end

### API Endpoints Used

- `GET /user/starred` — List starred repositories
- `DELETE /user/starred/:owner/:repo` — Remove star from repository

### Rate Limits

GitHub API allows:
- **5,000 requests/hour** for authenticated users
- Script includes 0.5s delay (7,200 requests/hour max)

For accounts with thousands of stars, the script respects rate limits automatically.

## ⚠️ Important Notes

- **Irreversible** — Star removal cannot be undone automatically
- **Confirmation Required** — Script asks for explicit "yes" confirmation
- **No Backup** — Consider exporting your stars first if needed
- **API Limits** — Large star lists may take time to process

## 🔒 Security & Privacy

- **No Data Storage** — Script doesn't store any data locally
- **Uses GitHub CLI** — Leverages official GitHub authentication
- **Open Source** — Full source code available for review
- **No External Services** — All operations use GitHub API directly

## 🛠️ Troubleshooting

### "GitHub CLI (gh) is not installed"

Install GitHub CLI following the [official guide](https://cli.github.com/).

### "Not authenticated with GitHub CLI"

Run `gh auth login` to authenticate.

### "Failed to remove star from X"

- Check your internet connection
- Verify GitHub API status
- Some repositories may be inaccessible (deleted/private)

### Script is slow

- Normal for large star lists (1000+ stars)
- Rate limiting prevents API abuse
- Progress is shown in real-time

## 📝 License

MIT License — see [LICENSE](LICENSE) file for details.

## 🤝 Contributing

Contributions welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📚 Related Tools

- [GitHub CLI](https://cli.github.com/) — Official GitHub command-line tool
- [GitHub Star History](https://star-history.com/) — Visualize star history

## 💡 FAQ

**Q: Can I undo the removal?**  
A: No, but you can manually re-star repositories if needed.

**Q: Will this affect my repositories?**  
A: No, this only removes stars from your profile, not your own repositories.

**Q: Is it safe to use?**  
A: Yes, it uses official GitHub API and requires explicit confirmation.

**Q: How long does it take?**  
A: Depends on star count. ~0.5 seconds per star (e.g., 1000 stars ≈ 8 minutes).

**Q: Can I remove stars from specific repositories only?**  
A: Not with this script. It removes all stars. Use GitHub web interface for selective removal.

## 🌟 Star History

If you found this tool useful, consider starring the repository!

---

**Made with ❤️ by [KikuAI Lab](https://github.com/KikuAI-Lab)**

For issues, questions, or contributions, please open an issue on GitHub.

<!-- author-links:start -->
<p align="center">
  <a href="https://kikuai.dev/"><img src="https://img.shields.io/badge/Website-kikuai.dev-111827?style=for-the-badge&logo=safari&logoColor=white" alt="KikuAI website"></a>
  <a href="https://t.me/kiku_ai"><img src="https://img.shields.io/badge/Telegram-%40kiku__ai-26A5E4?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram @kiku_ai"></a>
  <a href="https://github.com/kiku-jw"><img src="https://img.shields.io/badge/GitHub-%40kiku--jw-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub @kiku-jw"></a>
</p>
<p align="center">
  <sub>Follow new projects and updates from <a href="https://github.com/kiku-jw">@kiku-jw</a>.</sub>
</p>
<!-- author-links:end -->
