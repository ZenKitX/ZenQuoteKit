# ZenQuoteKit 发布检查清单

发布新版本前的完整检查清单。

## 版本号规则

遵循 [Semantic Versioning](https://semver.org/)：

- **MAJOR** (x.0.0): 不兼容的 API 变更
- **MINOR** (0.x.0): 向后兼容的功能新增
- **PATCH** (0.0.x): 向后兼容的问题修正

## 发布前检查

### 1. 代码质量

- [ ] 所有代码通过 `flutter analyze`
- [ ] 所有代码通过 `dart format --output=none --set-exit-if-changed .`
- [ ] 所有测试通过 `flutter test`
- [ ] 测试覆盖率 >= 80%
- [ ] 没有 TODO 或 FIXME 注释

### 2. 文档

- [ ] README.md 更新
- [ ] CHANGELOG.md 更新
- [ ] API.md 更新（如有 API 变更）
- [ ] 示例代码更新
- [ ] 所有公共 API 有文档注释

### 3. 版本信息

- [ ] pubspec.yaml 版本号更新
- [ ] CHANGELOG.md 添加新版本条目
- [ ] 版本号符合语义化版本规范

### 4. 功能测试

- [ ] 所有新功能手动测试
- [ ] 所有语言测试（中文、英文、日文）
- [ ] 所有上下文测试
- [ ] 触发条件测试
- [ ] UI 组件测试
- [ ] 动画效果测试

### 5. 兼容性

- [ ] Dart SDK 版本兼容性
- [ ] Flutter SDK 版本兼容性
- [ ] 向后兼容性检查
- [ ] 破坏性变更文档化

### 6. 性能

- [ ] 运行性能基准测试
- [ ] 内存使用检查
- [ ] 动画流畅度检查

## 发布流程

### 1. 准备发布

```bash
# 确保在主分支
git checkout main
git pull origin main

# 创建发布分支
git checkout -b release/v0.2.0
```

### 2. 更新版本

编辑 `pubspec.yaml`:

```yaml
version: 0.2.0
```

### 3. 更新 CHANGELOG

编辑 `CHANGELOG.md`:

```markdown
## 0.2.0 - 2026-03-07

### Added
- 新增韩语引用支持
- 添加自定义动画选项

### Changed
- 优化引用查询性能
- 改进动画流畅度

### Fixed
- 修复快速切换时的动画问题
- 修复触发条件匹配逻辑

### Deprecated
- `oldMethod()` 已弃用，请使用 `newMethod()`

### Removed
- 移除已弃用的 `deprecatedMethod()`
```

### 4. 运行检查

```bash
# 代码分析
flutter analyze

# 代码格式化
dart format .

# 运行测试
flutter test

# 生成覆盖率报告
flutter test --coverage

# 运行基准测试
dart run benchmark/zen_quote_benchmark.dart
```

### 5. 提交更改

```bash
git add .
git commit -m "chore: release v0.2.0"
```

### 6. 创建标签

```bash
git tag v0.2.0
git tag -a v0.2.0 -m "Release version 0.2.0"
```

### 7. 推送到远程

```bash
git push origin release/v0.2.0
git push origin v0.2.0
```

### 8. 创建 Pull Request

- 从 `release/v0.2.0` 到 `main`
- 标题: "Release v0.2.0"
- 描述: 复制 CHANGELOG 内容
- 请求代码审查

### 9. 合并到主分支

```bash
git checkout main
git merge release/v0.2.0
git push origin main
```

### 10. 发布到 pub.dev

```bash
# 预检查
flutter pub publish --dry-run

# 正式发布
flutter pub publish
```

### 11. 创建 GitHub Release

1. 访问 GitHub Releases 页面
2. 点击 "Draft a new release"
3. 选择标签 `v0.2.0`
4. 标题: "v0.2.0"
5. 描述: 复制 CHANGELOG 内容
6. 点击 "Publish release"

### 12. 清理

```bash
# 删除发布分支
git branch -d release/v0.2.0
git push origin --delete release/v0.2.0
```

## 发布后

### 1. 验证

- [ ] pub.dev 页面显示正常
- [ ] 文档链接正常
- [ ] 示例代码可运行
- [ ] 安装测试成功

### 2. 通知

- [ ] 更新项目主页
- [ ] 发布公告（如适用）
- [ ] 通知贡献者
- [ ] 更新相关文档

### 3. 监控

- [ ] 监控 pub.dev 下载量
- [ ] 关注 Issues 和反馈
- [ ] 收集用户意见

## 紧急修复流程

如果发现严重问题需要紧急修复：

### 1. 创建修复分支

```bash
git checkout -b hotfix/v0.2.1 v0.2.0
```

### 2. 修复问题

- 修复代码
- 添加测试
- 更新文档

### 3. 更新版本

```yaml
version: 0.2.1
```

### 4. 更新 CHANGELOG

```markdown
## 0.2.1 - 2026-03-08

### Fixed
- 修复严重的内存泄漏问题
```

### 5. 发布

```bash
git commit -m "fix: critical memory leak"
git tag v0.2.1
git push origin hotfix/v0.2.1
git push origin v0.2.1

# 合并到 main
git checkout main
git merge hotfix/v0.2.1
git push origin main

# 发布
flutter pub publish
```

## 版本历史

| 版本 | 日期 | 类型 | 说明 |
|------|------|------|------|
| 0.1.0 | 2026-03-06 | Initial | 初始发布 |

## 常见问题

### Q: 如何决定版本号？

A: 遵循语义化版本规范：
- 破坏性变更 → MAJOR
- 新功能 → MINOR
- Bug 修复 → PATCH

### Q: 发布失败怎么办？

A: 
1. 检查错误信息
2. 修复问题
3. 重新运行 `flutter pub publish`

### Q: 如何撤回发布？

A: pub.dev 不支持撤回，只能发布新版本修复问题。

### Q: 测试覆盖率不够怎么办？

A: 
1. 添加缺失的测试
2. 确保所有公共 API 有测试
3. 目标覆盖率 >= 80%

---

**文档版本**: 1.0  
**创建日期**: 2026-03-07  
**作者**: ZenKitX Team
