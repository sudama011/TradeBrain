.PHONY: help setup clean run analyze format test

help:
	@echo "TradeBrain - Flutter App"
	@echo "========================"
	@echo ""
	@echo "  make setup       - Get dependencies"
	@echo "  make run         - Run app"
	@echo "  make build       - Build app"
	@echo "  make build_ios   - Build iOS app"
	@echo "  make build_web   - Build web app"
	@echo "  make analyze     - Run Dart analysis"
	@echo "  make format      - Format code"
	@echo "  make test        - Run tests"
	@echo "  make clean       - Clean build files"
	@echo ""

setup:
	@flutter pub get

run:
	@flutter run

build-android:
	@flutter build apk --release

build_ios:
	@flutter build ios --release

build_web:
	@flutter build web --release

analyze:
	@flutter analyze

format:
	@dart format lib/

test:
	@flutter test

clean:
	@flutter clean

.DEFAULT_GOAL := help
