# /add-info — 会社情報・ナレッジ追記コマンド

## 用途
会社に関する新しい情報（実績、サービス詳細、取引先情報、社内ナレッジなど）を適切なファイルに分類して追記します。

## 実行手順

1. ユーザーから追記したい情報を受け取る
2. 以下の分類基準に従い、格納先ファイルを判断する
3. 既存の内容と整合性を確認してから追記する
4. 追記箇所と変更理由を報告する

## 分類基準

| 情報の種類 | 格納先ファイル |
|---|---|
| 会社基本情報・数字の変化 | `company/01_business/overview.md` |
| 創業・歴史・エピソード | `company/01_business/history.md` |
| サービス内容の変更・追加 | `company/01_business/services.md` |
| 強み・認定パートナー情報 | `company/01_business/competitive-advantages.md` |
| 支援実績・事例 | `company/01_business/cases.md` |
| 市場ポジション | `company/01_business/positioning.md` |
| 目標・戦略の変更 | `company/04_playbook/goals.md` |
| 役員情報 | `company/02_people/executives.md` |
| メンバー情報 | `company/02_people/members/` |
| 理念・カルチャー | `company/03_rules/philosophy.md` |
| 社内ルール・規範 | `company/03_rules/confidential.md` |
| 営業・業務ノウハウ | `company/04_playbook/` 配下 |

## 出力形式

```
## 追記内容のサマリー
- 格納先：[ファイルパス]
- 追記箇所：[セクション名]
- 変更理由：[なぜここに追記するか]
```
