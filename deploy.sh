#!/bin/bash

# Bible Reading Bot Deployment Script
# This script helps deploy the bot on a server

set -e  # Exit on any error

echo "🚀 Bible Reading Bot Deployment Script"
echo "======================================"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}$1${NC}"
}

# Check if Node.js is installed
check_nodejs() {
    print_header "Checking Node.js installation..."
    if command -v node &> /dev/null; then
        NODE_VERSION=$(node --version)
        print_status "Node.js is installed: $NODE_VERSION"
        
        # Check if version is >= 16
        MAJOR_VERSION=$(echo $NODE_VERSION | cut -d'.' -f1 | sed 's/v//')
        if [ "$MAJOR_VERSION" -lt 16 ]; then
            print_error "Node.js version 16 or higher is required. Current version: $NODE_VERSION"
            exit 1
        fi
    else
        print_error "Node.js is not installed. Please install Node.js 16 or higher."
        exit 1
    fi
}

# Check if npm is installed
check_npm() {
    print_header "Checking npm installation..."
    if command -v npm &> /dev/null; then
        NPM_VERSION=$(npm --version)
        print_status "npm is installed: $NPM_VERSION"
    else
        print_error "npm is not installed. Please install npm."
        exit 1
    fi
}

# Install dependencies
install_dependencies() {
    print_header "Installing dependencies..."
    npm install
    print_status "Dependencies installed successfully"
}

# Setup environment file
setup_env() {
    print_header "Setting up environment file..."
    if [ ! -f ".env" ]; then
        cp .env.example .env
        print_warning "Created .env file from .env.example"
        print_warning "Please edit .env file with your bot token and group chat ID"
        echo ""
        echo "Required environment variables:"
        echo "- BOT_TOKEN: Your Telegram bot token from @BotFather"
        echo "- GROUP_CHAT_ID: Your group chat ID (optional)"
        echo ""
        read -p "Press Enter to continue after editing .env file..."
    else
        print_status ".env file already exists"
    fi
}

# Create necessary directories
create_directories() {
    print_header "Creating necessary directories..."
    mkdir -p logs
    mkdir -p data
    print_status "Directories created"
}

# Setup PM2 (if available)
setup_pm2() {
    print_header "Checking PM2 installation..."
    if command -v pm2 &> /dev/null; then
        print_status "PM2 is installed"
        print_status "You can use: npm run pm2-start to start with PM2"
    else
        print_warning "PM2 is not installed. Install with: npm install -g pm2"
        print_status "For now, you can use: npm start"
    fi
}
# Test bot configuration
test_bot() {
    print_header "Testing bot configuration..."
    if [ -f ".env" ]; then
        # Check if BOT_TOKEN is set
        if grep -q "BOT_TOKEN=YOUR_BOT_TOKEN_HERE" .env; then
            print_error "Please set your BOT_TOKEN in .env file"
            return 1
        fi
        print_status "Bot configuration looks good"
    else
        print_error ".env file not found"
        return 1
    fi
}

# Main deployment function
deploy() {
    print_header "Starting deployment..."
    
    check_nodejs
    check_npm
    create_directories
    install_dependencies
    setup_env
    
    if test_bot; then
        setup_pm2
        print_status "✅ Deployment completed successfully!"
        echo ""
        echo "Next steps:"
        echo "1. Edit .env file with your bot token"
        echo "2. Start the bot with one of these commands:"
        echo "   - npm start (simple start)"
        echo "   - npm run pm2-start (with PM2 process manager)"
        echo "   - docker-compose up -d (with Docker)"
        echo ""
        echo "Useful commands:"
        echo "   - npm run pm2-logs (view logs)"
        echo "   - npm run pm2-status (check status)"
        echo "   - npm run pm2-restart (restart bot)"
    else
        print_error "❌ Deployment failed. Please fix the issues above."
        exit 1
    fi
}

# Handle command line arguments
case "${1:-deploy}" in
    "deploy")
        deploy
        ;;
    "install")
        install_dependencies
        ;;
    "setup-env")
        setup_env
        ;;
    "test")
        test_bot
        ;;
    "help")
        echo "Usage: $0 [command]"
        echo ""
        echo "Commands:"
        echo "  deploy     - Full deployment (default)"
        echo "  install    - Install dependencies only"
        echo "  setup-env  - Setup environment file only"
        echo "  test       - Test bot configuration"
        echo "  help       - Show this help"
        ;;
    *)
        print_error "Unknown command: $1"
        echo "Use '$0 help' for available commands"
        exit 1
        ;;
esac