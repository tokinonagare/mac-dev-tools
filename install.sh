#!/bin/bash
set -euo pipefail

echo "🔧 安装前端开发效率工具..."
echo ""

# 检查 Homebrew
if ! command -v brew &>/dev/null; then
  echo "❌ 请先安装 Homebrew: https://brew.sh"
  exit 1
fi

TOOLS=(sd bat fzf ripgrep fd jq gh glab lazygit)

for tool in "${TOOLS[@]}"; do
  if command -v "$tool" &>/dev/null; then
    echo "  ✅ $tool 已安装"
  else
    echo "  ⏳ 正在安装 $tool ..."
    brew install "$tool"
    echo "  ✅ $tool 安装完成"
  fi
done

echo ""
echo "🎉 全部就绪！可用工具："
for tool in "${TOOLS[@]}"; do
  version=$($tool --version 2>/dev/null || $tool -V 2>/dev/null || echo "✓")
  echo "  • $tool  ($version)"
done

echo ""
echo "📖 查看用法: cat README.md"
echo ""
echo "⚠️  注意："
echo "   • glab 需要额外配置 GitLab token 和 CA 证书"
echo "   • 详见 README.md 的「自签名 SSL 证书配置」章节"
