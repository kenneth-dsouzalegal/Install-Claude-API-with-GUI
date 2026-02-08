# Cursor IDE + Anthropic Claude API Setup Guide

## Prerequisites
- macOS, Windows, or Linux system
- Internet connection
- Email address (same as your Claude.ai account)

## Step 1: Install Cursor IDE

### For macOS:
1. Visit https://cursor.sh
2. Click "Download for Mac"
3. Open the downloaded DMG file
4. Drag Cursor to your Applications folder
5. Open Cursor from Applications

### For Linux:
```bash
# Download Cursor AppImage
wget https://downloader.cursor.sh/linux/appImage/x64 -O cursor.AppImage
chmod +x cursor.AppImage
# Run Cursor
./cursor.AppImage
```

### For Windows:
1. Visit https://cursor.sh
2. Click "Download for Windows"
3. Run the installer
4. Launch Cursor from Start Menu

## Step 2: Create Anthropic API Key

1. **Open your browser** and navigate to: https://console.anthropic.com

2. **Sign up or Log in:**
   - Use the same email as your Claude.ai account
   - Complete authentication

3. **Navigate to API Keys:**
   - Look for "API Keys" in the left sidebar or settings
   - Click "Create Key" or "+ New Key"

4. **Create and Copy Key:**
   - Give it a descriptive name (e.g., "Cursor IDE Key")
   - Copy the API key immediately (you won't see it again!)
   - Store it securely

   Format: `sk-ant-api03-...` (starts with sk-ant-)

## Step 3: Configure Cursor with Anthropic

1. **Open Cursor IDE**

2. **Access Settings:**
   - macOS: `Cmd + ,` or Cursor > Settings
   - Windows/Linux: `Ctrl + ,` or File > Settings

3. **Navigate to AI Settings:**
   - Look for "Features" → "AI" or similar section
   - Find "Models" or "API Configuration"

4. **Configure Anthropic:**
   ```
   Provider: Anthropic
   API Key: [paste your key here]
   Model: claude-opus-4-6
   ```

   Alternative model options:
   - claude-opus-4-6 (most capable)
   - claude-sonnet-4-5 (balanced)
   - claude-haiku-4-0 (fastest)

5. **Save Settings**

## Step 4: Test the Connection

1. **Open a new file** in Cursor (Cmd/Ctrl + N)

2. **Test with AI:**
   - Press `Cmd/Ctrl + K` to open AI chat
   - Type a simple query: "Write a hello world function in Python"
   - Press Enter

3. **Verify Response:**
   - You should see Claude generate code
   - If successful, configuration is complete!

## Troubleshooting

### API Key Not Working
- Verify the key starts with `sk-ant-`
- Check for extra spaces when pasting
- Ensure your Anthropic account has credits/billing set up
- Try creating a new API key

### Model Not Available
- Verify your API key has access to the model
- Check your Anthropic console for model permissions
- Try claude-sonnet-4-5 or claude-haiku-4-0 instead

### Connection Errors
- Check your internet connection
- Verify no firewall is blocking API calls
- Check Anthropic status at https://status.anthropic.com

## Security Notes

- **Never commit API keys** to git repositories
- Store keys in environment variables or secure vaults
- Rotate keys regularly
- Set usage limits in Anthropic console

## Alternative: Environment Variable Method

You can also set the API key via environment variable:

```bash
# Add to your shell profile (~/.bashrc, ~/.zshrc, etc.)
export ANTHROPIC_API_KEY="sk-ant-api03-..."
```

Then restart Cursor to pick up the environment variable.

## Resources

- Cursor Documentation: https://cursor.sh/docs
- Anthropic API Docs: https://docs.anthropic.com
- Anthropic Console: https://console.anthropic.com
- Claude.ai: https://claude.ai

## Session Info
Created: 2026-02-08
Session: https://claude.ai/code/session_01EZ8NHy4KsNYuTVzb7z5mUY
