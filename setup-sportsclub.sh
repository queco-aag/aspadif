#!/bin/bash

# Sports Club Management System - Setup Script
# This script helps set up the development environment

set -e

echo "🏆 Sports Club Management System - Setup Script"
echo "================================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored messages
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${YELLOW}ℹ $1${NC}"
}

# Check prerequisites
echo "Checking prerequisites..."
echo ""

# Check Java
if command -v java &> /dev/null; then
    JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}' | cut -d'.' -f1)
    if [ "$JAVA_VERSION" -ge 17 ]; then
        print_success "Java $JAVA_VERSION installed"
    else
        print_error "Java 17 or higher required, found version $JAVA_VERSION"
        exit 1
    fi
else
    print_error "Java not found. Please install JDK 17 or higher"
    exit 1
fi

# Check Maven
if command -v mvn &> /dev/null; then
    MVN_VERSION=$(mvn -version | head -n 1 | cut -d' ' -f3)
    print_success "Maven $MVN_VERSION installed"
else
    print_error "Maven not found. Please install Maven 3.8 or higher"
    exit 1
fi

# Check Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v)
    print_success "Node.js $NODE_VERSION installed"
else
    print_error "Node.js not found. Please install Node.js 18 or higher"
    exit 1
fi

# Check npm
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm -v)
    print_success "npm $NPM_VERSION installed"
else
    print_error "npm not found"
    exit 1
fi

# Check PostgreSQL
if command -v psql &> /dev/null; then
    PSQL_VERSION=$(psql --version | awk '{print $3}')
    print_success "PostgreSQL $PSQL_VERSION installed"
else
    print_warning "PostgreSQL not found. You'll need to install it or use Docker"
fi

# Check Docker (optional)
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version | awk '{print $3}' | sed 's/,//')
    print_success "Docker $DOCKER_VERSION installed"
else
    print_warning "Docker not found. Docker is optional but recommended"
fi

echo ""
echo "================================================"
echo ""

# Ask user what to set up
echo "What would you like to set up?"
echo "1) Backend only"
echo "2) Frontend only"
echo "3) Both backend and frontend"
echo "4) Full system with Docker"
read -p "Enter your choice (1-4): " choice

case $choice in
    1|3)
        echo ""
        print_info "Setting up backend..."
        
        # Create databases
        read -p "Do you want to create PostgreSQL databases? (y/n): " create_db
        if [ "$create_db" = "y" ]; then
            read -p "PostgreSQL username [postgres]: " db_user
            db_user=${db_user:-postgres}
            
            print_info "Creating databases..."
            if psql -U "$db_user" -f init-databases.sql; then
                print_success "Databases created successfully"
            else
                print_error "Failed to create databases. You may need to run this manually:"
                echo "  psql -U postgres -f init-databases.sql"
            fi
        fi
        
        # Build backend
        print_info "Building backend services..."
        cd backend
        if mvn clean install -DskipTests; then
            print_success "Backend built successfully"
        else
            print_error "Backend build failed"
            exit 1
        fi
        cd ..
        ;;
esac

case $choice in
    2|3)
        echo ""
        print_info "Setting up frontend..."
        
        cd frontend/sportsclub-frontend
        
        print_info "Installing npm dependencies..."
        if npm install; then
            print_success "Frontend dependencies installed"
        else
            print_error "Failed to install frontend dependencies"
            exit 1
        fi
        
        cd ../..
        ;;
esac

case $choice in
    4)
        echo ""
        print_info "Setting up full system with Docker..."
        
        if ! command -v docker &> /dev/null; then
            print_error "Docker is required for full setup"
            exit 1
        fi
        
        # Build backend first
        print_info "Building backend services..."
        cd backend
        mvn clean package -DskipTests
        cd ..
        
        # Start infrastructure
        print_info "Starting infrastructure services..."
        make up
        
        print_success "Infrastructure services started"
        print_info "Waiting 30 seconds for services to initialize..."
        sleep 30
        
        # Start application services
        print_info "Starting application services..."
        docker-compose -f docker-compose-app.yml up -d
        
        print_success "Application services started"
        ;;
esac

echo ""
echo "================================================"
echo ""
print_success "Setup completed!"
echo ""
echo "📚 Next Steps:"
echo ""

case $choice in
    1)
        echo "  1. Start services in IntelliJ IDEA:"
        echo "     - Open backend/pom.xml as a project"
        echo "     - Run discovery-service first"
        echo "     - Then run other services"
        echo ""
        echo "  2. Verify Eureka Dashboard: http://localhost:8761"
        ;;
    2)
        echo "  1. Start development server:"
        echo "     cd frontend/sportsclub-frontend"
        echo "     npm start"
        echo ""
        echo "  2. Open browser: http://localhost:3000"
        ;;
    3)
        echo "  1. Start backend services in IntelliJ IDEA"
        echo "  2. Start frontend:"
        echo "     cd frontend/sportsclub-frontend"
        echo "     npm start"
        echo ""
        echo "  3. Access:"
        echo "     - Eureka: http://localhost:8761"
        echo "     - API Gateway: http://localhost:8080"
        echo "     - Frontend: http://localhost:3000"
        ;;
    4)
        echo "  1. Check service status:"
        echo "     docker-compose -f docker-compose-app.yml ps"
        echo ""
        echo "  2. Access:"
        echo "     - Eureka: http://localhost:8761"
        echo "     - API Gateway: http://localhost:8080"
        echo "     - Frontend: http://localhost:3000"
        echo ""
        echo "  3. View logs:"
        echo "     docker-compose -f docker-compose-app.yml logs -f"
        ;;
esac

echo ""
echo "📖 Documentation:"
echo "  - Quick Start: QUICKSTART_SPORTSCLUB.md"
echo "  - Backend Guide: backend/README.md"
echo "  - Frontend Guide: frontend/sportsclub-frontend/README.md"
echo "  - Jira Stories: JIRA_FEATURES.md"
echo ""
print_success "Happy coding! 🚀"
