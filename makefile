# -------------------------------
# CONFIGURATION
# -------------------------------

APP_NAME = docker-app-test
MAC_IP = 192.168.1.214
PI_IP = 192.168.1.161
LOCAL_REGISTRY = $(MAC_IP):5001
PI_REGISTRY = $(MAC_IP):5001
PLATFORM = linux/arm64
PI_HOST = pi@$(PI_IP)

# -------------------------------
# COMMANDS
# -------------------------------

# Build ARM64 image for Raspberry Pi
build:
	docker buildx build --platform $(PLATFORM) -t $(LOCAL_REGISTRY)/$(APP_NAME):latest --load .

# Push to Mac local registry
push:
	docker push $(LOCAL_REGISTRY)/$(APP_NAME):latest

# Force Pi to pull latest image and restart container
deploy:
	ssh $(PI_HOST) "docker pull $(PI_REGISTRY)/$(APP_NAME):latest && \
	                docker rm -f $(APP_NAME) 2>/dev/null || true && \
	                docker run -d --name $(APP_NAME) -p 8000:8000 $(PI_REGISTRY)/$(APP_NAME):latest"

# Clean + redeploy everything
all: build push deploy

# Utility for testing container locally
run-local:
	docker rm -f $(APP_NAME) || true
	docker run -d --name $(APP_NAME) -p 8000:8000 $(LOCAL_REGISTRY)/$(APP_NAME):latest
	docker logs -f $(APP_NAME)