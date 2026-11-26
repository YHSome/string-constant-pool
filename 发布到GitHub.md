# 发布与更新到 GitHub

## 当前状态

- 仓库：https://github.com/YHSome/string-constant-pool （Public）
- 分支：`main`，标签：`v1.0.0`
- 本机已用 GitHub CLI 登录 `YHSome`（HTTPS）
- GitHub Actions 模板在 [docs/github-actions-self-test.yml](docs/github-actions-self-test.yml)，**暂未启用**：
  当前 gh 登录令牌只有 `gist / read:org / repo`，没有 `workflow` 权限，GitHub 会拒绝推送 `.github/workflows/` 下的文件。
  启用方法见下面「启用 CI」。

## 日常更新

```bat
git add -A
git commit -m "fix: 说明这次改了什么"
git push
```

## 发新版本

```bat
git tag -a v1.0.1 -m "字符常量池 v1.0.1"
git push origin v1.0.1
```

## 启用 CI

### 方法 A：GitHub 网页（推荐，不需要 workflow 权限）

1. 打开 https://github.com/YHSome/string-constant-pool/new/main
2. 文件名填 `.github/workflows/self-test.yml`
3. 把 `docs/github-actions-self-test.yml` 的内容整段粘贴进去
4. Commit changes

之后每次 push 会自动跑：10 个文件的语法检查 + M001/M002 两个自检。

### 方法 B：命令行（需要补 workflow 权限）

```bat
gh auth refresh -h github.com -s workflow

mkdir .github\workflows
copy docs\github-actions-self-test.yml .github\workflows\self-test.yml
git add .github\workflows\self-test.yml
git commit -m "ci: 启用自检"
git push
```

## 如果要在另一个账号/另一个仓库首次发布

1. 在 GitHub 建一个空仓库（**不要**勾选 README/.gitignore/license，避免和本地冲突）。
2. 关联远程并推送：

```bat
git remote add origin https://github.com/<你的用户名>/<仓库名>.git
git push -u origin main
git push origin v1.0.0
```

3. 推送时用 Git Credential Manager 登录，或者用 Personal Access Token 当密码。
   **不要把 token 写进 remote URL 或提交到仓库里。**

## 仓库设置建议

- 描述：`快速查看 / 编辑项目里的所有字符串常量：批量暂存、双列表对照、悬浮看目录（桥语言 + tkinter）`
- Topics：`i18n`、`localization`、`string-editor`、`tkinter`、`bridge-lang`、`python`
- 默认分支：`main`

## 已经处理好的事

- `.gitignore` 忽略：`__pycache__/`、`*.pyc`、`tmp/`、`.bridgec/`、`*.zip`、系统垃圾文件；
- 运行时原始压缩包 `桥-0.5.0-完整.zip` 不入库，仓库里放的是解压后的 `桥/`（MIT，见 `桥/LICENSE`）；
- `.gitattributes` 固定换行：`.bat` 用 CRLF，`.bridge` / `.py` / `.sh` 用 LF，图片/压缩包按二进制；
- 两个版本的截图、示例数据和两份自检都已入库；
- 第三方组件说明见 `THIRD_PARTY_NOTICES.md`。
