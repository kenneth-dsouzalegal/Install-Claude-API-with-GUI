#!/bin/bash
# Test Anthropic API Connection
# This script verifies your API key works before configuring Cursor

set -e

echo "================================"
echo "Anthropic API Connection Test"
echo "================================"
echo ""

# Check for API key
if [ -z "$ANTHROPIC_API_KEY" ]; then
    echo "Enter your Anthropic API key:"
    read -s API_KEY
    echo ""
else
    API_KEY="$ANTHROPIC_API_KEY"
    echo "Using API key from environment variable"
fi

# Validate key format
if [[ ! "$API_KEY" =~ ^sk-ant- ]]; then
    echo "⚠ Warning: API key doesn't start with 'sk-ant-'"
    echo "Are you sure this is an Anthropic API key?"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "Testing API connection..."
echo ""

# Test API call
RESPONSE=$(curl -s -w "\n%{http_code}" https://api.anthropic.com/v1/messages \
    -H "content-type: application/json" \
    -H "x-api-key: $API_KEY" \
    -H "anthropic-version: 2023-06-01" \
    -d '{
      "model": "claude-opus-4-6",
      "max_tokens": 100,
      "messages": [
        {
          "role": "user",
          "content": "Say hello in exactly 3 words"
        }
      ]
    }')

# Split response and status code
HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | head -n-1)

echo "HTTP Status Code: $HTTP_CODE"
echo ""

if [ "$HTTP_CODE" = "200" ]; then
    echo "✓ SUCCESS! API key is working!"
    echo ""
    echo "Response from Claude:"
    echo "$BODY" | grep -o '"text":"[^"]*"' | cut -d'"' -f4 || echo "$BODY"
    echo ""
    echo "✓ You can now use this API key in Cursor IDE"
    echo ""
    echo "Configuration:"
    echo "  Provider: Anthropic"
    echo "  API Key: ${API_KEY:0:20}...${API_KEY: -4}"
    echo "  Model: claude-opus-4-6"
    echo ""
elif [ "$HTTP_CODE" = "401" ]; then
    echo "✗ AUTHENTICATION FAILED"
    echo "Your API key is invalid or expired."
    echo ""
    echo "Please:"
    echo "1. Go to https://console.anthropic.com"
    echo "2. Check your API key or create a new one"
    echo "3. Make sure you copied the entire key"
    echo ""
elif [ "$HTTP_CODE" = "429" ]; then
    echo "✗ RATE LIMIT EXCEEDED"
    echo "Too many requests. Wait a moment and try again."
    echo ""
elif [ "$HTTP_CODE" = "400" ]; then
    echo "⚠ BAD REQUEST"
    echo "The model might not be available for your account."
    echo ""
    echo "Trying with claude-sonnet-4-5 instead..."

    # Retry with different model
    RESPONSE2=$(curl -s -w "\n%{http_code}" https://api.anthropic.com/v1/messages \
        -H "content-type: application/json" \
        -H "x-api-key: $API_KEY" \
        -H "anthropic-version: 2023-06-01" \
        -d '{
          "model": "claude-sonnet-4-5",
          "max_tokens": 100,
          "messages": [{"role": "user", "content": "Say hello"}]
        }')

    HTTP_CODE2=$(echo "$RESPONSE2" | tail -n1)
    if [ "$HTTP_CODE2" = "200" ]; then
        echo "✓ claude-sonnet-4-5 works! Use this model in Cursor instead."
    else
        echo "✗ Alternative model also failed. Check your account permissions."
    fi
    echo ""
else
    echo "✗ UNEXPECTED ERROR (HTTP $HTTP_CODE)"
    echo ""
    echo "Response:"
    echo "$BODY"
    echo ""
fi

echo "================================"
echo ""
echo "Available models to try in Cursor:"
echo "  - claude-opus-4-6 (most capable)"
echo "  - claude-sonnet-4-5 (balanced)"
echo "  - claude-haiku-4-0 (fastest)"
echo ""
echo "For more info: https://docs.anthropic.com"
