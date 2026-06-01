#!/bin/bash

# ============================================================================
# Setup Script for Customer Churn Prediction System
# ============================================================================
#
# This script automates the setup process for the application.
#
# Usage: bash setup.sh
# Or: chmod +x setup.sh && ./setup.sh
#
# ============================================================================

echo "========================================"
echo "Customer Churn Prediction System Setup"
echo "========================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check Python version
echo -e "${YELLOW}Checking Python version...${NC}"
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version | awk '{print $2}')
    echo -e "${GREEN}✓ Python $PYTHON_VERSION found${NC}"
else
    echo -e "${RED}✗ Python 3 not found. Please install Python 3.11+${NC}"
    exit 1
fi

# Create virtual environment
echo ""
echo -e "${YELLOW}Creating virtual environment...${NC}"
if [ -d "venv" ]; then
    echo -e "${YELLOW}Virtual environment already exists. Skipping...${NC}"
else
    python3 -m venv venv
    echo -e "${GREEN}✓ Virtual environment created${NC}"
fi

# Activate virtual environment
echo ""
echo -e "${YELLOW}Activating virtual environment...${NC}"
source venv/bin/activate
echo -e "${GREEN}✓ Virtual environment activated${NC}"

# Upgrade pip
echo ""
echo -e "${YELLOW}Upgrading pip...${NC}"
pip install --upgrade pip
echo -e "${GREEN}✓ pip upgraded${NC}"

# Install dependencies
echo ""
echo -e "${YELLOW}Installing dependencies...${NC}"
pip install -r requirements.txt
echo -e "${GREEN}✓ Dependencies installed${NC}"

# Create necessary directories
echo ""
echo -e "${YELLOW}Creating directories...${NC}"
mkdir -p data models logs
echo -e "${GREEN}✓ Directories created${NC}"

# Check for dataset
echo ""
echo -e "${YELLOW}Checking for dataset...${NC}"
if [ -f "data/telco_churn.csv" ]; then
    echo -e "${GREEN}✓ Dataset found${NC}"
else
    echo -e "${YELLOW}Dataset not found in data/ directory${NC}"
    echo -e "${YELLOW}Please download from: https://www.kaggle.com/datasets/blastchar/telco-customer-churn${NC}"
    echo -e "${YELLOW}Save as: data/telco_churn.csv${NC}"
fi

# Create .env file if it doesn't exist
echo ""
echo -e "${YELLOW}Setting up environment file...${NC}"
if [ -f ".env" ]; then
    echo -e "${YELLOW}.env already exists. Skipping...${NC}"
else
    cp .env.example .env
    echo -e "${GREEN}✓ .env created from template${NC}"
fi

# Summary
echo ""
echo "========================================"
echo -e "${GREEN}Setup Complete!${NC}"
echo "========================================"
echo ""
echo "Next steps:"
echo "1. Download dataset and place in data/ directory (if not done)"
echo "2. Train model: python src/train.py"
echo "3. Run application: python src/app.py"
echo "4. Open browser: http://localhost:5000"
echo ""
echo "For development:"
echo "  Activate venv: source venv/bin/activate"
echo "  Deactivate: deactivate"
echo ""
echo "========================================"
