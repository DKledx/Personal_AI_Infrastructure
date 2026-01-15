# GitHub Workflows

## 📋 Chức năng

Thư mục `workflows/` chứa các GitHub Actions workflow definitions. Đây là nơi định nghĩa các automation pipelines cho repository, bao gồm CI/CD, testing, và tích hợp AI.

## 📂 Danh sách Workflows

### 1. claude.yml (1,964 bytes)

**Workflow tự động hóa tích hợp Claude AI vào GitHub**

#### Trigger Events
```yaml
on:
  issue_comment:        # Comments trên issues
  pull_request_review_comment:  # Comments trong PR reviews
  issues:               # Issue events (opened, edited, etc.)
  pull_request_review:  # PR review events
```

#### Chức năng chính
- Kích hoạt khi `@claude` được mention trong issues hoặc PRs
- Sử dụng `anthropics/claude-code-action@v1`
- Cho phép Claude AI đọc và phản hồi các discussions

#### Permissions
```yaml
permissions:
  contents: read          # Đọc repository code
  pull-requests: read     # Đọc PRs
  issues: read           # Đọc issues
  id-token: write        # Authentication với external services
  actions: read          # Đọc workflow runs
```

### 2. claude-code-review.yml

**Workflow tự động hóa code review với Claude AI**

#### Chức năng chính
- Tự động review code changes trong PRs
- Phát hiện potential issues, bugs, security vulnerabilities
- Đưa ra suggestions để cải thiện code quality

## ⚠️ Điểm cần chú ý

### 1. Security Considerations

**Permissions cần kiểm tra:**
- `contents: read` - Cho phép đọc source code → cần đảm bảo không leak sensitive data
- `id-token: write` - Cho phép tạo tokens → cần audit cẩn thận
- Workflows chạy với GitHub token có quyền truy cập repository

**Best Practices:**
- Luôn sử dụng minimum permissions cần thiết
- Review workflow code trước khi merge
- Monitor workflow runs để phát hiện bất thường
- Không commit secrets vào workflow files

### 2. Claude Code Action Integration

**Version Pinning:**
- Hiện tại sử dụng `@v1` tag
- Cần theo dõi updates từ Anthropic
- Review changelog khi upgrade version

**API Usage:**
- Workflows này sử dụng Anthropic API
- Có thể có rate limits
- Cần monitor usage để tránh exceeding limits

### 3. Trigger Conditions

**Khi workflows chạy:**
- Mỗi khi có comment mention `@claude`
- Khi tạo/update issues
- Khi tạo/update PRs
- Có thể generate nhiều workflow runs → cần monitor costs

**Optimization:**
- Cân nhắc thêm filters để giảm unnecessary runs
- Review trigger conditions định kỳ

### 4. Dependencies

**External Actions:**
- `anthropics/claude-code-action@v1` - Official action từ Anthropic
- Cần kiểm tra:
  - Action source code trên GitHub
  - Security audit reports
  - Community feedback

### 5. Error Handling

**Cần quan tâm:**
- Workflow failures - xử lý như thế nào?
- API errors từ Anthropic - có retry logic không?
- Network issues - timeout configurations
- Logs và debugging khi có vấn đề

## 🎯 Use Cases

### Issue Management
```
User: @claude, can you help debug this error?
→ Workflow triggers
→ Claude analyzes issue context
→ Provides debugging suggestions
```

### Code Review
```
User opens PR
→ Review workflow triggers
→ Claude analyzes changes
→ Comments về potential issues
```

### Documentation
```
User: @claude, explain how this module works
→ Workflow triggers
→ Claude reads code
→ Provides explanation
```

## 📊 Monitoring

### Kiểm tra Workflow Health

```bash
# Xem workflow runs trên GitHub
# Settings → Actions → Workflow runs

# Metrics cần theo dõi:
# - Success rate
# - Runtime duration
# - API usage
# - Cost (if applicable)
```

## 🔧 Customization

### Thêm trigger events mới

Có thể mở rộng workflows với các events khác:
- `push` - Khi push code
- `pull_request` - Mở PR mới
- `schedule` - Chạy theo lịch
- `workflow_dispatch` - Manual trigger

### Modify permissions

Chỉ grant permissions thực sự cần thiết:
```yaml
permissions:
  contents: read      # Chỉ read, không write
  issues: write       # Nếu cần comment vào issues
```

## 🔍 Để nghiên cứu

### 1. Đọc Workflow Syntax
- Hiểu YAML syntax của GitHub Actions
- Các trigger events và conditions
- Job steps và dependencies

### 2. Test Workflows
- Fork repository và test workflows
- Tạo test issues/PRs
- Monitor workflow execution

### 3. Review Logs
- Xem logs của workflow runs
- Hiểu cách workflows xử lý events
- Debug failures nếu có

### 4. Security Audit
- Review permissions cẩn thận
- Kiểm tra secret handling
- Audit external actions được sử dụng

### 5. Cost Analysis
- Monitor API usage
- Tính toán costs (nếu có)
- Optimize để giảm unnecessary runs

## 📚 Resources

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Workflow Syntax](https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions)
- [Claude Code Action](https://github.com/anthropics/claude-code-action)
- [Security Hardening](https://docs.github.com/en/actions/security-guides/security-hardening-for-github-actions)

## 💡 Tips

1. **Always review workflow changes** trước khi merge vào main branch
2. **Test trong fork** trước khi deploy to production repository
3. **Monitor costs** nếu sử dụng paid APIs
4. **Keep actions updated** nhưng test thoroughly trước khi upgrade
5. **Document changes** khi modify workflows

---

*GitHub Workflows cho [Personal AI Infrastructure](https://github.com/danielmiessler/PAI)*
