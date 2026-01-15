# Cấu trúc Thư mục - Personal AI Infrastructure

> **Tài liệu này**: Hướng dẫn nghiên cứu cấu trúc thư mục của PAI project, giải thích chức năng và điểm cần chú ý của mỗi folder.

## 📂 Sơ đồ Cấu trúc

```
Personal_AI_Infrastructure/
│
├── 📁 .github/                    # GitHub configurations & automation
│   └── workflows/                 # GitHub Actions workflows
│       ├── claude.yml            # AI integration workflow
│       └── claude-code-review.yml # Code review automation
│
├── 📁 Bundles/                    # Curated collections of packs
│   ├── README.md                 # Bundle system documentation
│   ├── bundles-icon.png         # Bundle system icon
│   └── Kai/                      # Official PAI (Kai) bundle v1.2.0
│       ├── README.md            # Kai bundle documentation
│       ├── install.ts           # Interactive installation wizard
│       └── kai.png              # Kai bundle icon
│
├── 📁 Packs/                      # Individual capability packages
│   ├── README.md                 # Pack system overview
│   ├── icons/                    # Pack icons (256x256 PNG)
│   │   ├── README.md            # Icon documentation
│   │   ├── *.png                # Individual pack icons
│   │   └── pai-system-*.png     # Architecture diagrams
│   │
│   └── 📄 Pack Files (8 total):
│       ├── kai-hook-system.md           # Event-driven automation (49 KB)
│       ├── kai-history-system.md        # Context tracking (57 KB)
│       ├── kai-core-install.md          # Skills + Identity (50 KB)
│       ├── kai-voice-system.md          # Voice notifications (91 KB)
│       ├── kai-observability-server.md  # Monitoring (53 KB)
│       ├── kai-art-skill.md             # Visual generation (62 KB)
│       ├── kai-agents-skill.md          # Agent composition (56 KB)
│       └── kai-prompting-skill.md       # Meta-prompting (52 KB)
│
├── 📁 Tools/                      # Utilities & templates
│   ├── README.md                 # Tools documentation
│   ├── PAIPackTemplate.md       # Pack creation spec (38 KB)
│   ├── PAIBundleTemplate.md     # Bundle creation spec (16 KB)
│   ├── CheckPAIState.md         # Installation diagnostic (8 KB)
│   └── utilities-icon.png       # Tools icon
│
├── 📄 Documentation Files:
│   ├── README.md                 # Main project documentation (1,052 lines)
│   ├── PACKS.md                 # Pack system specification (281 lines)
│   ├── SECURITY.md              # Security policies (267 lines)
│   ├── LICENSE                  # MIT License
│   ├── .env.example             # Environment variables template
│   └── FOLDER_STRUCTURE.md      # This file
│
└── 🎨 Visual Assets:
    ├── pai-logo.png
    ├── pai-foundational-algorithm.png
    ├── pai-inner-loop-7-phases.png
    ├── pai-outer-loop-current-to-desired.png
    └── pai-system-principles.png
```

## 📚 Hướng dẫn Nghiên cứu từng Folder

### 1. `.github/` - GitHub Automation
[📖 Xem README chi tiết](.github/README.md)

**Chức năng:**
- Cấu hình GitHub Actions workflows
- Tự động hóa với Claude AI integration
- Code review automation

**Điểm chú ý:**
- ⚠️ Permissions và security considerations
- 🔧 Trigger events và conditions
- 📊 Monitoring workflow runs
- 💰 API usage và costs

**Nên nghiên cứu nếu:** Bạn muốn hiểu cách PAI tích hợp với GitHub workflows

---

### 2. `Bundles/` - Curated Pack Collections
[📖 Xem README chi tiết](Bundles/README.md)

**Chức năng:**
- Tổ chức các packs thành collections có mục đích
- Cung cấp installation wizards
- Document pack relationships

**Các bundle có sẵn:**
- **Kai/** - Official PAI bundle (v1.2.0) - Complete personal AI infrastructure

**Điểm chú ý:**
- 🎯 Bundle types: Creator, Functionality, Domain, Starter
- 📦 Installation order và dependencies
- 🔄 Pack synergies và emergent capabilities
- ✅ Bundle-level verification

**Nên nghiên cứu nếu:** Bạn muốn hiểu cách các packs work together hoặc tạo bundle riêng

---

### 3. `Bundles/Kai/` - Official PAI Bundle
[📖 Xem README chi tiết](Bundles/Kai/README.md)

**Chức năng:**
- Complete AI infrastructure từ production Kai system
- Interactive installation wizard (install.ts)
- 4 core packs working together

**Components:**
1. **install.ts** (18 KB) - TypeScript installation wizard
   - Detects existing AI systems
   - Creates safety backups
   - Interactive configuration
   - Auto-installs to ~/.claude

2. **README.md** - Full documentation và installation guide

**Điểm chú ý:**
- 🔄 CRITICAL: Installation order matters
- 💾 Automatic backup to ~/.claude-BACKUP
- 🔐 Environment variable configuration
- 🎯 14 Founding Principles embedded
- ⚙️ Prerequisites: Bun runtime required

**Pack installation order:**
```
1. kai-hook-system      → Foundation
2. kai-history-system   → Memory & capture
3. kai-core-install     → Skills + Identity
4. kai-voice-system     → Voice notifications (optional)
```

**Nên nghiên cứu nếu:** Bạn muốn hiểu production AI infrastructure hoặc install Kai system

---

### 4. `Packs/` - Individual Capabilities
[📖 Xem README chi tiết](Packs/README.md)

**Chức năng:**
- Self-contained capabilities trong markdown files
- AI-installable packages
- Platform-agnostic design

**8 Production Packs:**

| Pack | Size | Category | Dependencies |
|------|------|----------|--------------|
| kai-hook-system | 49 KB | Foundation | None |
| kai-history-system | 57 KB | Infrastructure | Hooks |
| kai-core-install | 50 KB | Core | Hooks, History |
| kai-voice-system | 91 KB | Notifications | Hooks, Core |
| kai-observability-server | 53 KB | Observability | Hooks |
| kai-art-skill | 62 KB | Creativity | Core |
| kai-agents-skill | 56 KB | Delegation | Core, Voice (optional) |
| kai-prompting-skill | 52 KB | Methodology | Core |

**Điểm chú ý:**
- 📦 Each pack = complete subsystem in ONE markdown file
- 🔗 Dependencies explicitly declared
- 🤖 AI can install autonomously
- ✅ Battle-tested from production system
- 🔐 All API keys in single .env file

**Pack structure:**
```markdown
---
YAML frontmatter (metadata)
---
# Problem statement
# Solution architecture
# Complete code
# Installation instructions
# Verification steps
# Examples
# Customization
```

**Nên nghiên cứu nếu:**
- Bạn muốn hiểu PAI capabilities
- Install individual packs
- Create your own packs

---

### 5. `Packs/icons/` - Pack Visual Assets
[📖 Xem README chi tiết](Packs/icons/README.md)

**Chức năng:**
- Store all pack icons (256x256 PNG)
- Architecture diagrams
- System icons

**Specifications:**
```yaml
Format: PNG with transparency
Dimensions: 256x256 pixels
Naming: {pack-name}.png or {pack-name}-v{version}.png
Usage: Referenced in pack markdown files
```

**Điểm chú ý:**
- 🎨 File sizes vary: 30 KB - 406 KB
- 📦 Architecture diagrams are large: 2.1-2.2 MB
- ⚡ Consider optimization with pngquant/optipng
- 🔄 Some icons versioned (-v2, -v3)
- ✅ All packs have icons

**Nên nghiên cứu nếu:**
- Bạn muốn tạo icons cho packs mới
- Optimize existing icons
- Understand visual branding

---

### 6. `Tools/` - Development Utilities
[📖 Xem README chi tiết](Tools/README.md)

**Chức năng:**
- Templates cho creating packs & bundles
- Diagnostic tools
- Development utilities

**Files:**

1. **PAIPackTemplate.md** (38 KB)
   - Complete pack creation specification
   - YAML frontmatter schema
   - Required sections
   - Quality standards

2. **PAIBundleTemplate.md** (16 KB)
   - Bundle creation guide
   - Installation wizard format
   - Architecture documentation

3. **CheckPAIState.md** (8 KB)
   - PAI installation diagnostic
   - Health check workflow
   - Recommendations engine

**Điểm chú ý:**
- 📝 Templates are AI-readable specifications
- ✅ Comprehensive quality checklists
- 🔍 Diagnostic workflow for troubleshooting
- 🎯 Designed for both AI agents and humans

**Nên nghiên cứu nếu:**
- Bạn muốn create new packs/bundles
- Troubleshoot PAI installation
- Understand pack/bundle standards

---

## 🎯 Lộ trình Nghiên cứu Đề xuất

### Level 1: Hiểu Overview (1-2 giờ)
```
1. Đọc /README.md                    → Project philosophy
2. Đọc /PACKS.md                     → Pack system
3. Đọc /Bundles/README.md            → Bundle concept
4. Đọc /Packs/README.md              → Available packs
```

### Level 2: Deep Dive vào Architecture (2-4 giờ)
```
1. Đọc /Bundles/Kai/README.md        → Production system
2. Đọc /Packs/kai-hook-system.md     → Foundation
3. Đọc /Packs/kai-core-install.md    → Core architecture
4. Xem architecture diagrams         → Visual understanding
```

### Level 3: Hands-on Installation (1-2 giờ)
```
1. Run Bundles/Kai/install.ts        → Interactive setup
2. Install packs theo order          → Practical experience
3. Verify installation               → Confirm working
4. Explore ~/.claude directory       → See installed files
```

### Level 4: Advanced Customization (2-4 giờ)
```
1. Đọc /Tools/PAIPackTemplate.md     → Pack creation
2. Study individual pack files       → Implementation details
3. Read /SECURITY.md                 → Security best practices
4. Explore hooks implementation      → Event-driven patterns
```

### Level 5: Contributing & Building (4+ giờ)
```
1. Đọc /Tools/PAIBundleTemplate.md   → Bundle creation
2. Create custom packs               → Build capabilities
3. Study GitHub workflows            → Automation
4. Contribute to project             → Share back
```

## 🔍 Các File Quan trọng Nhất

### Để Bắt đầu:
1. **/README.md** - Must read đầu tiên
2. **/PACKS.md** - Hiểu pack system
3. **/Bundles/Kai/README.md** - Production example

### Để Install:
1. **/Bundles/Kai/install.ts** - Interactive installer
2. **/.env.example** - Configuration template
3. **/Packs/kai-*.md** - Individual packs

### Để Develop:
1. **/Tools/PAIPackTemplate.md** - Pack spec
2. **/Tools/PAIBundleTemplate.md** - Bundle spec
3. **/SECURITY.md** - Security guidelines

### Để Troubleshoot:
1. **/Tools/CheckPAIState.md** - Diagnostic tool
2. **/.github/workflows/** - Automation configs
3. **/Packs/README.md** - Pack dependencies

## ⚠️ Điểm Chú ý Chung

### 1. Dependencies
```
Hook System → History System → Core Install → Other Packs
   (none)         (hooks)     (hooks+history)  (core)
```

### 2. Configuration
- **Single .env file** cho all API keys
- **PAI_DIR** environment variable (defaults to ~/.claude)
- **settings.json** được generated by packs

### 3. Security
- No hardcoded credentials
- Input validation at boundaries
- Prompt injection protection
- SSRF protection for web requests

### 4. Platform Compatibility
- **Primary:** Claude Code
- **Supported:** OpenCode, Cursor, Windsurf, Gemini Code
- **Agnostic design** với adaptation points

### 5. Versioning
- Packs use semantic versioning (1.0.0)
- Bundles track pack versions
- Icons may be versioned (-v2, -v3)
- Always check CHANGELOG for updates

## 📊 Statistics

```
Total Lines of Code (in packs):  ~15,157 lines
Total Pack Files:                8 packs
Total Bundles:                   1 bundle (Kai)
Documentation Files:             3 major (README, PACKS, SECURITY)
Tools & Templates:               3 files
GitHub Workflows:                2 workflows
Icons:                          12 PNG files
Total Repository Size:           ~6-7 MB
```

## 💡 Tips cho Nghiên cứu

1. **Start with README.md** - Nắm philosophy trước technical details
2. **Follow installation order** - Hiểu dependencies naturally
3. **Read pack markdown files completely** - Everything you need is in ONE file
4. **Use CheckPAIState.md** - Diagnostic tool when stuck
5. **Study Kai bundle** - Real production example
6. **Experiment safely** - Installers create backups
7. **Read security docs** - Understand protection mechanisms
8. **Check GitHub workflows** - See automation in action

## 🔗 Navigation Quick Links

- [Project README](README.md) - Main documentation
- [Pack System](PACKS.md) - Pack specification
- [Security](SECURITY.md) - Security policies
- [Bundles](Bundles/) - Bundle collections
- [Packs](Packs/) - Individual capabilities
- [Tools](Tools/) - Development utilities
- [GitHub Workflows](.github/workflows/) - Automation

## 📞 Khi Cần Giúp đỡ

1. **Đọc README** của folder đó trước
2. **Run CheckPAIState.md** để diagnose issues
3. **Check SECURITY.md** nếu concerns về security
4. **Study templates** trong Tools/ để understand standards
5. **Review GitHub issues** cho known problems
6. **Read pack source code** - Everything is transparent

---

**Created:** 2025-12-31
**Purpose:** Hướng dẫn nghiên cứu PAI codebase
**Maintained by:** Documentation generated for research purposes

*Personal AI Infrastructure - Open source framework for building personalized AI systems*
