#!/bin/bash
# install-getSize.sh

echo "Installing getSize command..."

# Create the script
cat > /tmp/getSize << 'EOF'
#!/bin/bash
du -ah | sort -rh | head -10
EOF

# Make executable and install
sudo chmod +x /tmp/getSize
sudo mv /tmp/getSize /usr/local/bin/getSize

echo "getSize installed! Run 'getSize' anywhere."
