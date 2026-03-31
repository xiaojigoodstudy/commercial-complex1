#!/bin/bash
# SessionStart 钩子：将 PROJECT_STATE.md 注入 Codex 上下文
if [ -f "PROJECT_STATE.md" ]; then
  content=$(cat PROJECT_STATE.md)
  echo "{\"systemMessage\": \"当前项目状态：\n$content\"}"
else
  echo "{\"systemMessage\": \"未找到 PROJECT_STATE.md，请先创建。\"}"
fi
