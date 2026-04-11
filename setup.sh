#!/bin/bash

# Template KMP Library Setup Script
# This script replaces placeholders throughout the project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Function to print colored messages
print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_prompt() {
    echo -e "${CYAN}❯${NC} $1"
}

# Validation functions
validate_project_name() {
    local name=$1
    if [[ -z "$name" ]]; then
        print_error "Project name cannot be empty"
        return 1
    fi
    if [[ ! "$name" =~ ^[a-z0-9_-]+$ ]]; then
        print_error "Project name should only contain lowercase letters, numbers, hyphens, and underscores"
        return 1
    fi
    if [[ ! "$name" =~ ^[a-z] ]]; then
        print_error "Project name must start with a lowercase letter"
        return 1
    fi
    return 0
}

validate_username() {
    local username=$1
    if [[ -z "$username" ]]; then
        print_error "Username cannot be empty"
        return 1
    fi
    if [[ ! "$username" =~ ^[a-zA-Z0-9_-]+$ ]]; then
        print_error "Username should only contain letters, numbers, hyphens, and underscores"
        return 1
    fi
    return 0
}

validate_name() {
    local name=$1
    if [[ -z "$name" ]]; then
        print_error "Name cannot be empty"
        return 1
    fi
    return 0
}

validate_email() {
    local email=$1
    if [[ -z "$email" ]]; then
        print_error "Email cannot be empty"
        return 1
    fi
    if [[ ! "$email" =~ ^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]]; then
        print_error "Invalid email format"
        return 1
    fi
    return 0
}

validate_year() {
    local year=$1
    if [[ -z "$year" ]]; then
        print_error "Year cannot be empty"
        return 1
    fi
    if [[ ! "$year" =~ ^[0-9]{4}$ ]]; then
        print_error "Year must be a 4-digit number"
        return 1
    fi
    if [[ $year -lt 2000 || $year -gt 2100 ]]; then
        print_error "Year must be between 2000 and 2100"
        return 1
    fi
    return 0
}

validate_url() {
    local url=$1
    if [[ -z "$url" ]]; then
        print_error "URL cannot be empty"
        return 1
    fi
    if [[ ! "$url" =~ ^https?:// ]]; then
        print_error "URL must start with http:// or https://"
        return 1
    fi
    return 0
}

validate_package() {
    local package=$1
    if [[ -z "$package" ]]; then
        print_error "Package name cannot be empty"
        return 1
    fi
    if [[ ! "$package" =~ ^[a-z][a-z0-9]*(\.[a-z][a-z0-9]*)+$ ]]; then
        print_error "Invalid package format. Use format like 'com.example' or 'io.github.username'"
        return 1
    fi
    return 0
}

# Print banner
clear
echo ""
echo "╔════════════════════════════════════════════════════════╗"
echo "║          KMP Library Template Setup                   ║"
echo "║     Configure your new Kotlin Multiplatform project   ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""

# Get current year for default
CURRENT_YEAR=$(date +%Y)

# Collect project information
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${CYAN}Project Information${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# Project Name
while true; do
    print_prompt "Enter project name (e.g., 'myawesomelib'):"
    read -p "  → " PROJECT_NAME
    if validate_project_name "$PROJECT_NAME"; then
        break
    fi
    echo ""
done
echo ""

# Base Package
DEFAULT_PACKAGE="com.dontsaybojio"
while true; do
    print_prompt "Enter base package [${DEFAULT_PACKAGE}]:"
    read -p "  → " BASE_PACKAGE
    BASE_PACKAGE=${BASE_PACKAGE:-$DEFAULT_PACKAGE}
    if validate_package "$BASE_PACKAGE"; then
        break
    fi
    echo ""
done
echo ""

# Username
while true; do
    print_prompt "Enter GitHub username (e.g., 'johndoe'):"
    read -p "  → " USERNAME
    if validate_username "$USERNAME"; then
        break
    fi
    echo ""
done
echo ""

# Developer Name
while true; do
    print_prompt "Enter your full name (e.g., 'John Doe'):"
    read -p "  → " DEV_NAME
    if validate_name "$DEV_NAME"; then
        break
    fi
    echo ""
done
echo ""

# Developer Email
while true; do
    print_prompt "Enter your email (e.g., 'john@example.com'):"
    read -p "  → " DEV_EMAIL
    if validate_email "$DEV_EMAIL"; then
        break
    fi
    echo ""
done
echo ""

# Copyright Year
while true; do
    print_prompt "Enter copyright year [${CURRENT_YEAR}]:"
    read -p "  → " COPYRIGHT_YEAR
    COPYRIGHT_YEAR=${COPYRIGHT_YEAR:-$CURRENT_YEAR}
    if validate_year "$COPYRIGHT_YEAR"; then
        break
    fi
    echo ""
done
echo ""

# Project URL (with auto-suggestion)
SUGGESTED_URL="https://github.com/${USERNAME}/${PROJECT_NAME}"
while true; do
    print_prompt "Enter project URL [${SUGGESTED_URL}]:"
    read -p "  → " PROJECT_URL
    PROJECT_URL=${PROJECT_URL:-$SUGGESTED_URL}
    if validate_url "$PROJECT_URL"; then
        break
    fi
    echo ""
done

# Calculate full package name
FULL_PACKAGE="${BASE_PACKAGE}.${PROJECT_NAME}"

# Summary
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${CYAN}Configuration Summary${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "  Project Name:     ${GREEN}${PROJECT_NAME}${NC}"
echo "  Base Package:     ${GREEN}${BASE_PACKAGE}${NC}"
echo "  Full Package:     ${GREEN}${FULL_PACKAGE}${NC}"
echo "  GitHub Username:  ${GREEN}${USERNAME}${NC}"
echo "  Developer Name:   ${GREEN}${DEV_NAME}${NC}"
echo "  Developer Email:  ${GREEN}${DEV_EMAIL}${NC}"
echo "  Copyright Year:   ${GREEN}${COPYRIGHT_YEAR}${NC}"
echo "  Project URL:      ${GREEN}${PROJECT_URL}${NC}"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

print_warning "The following will be updated:"
echo "  • File contents (package names, configurations, etc.)"
echo "  • Directory names"
echo "  • Maven publishing details"
echo "  • Developer information"
echo ""
read -p "Continue with these settings? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_info "Setup cancelled"
    exit 0
fi

echo ""
print_info "Starting setup process..."
echo ""

# Counter for changes
FILE_COUNT=0
DIR_COUNT=0

# Step 1: Update file contents with all placeholders
print_info "Updating file contents..."

# Find all text files (excluding binary files, build outputs, and git)
FILES=$(find . -type f \
    -not -path "*/build/*" \
    -not -path "*/.gradle/*" \
    -not -path "*/.git/*" \
    -not -path "*/.idea/*" \
    -not -path "*/.kotlin/*" \
    -not -path "*/kotlin-js-store/*" \
    -not -path "*.png" \
    -not -path "*.jpg" \
    -not -path "*.jpeg" \
    -not -path "*.gif" \
    -not -path "*.jar" \
    -not -path "*.so" \
    -not -path "*.dylib" \
    -not -path "*/gradlew" \
    -not -path "*/gradle-wrapper.jar" \
    -not -path "*/setup.sh")

for file in $FILES; do
    MODIFIED=false
    
    # Check if file contains any of our placeholders
    if grep -qE "xxx|USERNAME|NAME|EMAIL|YEAR|PROJECT_URL|com\.dontsaybojio" "$file" 2>/dev/null; then
        # Create temporary file for replacements
        TMP_FILE="${file}.tmp"
        
        # Escape dots in package names for sed
        BASE_PACKAGE_ESCAPED=$(echo "$BASE_PACKAGE" | sed 's/\./\\./g')
        
        if [[ "$OSTYPE" == "darwin"* ]]; then
            # macOS - replace package first, then xxx
            sed "s/com\.dontsaybojio/$BASE_PACKAGE_ESCAPED/g" "$file" | \
            sed "s/xxx/$PROJECT_NAME/g" | \
            sed "s/USERNAME/$USERNAME/g" | \
            sed "s/NAME/$DEV_NAME/g" | \
            sed "s/EMAIL/$DEV_EMAIL/g" | \
            sed "s/YEAR/$COPYRIGHT_YEAR/g" | \
            sed "s|PROJECT_URL|$PROJECT_URL|g" > "$TMP_FILE"
        else
            # Linux - replace package first, then xxx
            sed "s/com\.dontsaybojio/$BASE_PACKAGE_ESCAPED/g" "$file" | \
            sed "s/xxx/$PROJECT_NAME/g" | \
            sed "s/USERNAME/$USERNAME/g" | \
            sed "s/NAME/$DEV_NAME/g" | \
            sed "s/EMAIL/$DEV_EMAIL/g" | \
            sed "s/YEAR/$COPYRIGHT_YEAR/g" | \
            sed "s|PROJECT_URL|$PROJECT_URL|g" > "$TMP_FILE"
        fi
        
        mv "$TMP_FILE" "$file"
        ((FILE_COUNT++))
        echo "  • Updated: $file"
    fi
done

print_success "Updated $FILE_COUNT files"
echo ""

# Step 2: Rename directories (bottom-up to avoid path issues)
print_info "Renaming directories..."

# Find all directories containing 'xxx' in their name (bottom-up)
# Using -depth ensures we process deepest directories first
DIRS=$(find . -depth -type d -name "*xxx*" \
    -not -path "*/build/*" \
    -not -path "*/.gradle/*" \
    -not -path "*/.git/*" \
    -not -path "*/.idea/*" \
    -not -path "*/.kotlin/*" \
    -not -path "*/kotlin-js-store/*" 2>/dev/null)

for dir in $DIRS; do
    # Check if directory still exists (it might have been moved by a parent rename)
    if [[ -d "$dir" ]]; then
        NEW_DIR=$(echo "$dir" | sed "s|/xxx/|/$PROJECT_NAME/|g; s|/xxx$|/$PROJECT_NAME|g")
        if [[ "$dir" != "$NEW_DIR" ]]; then
            mv "$dir" "$NEW_DIR" 2>/dev/null || true
            ((DIR_COUNT++))
            echo "  • Renamed: $dir → $NEW_DIR"
        fi
    fi
done

print_success "Renamed $DIR_COUNT directories"
echo ""

# Step 3: Rename package directory structure if needed
if [[ "$BASE_PACKAGE" != "com.dontsaybojio" ]]; then
    print_info "Updating package directory structure..."
    
    # Convert package names to directory paths
    OLD_PACKAGE_PATH="com/dontsaybojio"
    NEW_PACKAGE_PATH=$(echo "$BASE_PACKAGE" | tr '.' '/')
    
    # Find all directories with com/dontsaybojio structure
    PACKAGE_DIRS=$(find . -type d -path "*/$OLD_PACKAGE_PATH" \
        -not -path "*/build/*" \
        -not -path "*/.gradle/*" \
        -not -path "*/.git/*" \
        -not -path "*/.idea/*" \
        -not -path "*/.kotlin/*" \
        -not -path "*/kotlin-js-store/*" 2>/dev/null)
    
    PKG_DIR_COUNT=0
    for dir in $PACKAGE_DIRS; do
        # Get the parent directory (should be kotlin/)
        PARENT_DIR=$(dirname "$dir")
        NEW_FULL_PATH="$PARENT_DIR/$NEW_PACKAGE_PATH"
        
        # Create new package structure
        mkdir -p "$NEW_FULL_PATH"
        
        # Move contents from old to new (project name directory should already be renamed from xxx)
        if [[ -d "$dir/$PROJECT_NAME" ]]; then
            # Avoid moving into itself
            if [[ "$dir/$PROJECT_NAME" != "$NEW_FULL_PATH/$PROJECT_NAME" ]]; then
                mv "$dir/$PROJECT_NAME" "$NEW_FULL_PATH/" 2>/dev/null || true
                ((PKG_DIR_COUNT++))
                echo "  • Moved: $dir/$PROJECT_NAME → $NEW_FULL_PATH/$PROJECT_NAME"
            fi
        fi
    done
    
    # Clean up old package structure (only if empty or only contained moved project)
    OLD_PACKAGE_DIRS=$(find . -type d -path "*/com/dontsaybojio" \
        -not -path "*/build/*" \
        -not -path "*/.gradle/*" \
        -not -path "*/.git/*" \
        -not -path "*/.idea/*" \
        -not -path "*/.kotlin/*" \
        -not -path "*/kotlin-js-store/*" 2>/dev/null)
    
    for old_pkg_dir in $OLD_PACKAGE_DIRS; do
        # Only remove if directory is empty (contents were moved)
        if [[ -d "$old_pkg_dir" ]]; then
            # Check if directory is empty or only has hidden files
            if [[ -z "$(ls -A "$old_pkg_dir" 2>/dev/null | grep -v '^\.')" ]]; then
                rm -rf "$old_pkg_dir" 2>/dev/null || true
                echo "  • Cleaned up empty: $old_pkg_dir"
            else
                echo "  • Preserved (has other content): $old_pkg_dir"
            fi
        fi
    done
    
    # Clean up empty com directory if it exists and is empty
    find . -type d -name "com" -empty \
        -not -path "*/build/*" \
        -not -path "*/.gradle/*" \
        -not -path "*/.git/*" \
        -exec rmdir {} + 2>/dev/null || true
    
    print_success "Updated package structure ($PKG_DIR_COUNT directories moved)"
    echo ""
fi

# Step 3.5: Clean up duplicate com/com paths if they exist
print_info "Checking for duplicate package paths..."
DUPLICATE_COUNT=0

# Find any com/com patterns that shouldn't exist
COM_COM_PATHS=$(find . -type d -path "*/com/com/*" \
    -not -path "*/build/*" \
    -not -path "*/.gradle/*" \
    -not -path "*/.git/*" \
    -not -path "*/.idea/*" \
    -not -path "*/.kotlin/*" \
    -not -path "*/kotlin-js-store/*" 2>/dev/null | head -1)

if [[ -n "$COM_COM_PATHS" ]]; then
    print_warning "Found duplicate com/com paths, fixing..."
    
    # Find all kotlin source directories
    SOURCE_ROOTS=$(find . -type d \( -name "commonMain" -o -name "androidMain" -o -name "iosMain" -o -name "desktopMain" -o -name "wasmJsMain" \) \
        -not -path "*/build/*" \
        -not -path "*/.gradle/*" \
        -not -path "*/.git/*" 2>/dev/null)
    
    for source_root in $SOURCE_ROOTS; do
        KOTLIN_DIR="$source_root/kotlin"
        
        # Check if com/com exists in this kotlin directory
        if [[ -d "$KOTLIN_DIR/com/com" ]]; then
            # Get the content after com/com
            INNER_COM_PATH="$KOTLIN_DIR/com/com"
            
            # Move contents up one level
            for item in "$INNER_COM_PATH"/*; do
                if [[ -e "$item" ]]; then
                    ITEM_NAME=$(basename "$item")
                    TARGET="$KOTLIN_DIR/com/$ITEM_NAME"
                    
                    if [[ "$item" != "$TARGET" ]]; then
                        # If target exists, merge directories
                        if [[ -d "$TARGET" && -d "$item" ]]; then
                            # Move all contents
                            cp -r "$item/"* "$TARGET/" 2>/dev/null || true
                        else
                            mv "$item" "$TARGET" 2>/dev/null || true
                        fi
                        ((DUPLICATE_COUNT++))
                        echo "  • Fixed: $item → $TARGET"
                    fi
                fi
            done
            
            # Remove the duplicate com directory if empty
            rmdir "$INNER_COM_PATH" 2>/dev/null || true
        fi
    done
    
    print_success "Fixed $DUPLICATE_COUNT duplicate path issues"
else
    print_success "No duplicate paths found"
fi
echo ""

# Step 3.6: Clean up duplicate project name directories
print_info "Checking for duplicate project name directories..."
DUPLICATE_PROJECT_COUNT=0

# Convert package path
PACKAGE_PATH=$(echo "$BASE_PACKAGE" | tr '.' '/')

# Find all kotlin source directories
SOURCE_ROOTS=$(find . -type d \( -name "commonMain" -o -name "androidMain" -o -name "iosMain" -o -name "desktopMain" -o -name "wasmJsMain" \) \
    -not -path "*/build/*" \
    -not -path "*/.gradle/*" \
    -not -path "*/.git/*" 2>/dev/null)

for source_root in $SOURCE_ROOTS; do
    KOTLIN_DIR="$source_root/kotlin"
    
    # Check for pattern: kotlin/{package}/{projectname}/{projectname}
    DUPLICATE_PATH="$KOTLIN_DIR/$PACKAGE_PATH/$PROJECT_NAME/$PROJECT_NAME"
    
    if [[ -d "$DUPLICATE_PATH" ]]; then
        print_warning "Found duplicate project directory: $DUPLICATE_PATH"
        
        # Target path (one level up)
        TARGET_PATH="$KOTLIN_DIR/$PACKAGE_PATH/$PROJECT_NAME"
        
        # Move all contents from duplicate to parent
        for item in "$DUPLICATE_PATH"/*; do
            if [[ -e "$item" ]]; then
                ITEM_NAME=$(basename "$item")
                TARGET_ITEM="$TARGET_PATH/$ITEM_NAME"
                
                # Move item to parent directory
                if [[ "$item" != "$TARGET_ITEM" ]]; then
                    mv "$item" "$TARGET_PATH/" 2>/dev/null || true
                    ((DUPLICATE_PROJECT_COUNT++))
                    echo "  • Moved up: $item → $TARGET_PATH/"
                fi
            fi
        done
        
        # Remove the now-empty duplicate directory
        rmdir "$DUPLICATE_PATH" 2>/dev/null || true
        echo "  • Removed duplicate directory: $DUPLICATE_PATH"
    fi
done

if [[ $DUPLICATE_PROJECT_COUNT -gt 0 ]]; then
    print_success "Fixed $DUPLICATE_PROJECT_COUNT duplicate project directory issues"
else
    print_success "No duplicate project directories found"
fi
echo ""

# Step 3.7: Handle androidApp package structure
if [[ "$BASE_PACKAGE" != "com.dontsaybojio" ]]; then
    print_info "Updating androidApp package structure..."
    
    ANDROIDAPP_COUNT=0
    OLD_PACKAGE_PATH="com/dontsaybojio"
    NEW_PACKAGE_PATH=$(echo "$BASE_PACKAGE" | tr '.' '/')
    
    # Check if androidApp exists
    if [[ -d "androidApp/src/main/kotlin/$OLD_PACKAGE_PATH/androidapp" ]]; then
        # Create new package structure
        mkdir -p "androidApp/src/main/kotlin/$NEW_PACKAGE_PATH"
        
        # Move androidapp directory
        mv "androidApp/src/main/kotlin/$OLD_PACKAGE_PATH/androidapp" \
           "androidApp/src/main/kotlin/$NEW_PACKAGE_PATH/" 2>/dev/null || true
        
        ((ANDROIDAPP_COUNT++))
        echo "  • Moved: androidApp/src/main/kotlin/$OLD_PACKAGE_PATH/androidapp → androidApp/src/main/kotlin/$NEW_PACKAGE_PATH/androidapp"
        
        # Clean up old structure if empty
        if [[ -d "androidApp/src/main/kotlin/$OLD_PACKAGE_PATH" ]]; then
            if [[ -z "$(ls -A "androidApp/src/main/kotlin/$OLD_PACKAGE_PATH" 2>/dev/null | grep -v '^\.')" ]]; then
                rm -rf "androidApp/src/main/kotlin/$OLD_PACKAGE_PATH" 2>/dev/null || true
                echo "  • Cleaned up: androidApp/src/main/kotlin/$OLD_PACKAGE_PATH"
            fi
        fi
        
        print_success "Updated androidApp package structure"
    else
        print_success "No androidApp package migration needed"
    fi
    echo ""
fi

# Step 4: Update .idea project name if exists
if [[ -f ".idea/.name" ]]; then
    print_info "Updating IDE project name..."
    echo "$PROJECT_NAME" > ".idea/.name"
    print_success "IDE project name updated"
    echo ""
fi

# Summary
echo ""
echo "╔════════════════════════════════════════════════════════╗"
echo "║               Setup Complete!                          ║"
echo "╚════════════════════════════════════════════════════════╝"
echo ""
print_success "Successfully configured your KMP library template"
print_success "Updated $FILE_COUNT files and $DIR_COUNT directories"
echo ""
print_info "Next steps:"
echo "  1. Review the changes:     ${CYAN}git diff${NC}"
echo "  2. Test the build:         ${CYAN}./gradlew clean build${NC}"
echo "  3. Commit your changes:    ${CYAN}git add . && git commit -m 'Initial setup'${NC}"
echo ""

# Offer to delete setup script
read -p "Delete this setup script? (y/n): " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    print_info "Deleting setup.sh..."
    rm -- "$0"
    print_success "Setup script deleted"
else
    print_info "Setup script kept (you can delete it manually later)"
fi

echo ""
print_success "All done! Happy coding! 🚀"
echo ""
