#!/bin/bash
# =============================================================================
# check-new-pdfs.sh
# 新しいPDFをプロジェクトフォルダから検出し、Claudeに処理を依頼する
# Claude Code の UserPromptSubmit フックから呼ばれる
# =============================================================================

# --- 設定 ---
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
MANIFEST="$PROJECT_DIR/scripts/.pdf-manifest"
PDF_DIR="${PDF_SOURCE_DIR:-$PROJECT_DIR}"  # 環境変数で上書き可

# マニフェストがなければ空で作成
touch "$MANIFEST"

# --- PDFの一覧取得 ---
NEW_PDFS=()

while IFS= read -r -d '' pdf; do
  filename=$(basename "$pdf")
  # マニフェストに含まれていないPDFを新規として扱う
  if ! grep -qF "$filename" "$MANIFEST" 2>/dev/null; then
    NEW_PDFS+=("$filename")
  fi
done < <(find "$PDF_DIR" -maxdepth 1 -name "*.pdf" -print0 2>/dev/null)

# --- 新規PDFがなければ何もしない ---
if [ ${#NEW_PDFS[@]} -eq 0 ]; then
  exit 0
fi

# --- 新規PDFがある場合: JSON形式でClaudeに通知を注入 ---
# UserPromptSubmit フックの additionalContext を使って
# Claudeのコンテキストに情報を差し込む

PDF_LIST=""
for pdf in "${NEW_PDFS[@]}"; do
  PDF_LIST="$PDF_LIST\n- $pdf"
done

cat <<EOF
{
  "additionalContext": "【自動検出】新しいPDFファイルが $(echo ${#NEW_PDFS[@]}) 件追加されています:\n${PDF_LIST}\n\nこれらのPDFをナレッジベースに取り込んでください。scripts/process-pdf.sh を使って内容を抽出し、適切なKBファイルに反映してください。完了後、scripts/update-manifest.sh を実行して処理済みとして記録してください。"
}
EOF
