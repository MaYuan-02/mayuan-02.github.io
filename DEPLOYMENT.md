# 博客预览与部署

线上地址为 [mayuan-02.github.io](https://mayuan-02.github.io/)，对应 `hugo.toml` 的 `baseURL`。

## 本地预览

首次克隆后，在仓库根目录初始化 Stack 主题。Hugo Extended 的版本与 [部署工作流](.github/workflows/deploy.yml) 中的 `HUGO_VERSION` 保持一致。

```sh
git submodule update --init --recursive
hugo server
```

用 `bash scripts/test-deploy.sh` 验证生产构建，生成的站点默认位于 `public/`。

## GitHub Pages

仓库的 **Settings → Pages → Source** 选用 **GitHub Actions**。推送到 `master` 会触发 **Build and Deploy**，也可以从仓库的 **Actions** 页手动运行该工作流。

工作流使用 Pages 提供的站点地址构建 Hugo，上传静态产物并部署到 GitHub Pages。发布完成后，在工作流中确认 `build` 和 `deploy` 均成功，再打开站点核对首页和文章页。
