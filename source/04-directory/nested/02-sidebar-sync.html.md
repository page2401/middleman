---
title: "嵌套子页 B：多级子目录与侧边栏同步机制"
description: "实测 Middleman data/nav.yml 集中式导航树与 sitemap.resources 动态页面发现机制。"
---

# 嵌套子页 B：多级子目录与侧边栏同步机制

Middleman 同时提供两套互补的目录组织方式：一方面可通过 `sitemap.resources` 在 ERB 中动态遍历 `source/` 文件树（本站 `source/search_index.json.erb` 即利用 `sitemap.resources` 自动收集全站 8 篇页面生成离线全文检索索引）；另一方面文档侧边栏统一维护在根级 `data/nav.yml` 中，通过 `data.nav` 为英文目录 `nested` 赋予中文分组标题并精确控制阅读顺序。

- [返回上一篇：《嵌套子页 A：排序前缀与 URL 纯净度权衡》](../01-order-and-url/)
- [返回上级：《04. 目录结构与路由取舍》](../../)
