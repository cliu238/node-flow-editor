#!/bin/bash
# Setup script for Node Editor with SQLite backend

echo "Setting up Node Editor..."

# Install Python dependencies
echo "Installing Python dependencies..."
pip3 install -r requirements.txt

# Initialize database
echo "Initializing SQLite database..."
python3 -c "from api import init_db; init_db()"

echo ""
echo "✅ Setup complete!"
echo ""
echo "To run the application:"
echo "1. Start API server: python3 api.py"
echo "2. Open node-editor.html in browser"
echo ""
