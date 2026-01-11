# twenty_forty_eight

A 2048 game implementation.

## Docker Dev Environment

This project includes a Docker-based development environment with TypeScript and Claude Code pre-installed.

### Prerequisites

- Docker installed and running
- Claude Code logged in on your host machine (for Max plan authentication)

### Quick Start

```bash
# 1. Log in to Claude on your host (one-time, enables browser OAuth)
claude

# 2. Verify the container can talk to Claude
make check

# 3. Start working with Claude inside the container
make claude
```

### Available Commands

| Command | Description |
|---------|-------------|
| `make build` | Build the Docker image |
| `make shell` | Get a bash shell inside the container |
| `make claude` | Run Claude Code inside the container |
| `make check` | Verify Claude is authenticated and working |
| `make clean` | Stop and remove the container |
| `make rebuild` | Clean and rebuild the image |

### How Authentication Works

Claude Max plan uses OAuth (browser-based login). Since containers are headless, the setup mounts your host's `~/.claude` directory into the container:

```
Host: ~/.claude  -->  Container: /root/.claude
```

This shares your authentication tokens. Log in once on your host, and the container inherits the session.

### API Key Alternative

If using API access instead of Max plan, pass your key:

```bash
ANTHROPIC_API_KEY=sk-ant-... make claude
```

Or export it in your shell:

```bash
export ANTHROPIC_API_KEY=sk-ant-...
make claude
```

### What's in the Container

- Node.js 20
- TypeScript, ts-node, @types/node
- Claude Code CLI
- Git, curl, vim
