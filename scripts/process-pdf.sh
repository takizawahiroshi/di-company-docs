#!/bin/bash
# =============================================================================
# process-pdf.sh
# PDFの内容を抽出し、どのKBファイルに書くべきかを判定してテキストを出力する
# 使い方: bash scripts/process-pdf.sh "ファイル名.pdf"
# =============================================================================

PDF_FILE="$1"
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

if [ -z "$PDF_FILE" ]; then
  echo "使い方: bash scripts/process-pdf.sh <PDFファイル名>"
  exit 1
fi

# PDFのフルパスを解決（プロジェクトルート or 絶対パス）
if [ ! -f "$PDF_FILE" ]; then
  PDF_FILE="$PROJECT_DIR/$PDF_FILE"
fi

if [ ! -f "$PDF_FILE" ]; then
  echo "エラー: ファイルが見つかりません: $PDF_FILE"
  exit 1
fi

FILENAME=$(basename "$PDF_FILE")

echo "=== 処理中: $FILENAME ==="
echo ""

# テキスト抽出
TEXT=$(pdftotext "$PDF_FILE" - 2>/dev/null | grep -v "^$" | head -150)

if [ -z "$TEXT" ]; then
  echo "※ テキスト抽出不可（スキャンPDFの可能性）"
  exit 0
fi

# ファイル名・内容からKBの格納先を判定
echo "--- 抽出テキスト ---"
echo "$TEXT"
echo ""
echo "--- 推奨格納先（Claudeが判断） ---"

# キーワードベースの簡易判定
if echo "$TEXT $FILENAME" | grep -qi "提案\|proposal\|ご提案"; then
  echo "→ company/01_business/cases.md（提案実績として追記）"
  echo "→ または company/04_playbook/clients/ 配下に個別ファイルとして追加"
fi
if echo "$TEXT $FILENAME" | grep -qi "事例\|実績\|成果\|CVR\|CPA"; then
  echo "→ company/01_business/cases.md（成果事例として追記）"
fi
if echo "$TEXT $FILENAME" | grep -qi "金融\|保険\|証券\|NISA\|FP\|生命"; then
  echo "→ company/04_playbook/industry-finance.md（業界ナレッジとして追記）"
fi
if echo "$TEXT $FILENAME" | grep -qi "旅行\|ホテル\|観光\|航空"; then
  echo "→ company/04_playbook/industry-travel-hotel.md（業界ナレッジとして追記）"
fi
if echo "$TEXT $FILENAME" | grep -qi "不動産\|マンション\|建築\|住宅"; then
  echo "→ company/04_playbook/industry-real-estate.md（業界ナレッジとして追記）"
fi
if echo "$TEXT $FILENAME" | grep -qi "サービス概要\|サービス資料\|紹介資料"; then
  echo "→ company/01_business/services.md（サービス詳細として更新）"
fi
if echo "$TEXT $FILENAME" | grep -qi "会社紹介\|会社概要\|Company Profile"; then
  echo "→ company/01_business/overview.md（会社情報として更新）"
fi
if echo "$TEXT $FILENAME" | grep -qi "LLMO\|LLM\|AI Overview\|Forte"; then
  echo "→ company/01_business/forte-ai-llmo.md（AI/LLMOサービスとして更新）"
fi
if echo "$TEXT $FILENAME" | grep -qi "薬機法\|化粧品\|医薬品\|コンプライアンス"; then
  echo "→ company/01_business/yakki-privacy.md（薬機法サービスとして更新）"
fi
