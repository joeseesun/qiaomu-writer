# Qiaomu Writer

> Self-improving content creation skill with web research, distinctive writing style, and automated image generation
> 自我进化的内容创作技能，支持联网搜索、乔木风格写作和自动配图

**[English](#english) | [中文](#中文)**

---

<a name="english"></a>
## English

### What This Solves

You want to write articles that:
- Sound human, not AI-generated (no "不是...而是..." patterns)
- Include strategically placed images that reinforce key points
- Get better over time as you edit AI drafts (self-improving loop)

**One command** → Complete article with images saved to disk.

### Prerequisites

- [ ] **Claude Code CLI** installed and authenticated
- [ ] **WebSearch MCP** enabled (for research mode)
  ```bash
  # Verify WebSearch is available
  claude mcp list | grep -i search
  ```
- [ ] **Seedream MCP** enabled (for image generation)
  ```bash
  # Install if missing
  claude mcp add seedream <your-seedream-config>
  ```
- [ ] **Knowledge base directory** exists at `~/乔木新知识库/10-19 创作/11 公众号-向阳乔木推荐看/`
  ```bash
  mkdir -p ~/乔木新知识库/10-19\ 创作/11\ 公众号-向阳乔木推荐看/
  ```

### Installation

```bash
npx skills add joeseesun/qiaomu-writer
```

Verify installation:
```bash
ls ~/.claude/skills/qiaomu-writer/SKILL.md
```

### Usage Examples

**Basic article with research:**
```
联网搜索 AI Agent 的最新进展，写一篇 2000 字的文章并配图
```

**Rewrite existing content:**
```
把这段内容改写成乔木风格，不用搜索，配 3 张图
```

**Text-only mode:**
```
写一篇关于 Rust 内存安全的文章，不需要配图
```

**Self-improving mode:**
```
我改了这篇文章，帮我提取写作规则更新到 skill
```

### How It Works

```
User Request
    │
    ├─ Research (if needed) → WebSearch for latest info
    │
    ├─ Write article → Apply Qiaomu style (conversational, short paragraphs, bold key points)
    │
    ├─ Plan images → Read image guide, select 3-5 strategic positions
    │
    ├─ Generate images → Call Seedream MCP (with error handling)
    │
    ├─ Assemble article → Insert images at strategic positions
    │
    └─ Save to disk → ~/乔木新知识库/.../YYYY-MM-DD-[slug].md
```

**Self-Improving Loop:**
1. AI generates draft
2. You edit the draft
3. Run `scripts/extract-style-rules.sh original.md edited.md`
4. Script extracts rules from your edits
5. Rules appended to `references/writing-style.md`
6. Next draft automatically applies accumulated rules

### Troubleshooting

| Problem | Solution |
|---------|----------|
| "WebSearch tool not found" | Install WebSearch MCP: `claude mcp add websearch <config>` |
| "Seedream API error" | Check API key in MCP config. Skill will save text-only article if images fail. |
| "Knowledge base directory not found" | Create directory: `mkdir -p ~/乔木新知识库/10-19\ 创作/11\ 公众号-向阳乔木推荐看/` |
| Images not inserted | Check `references/image-prompting.md` for prompt format. Verify Seedream MCP is responding. |
| Style doesn't match expectations | Read `references/writing-style.md` and `references/tropes.md`. Use self-improving mode to accumulate your preferences. |

### Credits

- **Seedream MCP**: Image generation powered by Seedream API
- **WebSearch**: Research capabilities via Claude Code's WebSearch tool
- **Writing style**: Inspired by conversational tech writing (Paul Graham, Wait But Why)

### Limitations

- **Chinese-first**: Writing style optimized for Chinese content (uses "你" direct address, Chinese punctuation)
- **Image generation**: Requires Seedream MCP. Falls back to text-only if unavailable.
- **Knowledge base path**: Hardcoded to `~/乔木新知识库/...`. Edit `SKILL.md` line 37 to customize.

---

<a name="中文"></a>
## 中文

### 这能解决什么问题

你想写出这样的文章：
- 听起来像人写的，不是 AI 生成的（没有"不是...而是..."这种套路）
- 配图恰到好处，强化关键观点
- 每次你修改 AI 初稿后，下次生成的文章自动变得更好（自我进化）

**一句话** → 完整的文章（含配图）保存到磁盘。

### 前置条件

- [ ] **Claude Code CLI** 已安装并登录
- [ ] **WebSearch MCP** 已启用（用于联网搜索）
  ```bash
  # 验证 WebSearch 可用
  claude mcp list | grep -i search
  ```
- [ ] **Seedream MCP** 已启用（用于生成配图）
  ```bash
  # 如果缺少，安装它
  claude mcp add seedream <你的-seedream-配置>
  ```
- [ ] **知识库目录** 存在于 `~/乔木新知识库/10-19 创作/11 公众号-向阳乔木推荐看/`
  ```bash
  mkdir -p ~/乔木新知识库/10-19\ 创作/11\ 公众号-向阳乔木推荐看/
  ```

### 安装

```bash
npx skills add joeseesun/qiaomu-writer
```

验证安装：
```bash
ls ~/.claude/skills/qiaomu-writer/SKILL.md
```

### 使用示例

**基础用法（联网搜索 + 配图）：**
```
联网搜索 AI Agent 的最新进展，写一篇 2000 字的文章并配图
```

**改写现有内容：**
```
把这段内容改写成乔木风格，不用搜索，配 3 张图
```

**纯文字模式：**
```
写一篇关于 Rust 内存安全的文章，不需要配图
```

**自我改进模式：**
```
我改了这篇文章，帮我提取写作规则更新到 skill
```

### 工作流程

```
用户请求
    │
    ├─ 联网搜索（如果需要） → WebSearch 获取最新信息
    │
    ├─ 写文章 → 应用乔木风格（对话式、短段落、加粗重点）
    │
    ├─ 规划配图 → 读取配图指南，选择 3-5 个战略位置
    │
    ├─ 生成配图 → 调用 Seedream MCP（带错误处理）
    │
    ├─ 组装文章 → 在战略位置插入配图
    │
    └─ 保存到磁盘 → ~/乔木新知识库/.../YYYY-MM-DD-[slug].md
```

**自我进化循环：**
1. AI 生成初稿
2. 你修改初稿
3. 运行 `scripts/extract-style-rules.sh 原稿.md 修改版.md`
4. 脚本从你的修改中提取规则
5. 规则追加到 `references/writing-style.md`
6. 下次生成的文章自动应用积累的规则

### 常见问题

| 问题 | 解决方法 |
|------|----------|
| "WebSearch tool not found" | 安装 WebSearch MCP：`claude mcp add websearch <配置>` |
| "Seedream API error" | 检查 MCP 配置中的 API key。如果配图失败，skill 会保存纯文字版本。 |
| "Knowledge base directory not found" | 创建目录：`mkdir -p ~/乔木新知识库/10-19\ 创作/11\ 公众号-向阳乔木推荐看/` |
| 配图没有插入 | 检查 `references/image-prompting.md` 的提示词格式。验证 Seedream MCP 是否响应。 |
| 风格不符合预期 | 阅读 `references/writing-style.md` 和 `references/tropes.md`。使用自我改进模式积累你的偏好。 |

### 致谢

- **Seedream MCP**：配图生成由 Seedream API 提供支持
- **WebSearch**：联网搜索能力由 Claude Code 的 WebSearch 工具提供
- **写作风格**：灵感来自对话式技术写作（Paul Graham、Wait But Why）

### 限制

- **中文优先**：写作风格针对中文内容优化（使用"你"直接称呼、中文标点）
- **配图生成**：需要 Seedream MCP。如果不可用，会回退到纯文字模式。
- **知识库路径**：硬编码为 `~/乔木新知识库/...`。如需自定义，编辑 `SKILL.md` 第 37 行。
