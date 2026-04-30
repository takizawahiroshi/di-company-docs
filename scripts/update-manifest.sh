#!/bin/bash
# =============================================================================
# update-manifest.sh
# 処理済みのPDFをマニフェストに記録する
# Claude Code の Stop フックから呼ばれるか、手動で実行する
# 使い方:
#   bash scripts/update-manifest.sh "ファイル名.pdf"   # 1件追加
#   bash scripts/update-manifest.sh --all              # 現在のPDF全件をマニフェストに記録
# =============================================================================

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
MANIFEST="$PROJECT_DIR/scripts/.pdf-manifest"
PDF_DIR="${PDF_SOURCE_DIR:-$PROJECT_DIR}"

touch "$MANIFEST"

if [ "$1" = "--all" ]; then
  # 現在のPDF全件をマニフェストに記録
  find "$PDF_DIR" -maxdepth 1 -name "*.pdf" | while read -r pdf; do
    filename=$(basename "$pdf")
    if ! grep -qF "$filename" "$MANIFEST"; then
      echo "$filename" >> "$MANIFEST"
      echo "✅ 記録: $filename"
    fi
  done
  echo "マニフェスト更新完了: $MANIFEST"

elif [ -n "$1" ]; then
  # 指定ファイルをマニフェストに追加
  FILENAME=$(basename "$1")
  if ! grep -qF "$FILENAME" "$MANIFEST"; then
    echo "$FILENAME" >> "$MANIFEST"
    echo "✅ 記録: $FILENAME"
  else
    echo "（既に記録済み）: $FILENAME"
  fi

else
  echo "使い方:"
  echo "  bash scripts/update-manifest.sh 'ファイル名.pdf'   # 1件追加"
  echo "  bash scripts/update-manifest.sh --all              # 全件記録"
  echo ""
  echo "現在のマニフェスト ($MANIFEST):"
  cat "$MANIFEST"
fi
