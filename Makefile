.PHONY: build build-frontend build-backend clean

build: clean build-frontend build-backend
	@echo "Built successfully inside ./build/"

build-frontend:
	@echo "Building Frontend..."
	cd frontend && npm install && npm run build
	mkdir -p build/public
	cp -r frontend/dist/* build/public/
	@echo "Frontend build updated in build/public/"

build-backend:
	@echo "Building Backend..."
	mkdir -p build
	cd backend && go build -o ../build/dashboard main.go
	@echo "Backend binary updated in build/dashboard"

clean:
	@echo "Cleaning build directory..."
	rm -rf build/
