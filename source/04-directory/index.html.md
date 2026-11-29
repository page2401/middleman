---
title: "04. 目录结构与路由取舍"
description: "实测 Middleman 4.6 的 source/ 源目录物理隔离、data/nav.yml 数据树、directory_indexes 干净路由与 relative_assets 免 baseurl 架构。"
---

# 04. 目录结构与路由取舍（`source/` + `data/nav.yml` + `relative_assets`）

如果说 Jekyll 的“根目录直接扫描 + 下划线 `_` 隐藏目录”是 2008 年博客时代的极简约定，那么 2009 年问世的 **Middleman (`middleman@4.6.3`)** 则率先将 Rails / Sinatra 的**显式应用分层结构**引入静态站点领域：

1. **`source/` 物理隔离仓库工程文件（告别 `exclude` 黑名单）**：
   - 在 Jekyll 中，`README.md`、`Gemfile`、`vendor/` 与文档混居根目录，一旦漏配 `_config.yml` `exclude` 就会将工程文件泄露到线上；
   - Middleman 严格只编译 `source/` 目录下的资源并输出至 `build/`，仓库根级的 `config.rb`、`Gemfile`、`README.md` 与 `data/nav.yml` 天然与发布产物物理隔离（仅在发布到 GitHub Pages `page` 分支时补放 `.nojekyll` 文件即可）。
2. **`activate :directory_indexes` 与多重后缀剥离**：
   - 无论源文件是双后缀 `source/04-directory/index.html.md` 还是三后缀 `source/01-annotations.html.md.erb`，开启 `activate :directory_indexes` 后统一剥离模板后缀并规范化为 `build/<slug>/index.html` 干净目录路由。
3. **招牌能力：`activate :relative_assets` + `set :relative_links, true` 免 `baseurl` 部署**：
   - 绝大多数 SSG（包括 Jekyll `baseurl: "/jekyll"`、VitePress `base`、Astro `base`）必须在构建期写死子路径前缀，导致同一份构建产物无法同时在本地根路径 `/` 与线上子路径 `/middleman/` 预览；
   - Middleman 内置 Padrino 相对路径重写器，`link_to`、`stylesheet_link_tag` 与 `javascript_include_tag` 会根据当前页面的目录嵌套深度（如 0 层 `./`、1 层 `../`、3 层 `../../../`）自动生成纯相对引用，真正做到**一次构建、任意子路径挂载即用**！
4. **`data/nav.yml` 结构化侧边栏**：通过根级 `data/nav.yml` 暴露 `data.nav` Hashie 对象供 `layout.erb` 渲染，使 `source/04-directory/nested/` 子目录保持零元数据污染。

## 嵌套子文档入口（验证 3 层深度 `../../../` 相对资源解析）

- [进入子文档 A：排序前缀与 URL 纯净度权衡](./nested/01-order-and-url/)
- [进入子文档 B：多级子目录与侧边栏同步机制](./nested/02-sidebar-sync/)
