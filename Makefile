.PHONY: build run shell claude clean

IMAGE_NAME := twenty-forty-eight-dev
CONTAINER_NAME := twenty-forty-eight-container

# Build the Docker image
build:
	docker build -t $(IMAGE_NAME) .

# Run container in background (if not already running)
# Mounts ~/.claude for persistent login, passes ANTHROPIC_API_KEY if set
run: build
	@docker ps -q -f name=$(CONTAINER_NAME) | grep -q . || \
		docker run -d --name $(CONTAINER_NAME) \
			-v $(PWD):/workspace \
			-v ~/.claude:/root/.claude \
			$(if $(ANTHROPIC_API_KEY),-e ANTHROPIC_API_KEY=$(ANTHROPIC_API_KEY),) \
			-it $(IMAGE_NAME) tail -f /dev/null

# Get a shell inside the container
shell: run
	docker exec -it $(CONTAINER_NAME) bash

# Run Claude Code inside the container
claude: run
	docker exec -it $(CONTAINER_NAME) claude

# Verify Claude is authenticated and working in the container
check: run
	@echo "Checking Claude Code installation..."
	@docker exec $(CONTAINER_NAME) claude --version
	@echo ""
	@echo "Checking authentication status..."
	@docker exec $(CONTAINER_NAME) claude -p "respond with just: AUTH_OK" --no-input 2>/dev/null && echo "Claude is authenticated and working!" || echo "Not authenticated. Run 'claude' on host to log in first."

# Stop and remove container
clean:
	-docker stop $(CONTAINER_NAME)
	-docker rm $(CONTAINER_NAME)

# Full rebuild (clean + build)
rebuild: clean build
