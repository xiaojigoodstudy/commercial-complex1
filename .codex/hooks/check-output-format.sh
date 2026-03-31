#!/bin/bash
# Stop 钩子：检查 Codex 是否按 AGENTS.md 规定格式输出完成报告
input=$(cat)
last_msg=$(echo "$input" | python3 -c "
import sys, json
data = json.load(sys.stdin)
print(data.get('last-assistant-message', ''))
")

if ! echo "$last_msg" | grep -q "【完成】"; then
  echo '{"systemMessage": "请按 AGENTS.md 规定的格式输出完成报告：【完成】创建/修改的文件、验证结果、待确认。"}'
fi
