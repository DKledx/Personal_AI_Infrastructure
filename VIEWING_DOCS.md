# Hướng dẫn Xem Markdown Files trong Repository

## 📋 Tổng quan

Repository này có **20 markdown files** chứa documentation, specifications, và guides. Đây là hướng dẫn đầy đủ các cách để xem chúng.

## 🗂️ Danh sách File Categories

### 📖 Main Documentation (4 files)
```
README.md                 - Main project documentation (1,052 lines)
FOLDER_STRUCTURE.md       - Codebase structure guide
PACKS.md                  - Pack system specification (281 lines)
SECURITY.md               - Security policies (267 lines)
```

### 📦 Bundles (2 files)
```
Bundles/README.md         - Bundle system overview
Bundles/Kai/README.md     - Official PAI bundle guide
```

### 🎯 Packs (9 files)
```
Packs/README.md                    - Pack system documentation
Packs/icons/README.md              - Icon specifications
Packs/kai-hook-system.md           - Event-driven automation (49 KB)
Packs/kai-history-system.md        - Context tracking (57 KB)
Packs/kai-core-install.md          - Skills + Identity (50 KB)
Packs/kai-voice-system.md          - Voice notifications (91 KB)
Packs/kai-observability-server.md  - Monitoring (53 KB)
Packs/kai-art-skill.md             - Visual generation (62 KB)
Packs/kai-agents-skill.md          - Agent composition (56 KB)
Packs/kai-prompting-skill.md       - Meta-prompting (52 KB)
```

### 🔧 Tools (4 files)
```
Tools/README.md              - Tools overview
Tools/CheckPAIState.md       - Installation diagnostic (8 KB)
Tools/PAIPackTemplate.md     - Pack creation spec (38 KB)
Tools/PAIBundleTemplate.md   - Bundle creation spec (16 KB)
```

---

## 🎯 Cách 1: Interactive Script (Recommended)

### Sử dụng script tương tác để browse docs:

```bash
# Chạy script
./view-docs.sh

# Hoặc
bash view-docs.sh
```

**Features:**
- ✅ Menu tương tác dễ sử dụng
- ✅ Browse theo categories (Bundles, Packs, Tools)
- ✅ Quick access tới main docs
- ✅ Syntax highlighting (nếu có `bat` installed)
- ✅ Pagination tự động

---

## 🎯 Cách 2: Terminal Viewers

### Option A: Using `less` (Built-in)

```bash
# View file with scrolling
less README.md

# Keyboard shortcuts:
# Space     - Next page
# b         - Previous page
# /pattern  - Search
# n         - Next search result
# q         - Quit
```

### Option B: Using `cat` (Simple)

```bash
# Print to terminal
cat README.md

# With line numbers
cat -n README.md

# Pipe to less for long files
cat README.md | less
```

### Option C: Using `bat` (Recommended - needs installation)

```bash
# Install bat (better cat with syntax highlighting)
sudo apt-get install bat    # Debian/Ubuntu
# or
cargo install bat           # Using Rust cargo

# View file with syntax highlighting
bat README.md

# With line numbers and Git integration
bat --style=full README.md
```

### Option D: Using `glow` (Markdown Renderer)

```bash
# Install glow
go install github.com/charmbracelet/glow@latest
# or
sudo apt install glow

# View rendered markdown
glow README.md

# With pager
glow -p README.md
```

---

## 🎯 Cách 3: Text Editors

### Option A: nano (Beginner-friendly)

```bash
nano README.md

# Keyboard shortcuts:
# Ctrl+O  - Save
# Ctrl+X  - Exit
# Ctrl+W  - Search
# Ctrl+K  - Cut line
```

### Option B: vim (Advanced)

```bash
vim README.md

# Basic commands:
# i       - Insert mode
# Esc     - Normal mode
# :w      - Save
# :q      - Quit
# :wq     - Save and quit
# /text   - Search
```

### Option C: VS Code

```bash
# Open specific file
code README.md

# Open entire directory
code .

# Open with specific language mode
code --goto README.md:1
```

### Option D: Sublime Text

```bash
subl README.md
```

---

## 🎯 Cách 4: Web Browser (GitHub/GitLab)

### View trên GitHub:

```
https://github.com/DKledx/Personal_AI_Infrastructure/blob/main/README.md
```

**Advantages:**
- ✅ Rendered markdown với formatting
- ✅ Table of contents tự động
- ✅ Code syntax highlighting
- ✅ Image previews
- ✅ Easy navigation

### Browse repository structure:

```
https://github.com/DKledx/Personal_AI_Infrastructure/tree/main
```

---

## 🎯 Cách 5: Markdown Previewers

### Option A: Grip (GitHub Readme Instant Preview)

```bash
# Install
pip install grip

# Preview README.md in browser
grip README.md

# Custom port
grip README.md 8080

# Then open: http://localhost:6419
```

### Option B: Markdown Live Preview

```bash
# Install
npm install -g markdown-preview

# Preview
markdown-preview README.md
```

---

## 🎯 Cách 6: Quick Commands

### List tất cả markdown files:

```bash
# Simple list
find . -name "*.md" -type f

# With sizes
find . -name "*.md" -type f -exec ls -lh {} \; | awk '{print $9, $5}'

# Tree view (if tree installed)
tree -P "*.md"
```

### Search trong markdown files:

```bash
# Search for keyword
grep -r "keyword" --include="*.md"

# With line numbers
grep -rn "keyword" --include="*.md"

# With context (2 lines before and after)
grep -rn -C 2 "keyword" --include="*.md"
```

### Count lines in markdown files:

```bash
# All markdown files
find . -name "*.md" -type f | xargs wc -l

# Specific file
wc -l README.md
```

---

## 🎯 Cách 7: Create Custom Aliases

Add to your `~/.bashrc` or `~/.zshrc`:

```bash
# Quick aliases for viewing docs
alias pai-readme='bat /home/user/Personal_AI_Infrastructure/README.md'
alias pai-structure='bat /home/user/Personal_AI_Infrastructure/FOLDER_STRUCTURE.md'
alias pai-packs='bat /home/user/Personal_AI_Infrastructure/PACKS.md'
alias pai-security='bat /home/user/Personal_AI_Infrastructure/SECURITY.md'

# Browse packs
alias pai-browse='cd /home/user/Personal_AI_Infrastructure && ./view-docs.sh'

# List all docs
alias pai-docs='find /home/user/Personal_AI_Infrastructure -name "*.md" -type f | sort'
```

Then reload:
```bash
source ~/.bashrc
```

Usage:
```bash
pai-readme      # View main README
pai-structure   # View folder structure
pai-packs       # View pack specs
pai-browse      # Interactive browser
```

---

## 🎯 Cách 8: One-Liners cho từng file

### Main Documentation

```bash
# README - Main docs
less README.md

# Folder Structure - Complete guide
less FOLDER_STRUCTURE.md

# Packs - Pack system
less PACKS.md

# Security - Security policies
less SECURITY.md
```

### Bundles

```bash
# Bundles overview
less Bundles/README.md

# Kai bundle
less Bundles/Kai/README.md
```

### Packs

```bash
# Packs overview
less Packs/README.md

# Individual packs
less Packs/kai-hook-system.md
less Packs/kai-history-system.md
less Packs/kai-core-install.md
less Packs/kai-voice-system.md
less Packs/kai-observability-server.md
less Packs/kai-art-skill.md
less Packs/kai-agents-skill.md
less Packs/kai-prompting-skill.md
```

### Tools

```bash
# Tools overview
less Tools/README.md

# Diagnostic tool
less Tools/CheckPAIState.md

# Templates
less Tools/PAIPackTemplate.md
less Tools/PAIBundleTemplate.md
```

---

## 🎯 Recommended Reading Order

### For New Users (Start Here):

```bash
1. less README.md                    # Understand the project
2. less FOLDER_STRUCTURE.md          # Navigate the codebase
3. less Bundles/Kai/README.md        # See production example
4. less Packs/README.md              # Understand pack system
```

### For Developers:

```bash
1. less PACKS.md                     # Pack specification
2. less Tools/PAIPackTemplate.md     # Pack creation guide
3. less SECURITY.md                  # Security guidelines
4. less Packs/kai-hook-system.md     # Foundation pack
```

### For Installation:

```bash
1. less Bundles/Kai/README.md        # Installation guide
2. less Packs/kai-hook-system.md     # First pack
3. less Packs/kai-history-system.md  # Second pack
4. less Packs/kai-core-install.md    # Third pack
```

---

## 💡 Tips & Tricks

### 1. **Search across all markdown files:**

```bash
# Find keyword in all docs
grep -r "keyword" . --include="*.md"

# Case insensitive
grep -ri "keyword" . --include="*.md"

# Show filename and line number
grep -rn "keyword" . --include="*.md"
```

### 2. **Extract headings from markdown:**

```bash
# Get all headings
grep "^#" README.md

# Get level 2 headings only
grep "^##" README.md

# Table of contents
grep "^#" README.md | sed 's/^#/  /'
```

### 3. **Count words in documentation:**

```bash
# Single file
wc -w README.md

# All markdown files
find . -name "*.md" -exec wc -w {} \; | awk '{sum+=$1} END {print sum}'
```

### 4. **Find longest files:**

```bash
find . -name "*.md" -exec wc -l {} \; | sort -rn | head -10
```

### 5. **Create quick reference:**

```bash
# Generate index of all markdown files
echo "# PAI Documentation Index" > doc-index.md
find . -name "*.md" | sort | while read f; do
    echo "- [$f]($f)" >> doc-index.md
done
```

---

## 🔧 Troubleshooting

### File not found?

```bash
# Verify file exists
ls -la README.md

# Search for file
find . -name "README.md"

# Check current directory
pwd
```

### Can't scroll in terminal?

```bash
# Use less instead of cat
less README.md

# Or pipe to more
cat README.md | more
```

### Encoding issues?

```bash
# Check file encoding
file README.md

# Convert if needed
iconv -f ISO-8859-1 -t UTF-8 README.md > README-utf8.md
```

---

## 📚 Tool Installation

### Install recommended tools:

```bash
# bat - Better cat with syntax highlighting
sudo apt-get install bat

# glow - Markdown renderer
sudo apt install glow

# grip - GitHub README preview
pip install grip

# tree - Directory tree viewer
sudo apt-get install tree

# fd - Better find
sudo apt-get install fd-find

# ripgrep - Better grep
sudo apt-get install ripgrep
```

---

## 🎓 Learning Resources

- **Markdown Syntax:** https://www.markdownguide.org/
- **Terminal Navigation:** https://missing.csail.mit.edu/
- **Vim Tutorial:** Run `vimtutor` in terminal
- **Less Commands:** `man less` or `less --help`

---

## 🔗 Quick Links

- [Main README](README.md) - Project overview
- [Folder Structure](FOLDER_STRUCTURE.md) - Navigation guide
- [Pack System](PACKS.md) - Pack specification
- [Security](SECURITY.md) - Security policies
- [Bundles](Bundles/) - Bundle collections
- [Packs](Packs/) - Individual packs
- [Tools](Tools/) - Development utilities

---

**Created:** 2025-12-31
**Purpose:** Complete guide for viewing markdown documentation in PAI repository

*Happy reading! 📖*
