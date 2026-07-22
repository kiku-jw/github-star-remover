#!/bin/bash

# GitHub Star Remover
# A CLI tool to batch remove all starred repositories from your GitHub profile
# Uses GitHub CLI (gh) for authentication and API access

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
PER_PAGE=100
DELAY=0.5  # Rate limiting delay in seconds

# Functions
print_error() {
    echo -e "${RED}❌ Error:${NC} $1" >&2
}

print_success() {
    echo -e "${GREEN}✅${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ️${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠️${NC} $1"
}

check_gh_cli() {
    if ! command -v gh &> /dev/null; then
        print_error "GitHub CLI (gh) is not installed."
        echo "Install it from: https://cli.github.com/"
        exit 1
    fi
}

check_authentication() {
    if ! gh auth status &> /dev/null; then
        print_error "Not authenticated with GitHub CLI."
        echo "Run: gh auth login"
        exit 1
    fi
}

confirm_action() {
    local count=$1
    echo ""
    print_warning "You are about to remove stars from $count repositories."
    read -p "Are you sure you want to continue? (yes/no): " -r
    echo
    if [[ ! $REPLY =~ ^[Yy][Ee][Ss]$ ]]; then
        print_info "Operation cancelled."
        exit 0
    fi
}

count_starred_repos() {
    local total=0
    local page=1
    
    while true; do
        local count
        count=$(gh api -X GET "user/starred?per_page=$PER_PAGE&page=$page" --jq 'length' 2>/dev/null || echo "0")
        
        if [ "$count" -eq 0 ]; then
            break
        fi
        
        total=$((total + count))
        
        if [ "$count" -lt "$PER_PAGE" ]; then
            break
        fi
        
        page=$((page + 1))
    done
    
    echo "$total"
}

remove_all_stars() {
    local page=1
    local total_removed=0
    local failed=0
    
    echo ""
    print_info "Starting to remove stars..."
    echo ""
    
    while true; do
        print_info "📄 Fetching page $page..."
        
        # Get starred repos for current page
        local repos
        repos=$(gh api -X GET "user/starred?per_page=$PER_PAGE&page=$page" --jq '.[] | "\(.owner.login)/\(.name)"' 2>/dev/null || echo "")
        
        if [ -z "$repos" ]; then
            break
        fi
        
        # Process each repo
        while IFS= read -r repo; do
            if [ -n "$repo" ]; then
                echo -n "⭐ Removing star from: $repo ... "
                
                if gh api -X DELETE "user/starred/$repo" >/dev/null 2>&1; then
                    echo -e "${GREEN}✓${NC}"
                    total_removed=$((total_removed + 1))
                else
                    echo -e "${RED}✗${NC}"
                    failed=$((failed + 1))
                fi
                
                sleep "$DELAY"  # Rate limiting
            fi
        done <<< "$repos"
        
        # Check if we got fewer results than per_page (last page)
        local count
        count=$(echo "$repos" | wc -l | tr -d ' ')
        if [ "$count" -lt "$PER_PAGE" ]; then
            break
        fi
        
        page=$((page + 1))
    done
    
    echo ""
    if [ "$failed" -eq 0 ]; then
        print_success "Done! Removed stars from $total_removed repositories."
    else
        print_warning "Removed stars from $total_removed repositories. Failed: $failed"
    fi
}

# Main execution
main() {
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "  🧹 GitHub Star Remover"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    
    # Pre-flight checks
    check_gh_cli
    check_authentication
    
    # Count total starred repos
    print_info "Counting starred repositories..."
    local total_count
    total_count=$(count_starred_repos)
    
    if [ "$total_count" -eq 0 ]; then
        print_success "No starred repositories found. Nothing to remove."
        exit 0
    fi
    
    print_info "Found $total_count starred repositories."
    
    # Confirm action
    confirm_action "$total_count"
    
    # Remove stars
    remove_all_stars
    
    # Final verification
    local remaining
    remaining=$(count_starred_repos)
    
    if [ "$remaining" -eq 0 ]; then
        print_success "All stars have been successfully removed!"
    else
        print_warning "$remaining repositories still have stars. You may need to run the script again."
    fi
}

# Run main function
main
