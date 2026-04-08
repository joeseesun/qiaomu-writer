#!/bin/bash
# extract-style-rules.sh
# 用法：./extract-style-rules.sh <AI初稿文件> <人工修改后文件>
# 功能：diff 两版，提取「乔帮主改了什么」，追加到 writing-style.md

set -e

DRAFT="$1"
REVISED="$2"
STYLE_FILE="$(dirname "$0")/../references/writing-style.md"

if [[ -z "$DRAFT" || -z "$REVISED" ]]; then
    echo "用法: $0 <AI初稿.md> <人工修改后.md>"
    exit 1
fi

if [[ ! -f "$DRAFT" ]]; then
    echo "错误：找不到初稿文件 $DRAFT"
    exit 1
fi

if [[ ! -f "$REVISED" ]]; then
    echo "错误：找不到修改后文件 $REVISED"
    exit 1
fi

echo "======================================"
echo "乔木写作风格 Self-Improving 提取器"
echo "======================================"
echo ""
echo "📄 初稿：$DRAFT"
echo "✏️  修改后：$REVISED"
echo ""
echo "--- Diff 内容 ---"
diff --unified=2 "$DRAFT" "$REVISED" || true
echo ""
echo "--- 请将以下 prompt 发给 Claude，让它提取规则 ---"
echo ""

DIFF_CONTENT=$(diff --unified=2 "$DRAFT" "$REVISED" || true)
DATE=$(date '+%Y-%m-%d')

cat <<PROMPT
你是乔木写作风格规则提取器。

我给你 AI 写的初稿和我修改后的版本之间的 diff，请分析：
1. 我删掉了什么句式/用词
2. 我加入了什么新的表达
3. 我调整了哪些结构
4. 我改变了哪些语气

然后提取出 **可复用的写作规则**，格式如下：

\`\`\`
## 自动积累的规则（${DATE}）

### 规则 N：[规则标题]
- **现象**：AI 写了什么（坏的）
- **修改**：乔帮主改成了什么（好的）
- **原则**：从这次修改提炼的通用规则
\`\`\`

只提取真正有价值的规则，不要凑数。如果某个改动是偶然的，不需要变成规则。

Diff 内容：

\`\`\`diff
${DIFF_CONTENT}
\`\`\`

提取完规则后，我会手动决定哪些规则值得追加到 writing-style.md。
PROMPT
