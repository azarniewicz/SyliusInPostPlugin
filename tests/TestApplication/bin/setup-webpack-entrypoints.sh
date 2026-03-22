#!/bin/bash

# Script to create dummy webpack entrypoints for testing
# This is required because the test application doesn't compile assets

set -e

BASE_DIR="/app/vendor/sylius/test-application/public/build"

# Create directory structure
mkdir -p "$BASE_DIR/admin"
mkdir -p "$BASE_DIR/shop"
mkdir -p "$BASE_DIR/app/admin"
mkdir -p "$BASE_DIR/app/shop"
mkdir -p "$BASE_DIR/inpost/admin"

# Create admin entrypoints
cat > "$BASE_DIR/admin/entrypoints.json" << 'EOF'
{
  "entrypoints": {
    "admin-entry": {
      "css": [],
      "js": []
    }
  }
}
EOF

# Create shop entrypoints  
cat > "$BASE_DIR/shop/entrypoints.json" << 'EOF'
{
  "entrypoints": {
    "shop-entry": {
      "css": [],
      "js": []
    }
  }
}
EOF

# Create app/admin entrypoints
cat > "$BASE_DIR/app/admin/entrypoints.json" << 'EOF'
{
  "entrypoints": {
    "app-admin-entry": {
      "css": [],
      "js": []
    },
    "plugin-admin-entry": {
      "css": [],
      "js": []
    }
  }
}
EOF

# Create app/shop entrypoints
cat > "$BASE_DIR/app/shop/entrypoints.json" << 'EOF'
{
  "entrypoints": {
    "app-shop-entry": {
      "css": [],
      "js": []
    }
  }
}
EOF

# Create inpost/admin entrypoints
cat > "$BASE_DIR/inpost/admin/entrypoints.json" << 'EOF'
{
  "entrypoints": {
    "bitbag-inpost-admin": {
      "css": [],
      "js": []
    }
  }
}
EOF

echo "Webpack entrypoints setup complete!"
