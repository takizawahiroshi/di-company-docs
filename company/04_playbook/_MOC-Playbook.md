---
tags: [MOC, DI/playbook]
related: ["[[MOC]]", "[[sales-playbook]]", "[[ad-operations]]", "[[onboarding]]"]
---

# 🔧 MOC — プレイブック（動き方）

> [[MOC|マスターMOC]] に戻る

---

## プレイブック全体構造

```
営業フロー
 ├── sales-process（プロセス概要）
 ├── sales-playbook（詳細プレイブック）
 ├── sales-flow（定例MTGの型）
 └── client-management（受注後の管理）
      └── delivery-process（納品）

業界別ナレッジ（営業で使う）
 ├── industry-finance    → finance-team → cases
 ├── industry-real-estate → real-estate-team → cases
 ├── industry-auto       → cases
 └── industry-travel-hotel → cases

サービス別運用
 ├── ad-operations       → services（AD）
 ├── seo-operations      → services（SEO）
 ├── cro-playbook        → creative-service
 ├── dx-ma-kickoff       → dx-service
 ├── sns-pr              → sns-pr（business）
 └── influencer          → sns-pr（business）

制作・品質管理
 ├── checklist-delivery
 ├── checklist-renewal
 └── document-creation

スキル・ツール
 ├── onboarding          → glossary → services
 ├── business-skills
 ├── efficiency-tips
 ├── tool-guide          → cr-tools → tools
 └── templates

料金・見積
 ├── lp-pricing
 └── pricing-lp

提案
 ├── case-study-template → cases
 └── strategy-roadmap-template
```

---

## 業界別ナレッジ（強い関係：業界↔チーム↔事例）

| ファイル | 対応チーム | 対応事例 |
|---|---|---|
| [[industry-finance]] | [[finance-team]] | [[cases]]（金融セクション） |
| [[industry-real-estate]] | [[real-estate-team]] | [[cases]]（不動産セクション） |
| [[industry-auto]] | — | [[cases]]（自動車セクション） |
| [[industry-travel-hotel]] | — | [[cases]]（旅行セクション） |

---

## サービス別運用（サービスファイルとの接続）

| プレイブック | 対応サービス |
|---|---|
| [[ad-operations]] | [[services]]（AD）→ [[cases]] |
| [[seo-operations]] | [[services]]（SEO）→ [[cases]] |
| [[cro-playbook]] | [[creative-service]] → [[cases]] |
| [[dx-ma-kickoff]] | [[dx-service]] → [[cases]] |
| [[sns-pr]] | [[sns-pr\|sns-pr(business)]] → [[cases]] |
| [[influencer]] | [[sns-pr\|sns-pr(business)]] |

---

## 営業↔サービス↔実績の三角形

```
sales-playbook ←→ services ←→ cases
     ↑                              ↓
  industry-*  ←←←←←←←←←←←  clients
```
