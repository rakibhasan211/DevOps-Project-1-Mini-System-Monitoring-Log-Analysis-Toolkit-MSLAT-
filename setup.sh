#!/bin/bash
# setup.sh - Initializes the folder structure and sample files for MSLAT

echo "[MSLAT] Setting up project..."
echo

# Show current path
pwd

# Create directories
echo "Creating folders..."
mkdir -p mslat
mkdir -p mslat/logs
mkdir -p mslat/output

# Create sample log file
echo "Creating sample log file..."
touch mslat/logs/app.log

# Add sample log content
echo "INFO: Application started" >> mslat/logs/app.log
echo "WARNING: Disk usage high" >> mslat/logs/app.log
echo "ERROR: Failed to connect to database" >> mslat/logs/app.log
echo "INFO: Application running smoothly" >> mslat/logs/app.log

# Copying and moving files (demo)
echo "Creating demo file..."
touch mslat/demo.txt
cp mslat/demo.txt mslat/demo_copy.txt
mv mslat/demo_copy.txt mslat/moved_demo.txt

# Optional alias
echo "alias mslat='cd ~/mslat'" >> ~/.bashrc

# Basic commands
ls mslat/
echo "Setup complete!"
