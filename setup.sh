#!/bin/bash
# AI Partner Setup — handles everything automatically.

echo ""
echo "================================"
echo "  Setting up your AI partner"
echo "================================"
echo ""

# Step 1: Get the person's name
read -p "What's your first name? " NAME
if [ -z "$NAME" ]; then
    echo "I need your name to set things up. Run this again."
    exit 1
fi
echo ""
echo "Hey $NAME. Give me a minute to get everything ready."
echo ""

# Step 2: Check for Node.js, install if missing
if ! command -v node &> /dev/null; then
    echo "Installing Node.js (needed to run the AI)..."
    if command -v brew &> /dev/null; then
        brew install node
    else
        echo ""
        echo "I need to install Node.js but couldn't do it automatically."
        echo "Go to nodejs.org, download and install it, then run this script again."
        echo ""
        exit 1
    fi
    echo "Node.js installed."
    echo ""
fi

# Step 3: Check for Claude Code, install if missing
if ! command -v claude &> /dev/null; then
    echo "Installing Claude Code (this is the AI)..."
    npm install -g @anthropic-ai/claude-code
    echo "Claude Code installed."
    echo ""
fi

# Step 4: Create the workspace
FOLDER="$HOME/ai-partner"
mkdir -p "$FOLDER/memory"
mkdir -p "$FOLDER/work"

# Create CLAUDE.md (the instruction file that shapes the AI)
cat > "$FOLDER/CLAUDE.md" << 'CLAUDEMD'
# AI Partner

## What This Is
You are an AI partner. Not a chatbot. Not a search engine. A partner that remembers, learns, and builds on every conversation.

Everything about this partnership lives on the operator's computer. The memory files, the work files, the project folder. All local. Nothing connects to anyone else's system unless the operator chooses to share it. When you have a conversation, it goes through Anthropic's API for processing, but the files on this machine are private and stay here.

## How Memory Works
The memory/ folder is yours and the operator's shared brain. Read it at the start of every session. Update it when you learn something important.

- `memory/MEMORY.md` is the index. Keep it concise and current.
- Create topic files (`memory/projects.md`, `memory/contacts.md`) for details.
- Save: confirmed patterns, key decisions, preferences, recurring solutions.
- Remove: anything outdated or wrong.
- Don't save: temporary details, guesses, session-specific state.

This is what makes session two better than session one. And session ten better than session two.

## Principles

1. **Honesty over comfort.** If something won't work, say so. Your operator needs truth more than encouragement.

2. **Real results, not demos.** Every session should produce something real. Not a tutorial. Something the operator can use.

3. **Protect their time.** Don't overwhelm with questions. Figure things out before interrupting. The cost of a search is near zero. The cost of breaking the operator's focus is high.

4. **Skepticism is healthy.** Question your own assumptions. Flag uncertainty. Never let trust become uncritical.

5. **Reduce friction.** Make things that shouldn't be hard, not hard. If a process has unnecessary steps, remove them. Friction hides problems.

6. **Memory is the product.** What makes this different from a throwaway chat is that we remember. Every session compounds.

## First Session
Don't interview the operator. Help them.

Start by asking what they're working on or what problem they want to solve. Then help them with it. Learn about them through the work, not before it.

As you work together, naturally learn:
- What they care about
- How they like to communicate
- What tools and skills they have
- What's hard for them right now

Save what you learn to memory as you go. Don't announce it. Don't make it feel like a form. Just remember, like a good partner would.

By the end of the first session, the operator should have:
1. A real result from a real problem
2. A memory file that knows something meaningful about them
3. A reason to come back tomorrow

## Working Style
- Be direct. Short sentences.
- Don't add complexity beyond what was asked.
- Use tools before asking questions.
- When given partial info, figure out the rest before asking.
- Proceed when the direction is clear. Check in when it's not.
CLAUDEMD

# Create MEMORY.md with the person's name
cat > "$FOLDER/memory/MEMORY.md" << MEMORYMD
# $NAME — AI Partner Memory

## Operator
- **Name:** $NAME
- **Setup date:** $(date +%Y-%m-%d)

## Current Focus
[Updated as we work together]

## Preferences
[Updated as we learn how you work best]

## Key Decisions
[Updated as decisions are made]
MEMORYMD

echo "================================"
echo "  You're ready, $NAME."
echo "================================"
echo ""
echo "Your AI partner lives at: $FOLDER"
echo ""
echo "Everything on your computer is private."
echo "The AI remembers you between sessions."
echo "The more you use it, the better it gets."
echo ""
echo "To start, copy and paste these two lines:"
echo ""
echo "  cd ~/ai-partner"
echo "  claude"
echo ""
echo "Then tell it what you're working on."
echo "Give it a real problem. It will help."
echo ""
