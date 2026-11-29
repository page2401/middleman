# Middleman (`4.6.3` · Ruby + ERB + Rack) Benchmark Subsite

[`page2401.github.io`](https://page.2401.xyz/) 静态网站生成器全景基准平台的 **Middleman (`middleman@4.6.3`)** 实测子站，线上挂载路径：[`https://page.2401.xyz/middleman/`](https://page.2401.xyz/middleman/)。

## 核心架构与锁定版本

- **核心框架**：`middleman@4.6.3` + `middleman-syntax@3.6.2` + `rack@3.2.9` + `padrino-helpers@0.16.2`
- **模板与 Markdown 管线**：`tilt@2.9.0` + `erubi@1.13.1`（`.html.md.erb` 双阶段编译）+ `kramdown@2.6.1` (`input: "GFM"`, `math_engine: :mathjax`) + `rouge@4.7.0`
- **免 `baseurl` 相对路径构建**：开启 `activate :directory_indexes`、`set :relative_links, true` 与 `activate :relative_assets`，同一份 `build/` 静态产物同时兼容 `/` 与 `/middleman/` 挂载
- **零外部 CDN (`strictZeroCdn: true`)**：`source/vendor/` 同源托管 `katex@0.19.1`（含 `.woff2` 字体）与 `mermaid@12.3.0`，并通过 `source/search_index.json.erb` 遍历 `sitemap.resources` 生成离线全文检索索引

## 本地开发与构建

```bash
bundle config set --local path 'vendor/bundle'
bundle install
bundle exec middleman build
touch build/.nojekyll
```
