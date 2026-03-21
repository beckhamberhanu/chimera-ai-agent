# Project Chimera Automation

.PHONY: setup test lint build

setup:
	@echo "Setting up dependencies..."
	mvn clean install -DskipTests

test:
	@echo "Running JUnit 5 Tests..."
	mvn test

lint:
	@echo "Running Code Quality Checks..."
	mvn checkstyle:check

build:
	@echo "Building Project Chimera..."
	mvn package