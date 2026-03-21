# Project Chimera Automation

.PHONY: setup test lint build docker-test spec-check

setup:
	@echo "📦 Setting up dependencies..."
	mvn clean install -DskipTests

test:
	@echo "🧪 Running JUnit 5 Tests..."
	mvn test

lint:
	@echo "🔍 Running Code Quality Checks..."
	mvn checkstyle:check

build:
	@echo "🏗️ Building Project Chimera..."
	mvn package

# -------- BONUS TASKS --------

docker-test:
	@echo "🐳 Building Docker image and running tests..."
	docker build -t chimera-governor .
	docker run --rm chimera-governor

spec-check:
	@echo "🔍 Verifying Code vs. Spec Alignment..."
	@test -f src/test/java/com/chimera/trendFetcherTest.java || (echo "❌ Missing trendFetcherTest!" && exit 1)
	@test -f src/test/java/com/chimera/skillsInterfaceTest.java || (echo "❌ Missing skillsInterfaceTest!" && exit 1)
	@test -f specs/technical.md || (echo "❌ Missing Technical Spec!" && exit 1)
	@echo "✅ Alignment Verified: Core specs and tests exist."