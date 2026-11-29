---
title: "嵌套子页 A：排序前缀与 URL 纯净度权衡"
description: "实测 Middleman activate :directory_indexes 对 04-directory/nested/01-order-and-url.html.md 的干净路由转换与三层相对资源路径。"
---

# 嵌套子页 A：排序前缀与 URL 纯净度权衡

在 Middleman 中开启 `activate :directory_indexes` 后，`source/04-directory/nested/01-order-and-url.html.md` 会自右向左剥离 `.md` 并由 Directory Indexes 扩展重写为 `build/04-directory/nested/01-order-and-url/index.html`（对应访问路由 `/middleman/04-directory/nested/01-order-and-url/`）。同时观察本页 HTML 源码可见：`activate :relative_assets` 自动将样式与脚本路径计算为三层回溯 `../../../stylesheets/site.css`！

- [返回上级：《04. 目录结构与路由取舍》](../../)
- [下一篇：《嵌套子页 B：多级子目录与侧边栏同步机制》](../02-sidebar-sync/)
