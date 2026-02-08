# Quick Start: Cursor + Anthropic Claude

## 🚀 Fast Track (5 Minutes)

### Step 1: Install Cursor
```bash
# Run the installation script
chmod +x install_cursor.sh
./install_cursor.sh
```

Or manually:
- **macOS**: Visit [cursor.sh](https://cursor.sh) → Download DMG → Install
- **Windows**: Visit [cursor.sh](https://cursor.sh) → Download EXE → Install
- **Linux**: Run the script above or download AppImage

### Step 2: Get API Key
1. Go to **https://console.anthropic.com**
2. Sign up/Login (use your Claude.ai email)
3. Click **"API Keys"** in sidebar
4. Click **"Create Key"**
5. **Copy the key** (starts with `sk-ant-`)

### Step 3: Test API Key (Optional but Recommended)
```bash
# Set your API key and test it
export ANTHROPIC_API_KEY="sk-ant-api03-YOUR-KEY-HERE"
chmod +x test_anthropic_api.sh
./test_anthropic_api.sh
```

### Step 4: Configure Cursor
1. Open Cursor IDE
2. Press `Cmd/Ctrl + ,` (Settings)
3. Find AI/Models section
4. Enter:
   - **Provider**: Anthropic
   - **API Key**: [paste your key]
   - **Model**: claude-opus-4-6

### Step 5: Test It!
1. In Cursor, press `Cmd/Ctrl + K` (AI chat)
2. Type: "Write a hello world in Python"
3. See Claude generate code ✨

---

## 📋 Manual Checklist

- [ ] Cursor IDE installed
- [ ] Anthropic account created
- [ ] API key generated and copied
- [ ] API key tested (optional)
- [ ] Cursor configured with API key
- [ ] Test query successful

---

## 🔧 Configuration File

If you prefer to edit Cursor's config file directly:

**Location:**
- macOS: `~/Library/Application Support/Cursor/User/settings.json`
- Linux: `~/.config/Cursor/User/settings.json`
- Windows: `%APPDATA%\Cursor\User\settings.json`

**Add:**
```json
{
  "anthropic.apiKey": "sk-ant-api03-YOUR-KEY-HERE",
  "cursor.ai.provider": "anthropic",
  "cursor.ai.model": "claude-opus-4-6"
}
```

*(Note: Exact settings may vary by Cursor version)*

---

## ⚡ Models Comparison

| Model | Speed | Capability | Best For |
|-------|-------|------------|----------|
| claude-opus-4-6 | Slower | Highest | Complex tasks, architecture |
| claude-sonnet-4-5 | Medium | High | General coding, balanced |
| claude-haiku-4-0 | Fastest | Good | Simple tasks, autocomplete |

---

## 🆘 Troubleshooting

**API Key Not Working?**
- Check it starts with `sk-ant-`
- No spaces when pasting
- Verify billing is set up at console.anthropic.com

**Can't Find AI Settings?**
- Try Settings → Features → AI
- Or search "API" in settings
- Update Cursor to latest version

**Model Not Available?**
- Try `claude-sonnet-4-5` instead
- Check your API plan at console.anthropic.com

---

## 📚 Documentation

- **Full Guide**: See `CURSOR_SETUP_GUIDE.md`
- **Cursor Docs**: https://cursor.sh/docs
- **Anthropic API**: https://docs.anthropic.com
- **Support**: https://console.anthropic.com

---

**Created**: 2026-02-08
**Session**: https://claude.ai/code/session_01EZ8NHy4KsNYuTVzb7z5mUY
