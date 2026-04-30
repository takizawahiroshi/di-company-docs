# check-drive — Google Drive 更新確認スキル

## 目的

全社共有Drive（`0AL6NgDRvYrSeUk9PVA`）のファイル増減を検知し、
ナレッジベースへの取り込みが必要なファイルを提案する。
ファイルはダウンロードしない（インデックス比較のみ）。

---

## 実行フロー

### Step 1: インデックスを更新する

```bash
bash scripts/drive-index-update.sh
```

エラーが出た場合:
- `rclone: command not found` → `RCLONE_PATH` 環境変数を確認
- 0件取得 → `gdrive:` リモートの設定を確認

### Step 2: 結果を解釈して出力

出力に応じて以下の形式で表示する。

**新規ファイルがある場合**:

```
📥 Drive 更新を検知しました（N 件）

| # | ファイル名 | フォルダ | 推定内容 | KB取り込み先候補 |
|---|-----------|---------|---------|----------------|
| 1 | xxx.pdf   | 01案件データ/〇〇 | 提案書 | cases.md |
| 2 | yyy.docx  | 06営業MTG資料 | 議事録 | — |
...

取り込むファイルの番号を教えてください（複数可）。スキップは「なし」。
```

**変更なしの場合**:
```
✅ Drive に変更なし。対応不要です。
```

### Step 3: 取り込み対象ファイルの処理

ユーザーが番号を選んだ場合、各ファイルを処理する。

PDFの場合:
```bash
bash scripts/process-pdf.sh "フォルダ名/ファイル名.pdf"
```

PDF以外（docx / pptx / xlsx）の場合:
- ファイルの内容・目的をユーザーに確認
- 対応するKBファイルに要点を追記

### Step 4: 処理完了の記録

取り込み完了後:
```bash
bash scripts/update-manifest.sh "ファイル名"
```

`CLAUDE.md` の `最終更新:` を今日の日付に更新する。

---

## Drive フォルダ構成（参照用）

```
全社共有Drive
├── 01案件データ/    クライアント別 提案書・レポート
├── 02サービス/      自社・他社サービス資料
├── 03媒体資料/      純広告・運用型広告
├── 04法務・総務/    法務・総務関連
├── 05部署管理/      LLMO Div. / 新規営業 / 社長室
└── 06営業MTG資料/   年度別 営業MTG資料
```

---

## KB取り込み先の目安

| フォルダ | ファイル種類 | 取り込み先 |
|---------|------------|----------|
| 01案件データ | 提案書・実績 | `company/01_business/cases.md` |
| 01案件データ | 業界別レポート | `company/04_playbook/industry-*.md` |
| 02サービス/自社 | サービス資料 | `company/01_business/services.md` |
| 02サービス/他社 | 競合資料 | `company/01_business/rival-marketing.md` |
| 03媒体資料 | 媒体仕様 | `company/04_playbook/ad-operations.md` |
| 06営業MTG資料 | 議事録・数値 | `company/04_playbook/goals.md` 等 |
