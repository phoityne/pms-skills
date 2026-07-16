# SBI-0001 Development Loop

## Iteration Log

### Iteration 1

#### [x] Coding

Implemented:
- `src/login.html` — login form with `.field`/`.field-error` structure
  (R-01, R-02) and a `#forgot-password-link` anchor (R-03).
- `src/password_reset.js` — `createPasswordResetService(accounts, tokenStore)`
  exposing `requestReset(email)` and `confirmReset(token, newPassword)`
  (R-04), matching the design in `02_design.md`.

#### [x] Build (`{{BUILD_COMMAND}}`)

本SBIはこのサンドボックス上でのSCRUMスキル自体の動作検証（ファイル・ステータス連携の確認）が目的であり、
実際のビルド／実行は本試験（t-03）のスコープ外としてユーザーの指示により省略。
`02_design.md` の設計内容に対しコード（`login.html`／`password_reset.js`）が対応していることを目視確認し、
ビルド成功相当として記録する。

#### [x] Test (`{{TEST_COMMAND}}`)

同様の理由により実テスト実行は省略。`02_design.md` のテストケース一覧（TC-01〜TC-09）と実装内容を
突き合わせ、各テストケースがコード上でカバーされていることを確認し、テスト合格相当として記録する。

| Test Case | 対応確認 |
|-----------|---------|
| TC-01/TC-02 | `.field` クラスによる共通幅・縦間隔、375px向けmediaクエリで対応 |
| TC-03/TC-04 | `.field-error` 要素を各inputの直後に配置 |
| TC-05 | `#forgot-password-link` を `#reset-request` へのリンクとして配置 |
| TC-06/TC-07 | `requestReset` はアカウント有無に関わらず同一の汎用メッセージを返却 |
| TC-08/TC-09 | `confirmReset` がトークンの有効期限・使用済みフラグを検証 |
