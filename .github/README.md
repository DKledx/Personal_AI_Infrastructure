# Thư mục .github

## 📋 Chức năng

Thư mục `.github` chứa các cấu hình và tự động hóa cho GitHub repository. Đây là thư mục đặc biệt của GitHub được sử dụng để quản lý CI/CD workflows, automation, và các tính năng đặc biệt của GitHub.

## 📂 Cấu trúc

```
.github/
└── workflows/          # GitHub Actions workflows
    ├── claude.yml                  # Tự động hóa với @claude mentions
    └── claude-code-review.yml      # Code review automation
```

## 🔑 Các thành phần chính

### workflows/

Chứa các GitHub Actions workflows để tự động hóa các tác vụ:

- **claude.yml** (1,964 bytes) - Workflow chính
  - Triggers: issue comments, PR review comments, issues, PR reviews
  - Kích hoạt khi `@claude` được mention
  - Sử dụng `anthropics/claude-code-action@v1`
  - Permissions: contents:read, pull-requests:read, issues:read, id-token:write, actions:read

- **claude-code-review.yml** - Code review automation
  - Tự động hóa quy trình code review
  - Tích hợp với Claude Code

## ⚠️ Điểm cần chú ý

### 1. GitHub Actions Automation
- Workflows này cho phép tích hợp Claude AI vào GitHub workflow
- Tự động phản hồi khi được mention trong issues/PRs
- Yêu cầu quyền truy cập phù hợp (read permissions cho contents, PRs, issues)

### 2. Security
- Workflows có quyền truy cập vào repository code
- Cần kiểm tra permissions cẩn thận
- `id-token:write` cho phép authentication với external services

### 3. Integration với Claude Code
- Sử dụng official Claude Code action từ Anthropic
- Version: `@v1` - cần theo dõi updates
- Cho phép AI tương tác trực tiếp với GitHub issues và PRs

### 4. Trigger Events
Workflows được kích hoạt bởi:
- `issue_comment` - Comments trên issues
- `pull_request_review_comment` - Comments trong PR reviews
- `issues` - Issue events
- `pull_request_review` - PR review events

## 🎯 Mục đích sử dụng

1. **Automated AI Assistance**: Tự động hỗ trợ AI khi được mention trong discussions
2. **Code Review**: Tự động hóa quy trình review code với AI
3. **Issue Management**: Hỗ trợ quản lý issues thông qua AI
4. **PR Management**: Tự động hóa quy trình pull request

## 📖 Liên quan

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Claude Code Action](https://github.com/anthropics/claude-code-action)
- [Anthropic Claude Documentation](https://docs.anthropic.com)

## 🔍 Để nghiên cứu

1. **Đọc workflow files** trong `/workflows/` để hiểu trigger conditions
2. **Kiểm tra permissions** - hiểu quyền truy cập của mỗi workflow
3. **Xem action logs** trên GitHub để hiểu cách workflows hoạt động trong thực tế
4. **Tìm hiểu Claude Code Action** - cách nó tích hợp với GitHub API

---

*Phần của [Personal AI Infrastructure](https://github.com/danielmiessler/PAI) project*
