# Makefile for KMP DevX Bootstrap

.PHONY: bootstrap brew jenv

# High-level bootstrap target
bootstrap: brew jenv
	@echo "Dev environment is ready. Run './gradlew tasks' to verify."

# Install all Homebrew dependencies
brew:
	@echo "Installing Homebrew dependencies..."
	brew bundle

# Setup JDKs: prepend all Homebrew JDK bins to PATH and register with jenv
jenv:
	@echo "Setting up JDKs for jenv..."
	@bash -c '\
	for JDK_SYMLINK in /opt/homebrew/opt/openjdk*; do \
		JDK_PATH="$$JDK_SYMLINK/libexec/openjdk.jdk/Contents/Home"; \
		if [ -d "$$JDK_PATH" ]; then \
			jenv add "$$JDK_PATH" || true; \
		fi; \
	done'
	@echo "JDKs registered with jenv"
	@jenv rehash
	@jenv versions

# Load project environment with direnv
# direnv:
# 	@echo "Running direnv allow..."
# 	direnv allow || echo "direnv not allowed yet. Run 'direnv allow' manually if prompted."
