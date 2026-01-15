#!/bin/bash

# PAI Documentation Viewer
# Script để browse và view markdown files trong repository

set -e

PAI_DIR="/home/user/Personal_AI_Infrastructure"
cd "$PAI_DIR"

# Colors for better visibility
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

function show_header() {
    echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║         PAI Documentation Viewer                       ║${NC}"
    echo -e "${CYAN}║         Personal AI Infrastructure                     ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

function list_all_docs() {
    echo -e "${YELLOW}📚 All Markdown Files in Repository:${NC}\n"

    local count=1

    echo -e "${GREEN}📖 Main Documentation:${NC}"
    echo "  $count. README.md"
    ((count++))
    echo "  $count. FOLDER_STRUCTURE.md"
    ((count++))
    echo "  $count. PACKS.md"
    ((count++))
    echo "  $count. SECURITY.md"
    ((count++))

    echo -e "\n${GREEN}📦 Bundles:${NC}"
    echo "  $count. Bundles/README.md"
    ((count++))
    echo "  $count. Bundles/Kai/README.md"
    ((count++))

    echo -e "\n${GREEN}🎯 Packs:${NC}"
    echo "  $count. Packs/README.md"
    ((count++))
    echo "  $count. Packs/icons/README.md"
    ((count++))
    echo "  $count. Packs/kai-hook-system.md"
    ((count++))
    echo "  $count. Packs/kai-history-system.md"
    ((count++))
    echo "  $count. Packs/kai-core-install.md"
    ((count++))
    echo "  $count. Packs/kai-voice-system.md"
    ((count++))
    echo "  $count. Packs/kai-observability-server.md"
    ((count++))
    echo "  $count. Packs/kai-art-skill.md"
    ((count++))
    echo "  $count. Packs/kai-agents-skill.md"
    ((count++))
    echo "  $count. Packs/kai-prompting-skill.md"
    ((count++))

    echo -e "\n${GREEN}🔧 Tools:${NC}"
    echo "  $count. Tools/README.md"
    ((count++))
    echo "  $count. Tools/CheckPAIState.md"
    ((count++))
    echo "  $count. Tools/PAIPackTemplate.md"
    ((count++))
    echo "  $count. Tools/PAIBundleTemplate.md"
    ((count++))

    echo -e "\n${BLUE}Total: $((count-1)) markdown files${NC}"
}

function show_menu() {
    echo ""
    echo -e "${YELLOW}🎯 Quick Actions:${NC}"
    echo "  [1] View README.md (Main documentation)"
    echo "  [2] View FOLDER_STRUCTURE.md (Codebase structure guide)"
    echo "  [3] View PACKS.md (Pack system specification)"
    echo "  [4] View SECURITY.md (Security policies)"
    echo "  [5] Browse Bundles documentation"
    echo "  [6] Browse Packs documentation"
    echo "  [7] Browse Tools documentation"
    echo "  [8] List all markdown files"
    echo "  [9] Open specific file by path"
    echo "  [0] Exit"
    echo ""
}

function view_file() {
    local file="$1"

    if [ ! -f "$file" ]; then
        echo -e "${RED}❌ File not found: $file${NC}"
        return 1
    fi

    echo -e "${GREEN}📄 Viewing: $file${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"

    # Check if bat is available (better markdown viewer)
    if command -v bat &> /dev/null; then
        bat --style=plain --paging=always "$file"
    elif command -v less &> /dev/null; then
        less "$file"
    else
        cat "$file" | more
    fi
}

function browse_directory() {
    local dir="$1"
    local title="$2"

    echo -e "${YELLOW}📁 $title${NC}\n"

    local files=($(find "$dir" -name "*.md" -type f | sort))

    if [ ${#files[@]} -eq 0 ]; then
        echo -e "${RED}No markdown files found in $dir${NC}"
        return
    fi

    local count=1
    for file in "${files[@]}"; do
        local rel_path="${file#$PAI_DIR/}"
        local size=$(du -h "$file" | cut -f1)
        echo "  [$count] $rel_path ($size)"
        ((count++))
    done

    echo ""
    read -p "Select file number (or 0 to go back): " choice

    if [ "$choice" -eq 0 ]; then
        return
    elif [ "$choice" -ge 1 ] && [ "$choice" -lt "$count" ]; then
        view_file "${files[$((choice-1))]}"
    else
        echo -e "${RED}Invalid selection${NC}"
    fi
}

# Main loop
show_header
list_all_docs

while true; do
    show_menu
    read -p "$(echo -e ${CYAN}Select option: ${NC})" choice

    case $choice in
        1)
            view_file "$PAI_DIR/README.md"
            ;;
        2)
            view_file "$PAI_DIR/FOLDER_STRUCTURE.md"
            ;;
        3)
            view_file "$PAI_DIR/PACKS.md"
            ;;
        4)
            view_file "$PAI_DIR/SECURITY.md"
            ;;
        5)
            browse_directory "$PAI_DIR/Bundles" "Bundles Documentation"
            ;;
        6)
            browse_directory "$PAI_DIR/Packs" "Packs Documentation"
            ;;
        7)
            browse_directory "$PAI_DIR/Tools" "Tools Documentation"
            ;;
        8)
            list_all_docs
            ;;
        9)
            echo ""
            read -p "Enter file path (relative to repo root): " filepath
            view_file "$PAI_DIR/$filepath"
            ;;
        0)
            echo -e "${GREEN}👋 Goodbye!${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}❌ Invalid option${NC}"
            ;;
    esac
done
