#!/bin/bash
# =============================================================================
# drive-index-update.sh
# Google Drive 共有フォルダのインデックスを更新し、新規・変更ファイルを検出する
# ファイルはダウンロードしない（メタデータのみ取得）
# 使い方: bash scripts/drive-index-update.sh
# =============================================================================

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
INDEX_FILE="$PROJECT_DIR/scripts/.drive-index"
PREV_INDEX="$PROJECT_DIR/scripts/.drive-index-prev"

RCLONE="${RCLONE_PATH:-rclone}"
FOLDER_ID="${DRIVE_FOLDER_ID:-0AL6NgDRvYrSeUk9PVA}"

# 前回インデックスを保存
[ -f "$INDEX_FILE" ] && cp "$INDEX_FILE" "$PREV_INDEX"

echo "🔄 Drive インデックスを取得中..."

# ファイルリストのみ取得（ダウンロードなし）
"$RCLONE" lsf "gdrive:" \
  --drive-root-folder-id "$FOLDER_ID" \
  --recursive \
  --files-only \
  2>/dev/null | sort > "$INDEX_FILE"

TOTAL=$(wc -l < "$INDEX_FILE" | tr -d ' ')

if [ "$TOTAL" -eq 0 ]; then
  echo "❌ ファイル取得失敗。rclone の設定を確認してください。"
  exit 1
fi

# 差分検出
if [ -f "$PREV_INDEX" ] && [ -s "$PREV_INDEX" ]; then
  ADDED=$(comm -13 "$PREV_INDEX" "$INDEX_FILE")
  REMOVED=$(comm -23 "$PREV_INDEX" "$INDEX_FILE")

  if [ -n "$ADDED" ]; then
    COUNT=$(echo "$ADDED" | wc -l | tr -d ' ')
    echo ""
    echo "📥 新規ファイル（$COUNT 件）:"
    echo "$ADDED" | while IFS= read -r f; do echo "  + $f"; done
  fi

  if [ -n "$REMOVED" ]; then
    COUNT=$(echo "$REMOVED" | wc -l | tr -d ' ')
    echo ""
    echo "🗑️  削除・移動（$COUNT 件）:"
    echo "$REMOVED" | while IFS= read -r f; do echo "  - $f"; done
  fi

  if [ -z "$ADDED" ] && [ -z "$REMOVED" ]; then
    echo "✅ 変更なし（合計 $TOTAL ファイル）"
  fi
else
  echo "✅ 初回インデックス作成完了: $TOTAL ファイルを記録"
fi

echo ""
echo "インデックス: $INDEX_FILE"
echo "実行日時: $(date '+%Y-%m-%d %H:%M')"
