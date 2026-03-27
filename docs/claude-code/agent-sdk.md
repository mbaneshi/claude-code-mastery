# Agent SDK

Anthropic's SDK for building autonomous agents in Python and TypeScript.

## Installation

**Python:**
```bash
uv add anthropic
```

**TypeScript:**
```bash
pnpm add @anthropic-ai/sdk
```

## Core Concepts

- **Agent loop**: Agents make decisions, use tools, and iterate autonomously
- **Tool integration**: Define functions Claude can call
- **Streaming**: Real-time token-by-token output
- **Sessions**: Maintain state across interactions
- **Extended thinking**: Deep reasoning before responding

## Basic Example (Python)

```python
from anthropic import Anthropic

client = Anthropic()

tools = [{
    "name": "search_codebase",
    "description": "Search for code patterns",
    "input_schema": {
        "type": "object",
        "properties": {
            "query": {"type": "string", "description": "Search query"}
        },
        "required": ["query"]
    }
}]

messages = [{"role": "user", "content": "Find all API endpoints"}]

response = client.messages.create(
    model="claude-opus-4-6",
    max_tokens=4096,
    tools=tools,
    messages=messages
)
```

## Features

- Autonomous decision-making with tool use
- Multi-turn conversations with context
- Structured outputs with JSON schema validation
- Vision and PDF document support
- Subagent hierarchies
- Secure deployment patterns

## Models

| Model | ID | Best for |
|-------|----|----------|
| Opus 4.6 | `claude-opus-4-6` | Most capable, complex tasks |
| Sonnet 4.6 | `claude-sonnet-4-6` | Balanced performance |
| Haiku 4.5 | `claude-haiku-4-5` | Fast, lightweight tasks |
