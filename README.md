# Cursor IDE + Anthropic Claude Setup

Complete setup guide and automation scripts for installing Cursor IDE and configuring it with Anthropic's Claude API.

## 📁 Files in This Repository

| File | Description |
|------|-------------|
| **QUICK_START.md** | 5-minute quick start guide - start here! |
| **CURSOR_SETUP_GUIDE.md** | Comprehensive step-by-step instructions |
| **install_cursor.sh** | Automated Cursor installation (Linux) |
| **test_anthropic_api.sh** | API key verification script |

## 🚀 Quick Start

### For the Impatient:

1. **Read the quick start guide:**
   ```bash
   cat QUICK_START.md
   ```

2. **Install Cursor:**
   ```bash
   ./install_cursor.sh
   ```

3. **Get your API key:**
   - Visit https://console.anthropic.com
   - Create an account and generate an API key

4. **Test your API key:**
   ```bash
   export ANTHROPIC_API_KEY="your-key-here"
   ./test_anthropic_api.sh
   ```

5. **Configure Cursor:**
   - Open Cursor → Settings (`Cmd/Ctrl + ,`)
   - Add your API key and select `claude-opus-4-6`

6. **Test in Cursor:**
   - Press `Cmd/Ctrl + K`
   - Ask Claude to write some code!

## 📖 Full Documentation

For detailed instructions, see **CURSOR_SETUP_GUIDE.md**

## 🔑 Getting Your API Key

You'll need to complete these steps manually:

1. Go to https://console.anthropic.com
2. Sign up or log in (use your Claude.ai email for convenience)
3. Navigate to "API Keys" section
4. Click "Create Key"
5. Copy the key (format: `sk-ant-api03-...`)

## ✅ Verification

After setup, verify everything works:

```bash
# 1. Check Cursor is installed
which cursor || ls -l ~/.local/bin/cursor.AppImage

# 2. Test your API key
./test_anthropic_api.sh

# 3. Open Cursor and try an AI command (Cmd/Ctrl + K)
```

## 🛠️ Platform-Specific Notes

### macOS
- Download from https://cursor.sh (DMG installer)
- Or use Homebrew: `brew install --cask cursor`
- Settings location: `~/Library/Application Support/Cursor/User/settings.json`

### Linux
- Use the provided `install_cursor.sh` script
- Or manually download AppImage from cursor.sh
- Settings location: `~/.config/Cursor/User/settings.json`

### Windows
- Download from https://cursor.sh (EXE installer)
- Settings location: `%APPDATA%\Cursor\User\settings.json`

## 🔐 Security Best Practices

- **Never commit API keys** to git repositories
- Store keys in environment variables
- Use `.env` files (and add to `.gitignore`)
- Rotate keys regularly
- Set usage limits in Anthropic console

## 🐛 Troubleshooting

### "API Key Invalid"
- Verify the key starts with `sk-ant-`
- Check for extra spaces or line breaks
- Ensure billing is set up in Anthropic console
- Try creating a new key

### "Model Not Available"
- Your account might not have access to `claude-opus-4-6`
- Try `claude-sonnet-4-5` or `claude-haiku-4-0`
- Check your API plan and permissions

### Cursor Not Opening
- Verify installation completed
- On Linux, ensure AppImage has execute permissions
- Check system requirements at cursor.sh

## 📚 Resources

- **Cursor IDE**: https://cursor.sh
- **Cursor Documentation**: https://cursor.sh/docs
- **Anthropic Console**: https://console.anthropic.com
- **Anthropic API Docs**: https://docs.anthropic.com
- **Claude.ai**: https://claude.ai

## 🤝 Support

- Cursor Support: https://cursor.sh/support
- Anthropic Support: https://console.anthropic.com
- API Status: https://status.anthropic.com

## 📝 Notes

- This guide was created for Cursor IDE with Anthropic Claude API
- API key creation requires manual steps (account creation, authentication)
- Scripts automate installation and verification where possible
- Configuration steps may vary slightly between Cursor versions

## ⚙️ What's Automated vs Manual

### Automated (via scripts):
- ✅ Cursor installation (Linux)
- ✅ API key testing and verification
- ✅ System requirements check

### Manual (requires user action):
- 🔶 Cursor installation (macOS/Windows) - use GUI installer
- 🔶 Anthropic account creation - requires email verification
- 🔶 API key generation - requires web console login
- 🔶 Cursor configuration - requires opening IDE settings

## 🎯 Success Criteria

You'll know everything is working when:
1. ✅ Cursor IDE opens successfully
2. ✅ API key test script returns success
3. ✅ Cursor AI command (`Cmd/Ctrl + K`) responds
4. ✅ Claude generates code based on your prompts

---

**Created**: 2026-02-08
**Session**: https://claude.ai/code/session_01EZ8NHy4KsNYuTVzb7z5mUY

## License

These setup scripts and documentation are provided as-is for educational purposes.
