# よむエモ — App Store メタデータ

申請用の文案です。App Store Connect にそのまま貼れる形でまとめています。

## 基本情報

| 項目 | 内容 |
| --- | --- |
| 名前（日本語） | よむエモ |
| Name (English) | YomuEmo |
| サブタイトル | 名作文学を、感情で読む |
| Subtitle | Read classics by feeling |
| Bundle ID | `com.yomuemo.app` |
| SKU | `yomuemo-ios` |
| バージョン | 1.0 |
| ビルド | 1 |
| プライマリ言語 | 日本語 |
| カテゴリ | ブック（主） / ライフスタイル（副） |
| 価格 | 無料（App 内課金なし） |
| 年齢制限の目安 | 12+（文学に孤独・死・罪悪感などのテーマがあるため。最終判断は質問票に従う） |
| 著作権 | 2026 GiveTex |
| 対応 | iPhone / iOS 17.0 以降 |

## サポート / プライバシー URL

- サポート URL: https://givetex.org/apps/yomuemo/
- プライバシーポリシー URL: https://givetex.org/apps/yomuemo/privacy/
- お問い合わせ: https://givetex.org/contact/
- マーケティング URL（任意）: https://givetex.org/apps/yomuemo/

アプリ内のマイページからも、上記サポート・プライバシー・お問い合わせへ遷移できます。

## キーワード

100文字以内（カンマ区切り、スペースなし）:

```
文学,名作,太宰治,芥川,漱石,賢治,人間失格,読書,感情,青空文庫,現代語,解説,エモヨミ,emoyomi
```

English keywords (optional localization):

```
literature,classics,dazai,reading,emotion,japanese,novel,study
```

## プロモーションテキスト

```
いまの気分で、100年前の名作をひらく。原文も現代語もエモ訳も、短い区切りで読めます。
```

## 概要（日本語）

```
よむエモは、日本の名作文学を「いまの感情」から読む iPhone アプリです。

人間失格、羅生門、走れメロス、蜘蛛の糸、こころ、銀河鉄道の夜。青空文庫の著作権切れ作品を、数分で読める短い区切りに分けました。難しい言葉はタップすると解説が出ます。解説は「辞書」「やさしい」「エモ」の3種類です。

【できること】
・感情診断：3つの質問で、今の気分に近い作品を提案します
・感情タグ：孤独、不安、希望、恋愛などから作品を探せます
・3つの読みかた：リリック / シネマ / フォーカス
・3つの本文：原文 / 現代語 / エモ
・ことば帳：心に残った一文を保存できます
・読書ストリークとバッジ：続けた日数や読了が記録されます
・お気に入り：また読みたい作品をすぐに開けます

アカウント登録は不要です。読書の進捗、保存した言葉、ストリークは端末の中にだけ保存されます。ホーム画面には Google AdMob のバナー広告が表示されます。

一部の作品には、孤独や死など重いテーマが含まれます。
```

## Description (English, optional)

```
YomuEmo is an iPhone app for reading Japanese literary classics through the feeling you have right now.

It includes public-domain works from Aozora Bunko: No Longer Human, Rashomon, Run Melos!, The Spider's Thread, Kokoro, and Night on the Galactic Railroad. Each work is split into short passages you can finish in a few minutes. Tap difficult words to open notes in three tones: dictionary, plain Japanese, or a more emotional paraphrase.

Features:
- A three-question mood diagnosis that recommends a work
- Emotion tags such as loneliness, anxiety, hope, and love
- Three reading layouts and three text versions
- A quote book for lines you want to keep
- Reading streaks, badges, and favorites

No account is required. Progress stays on device. A banner ad appears on the Home screen.
```

## App Privacy チェックリスト

App Store Connect の「App のプライバシー」では、次を申告してください。

| 質問 | 回答 |
| --- | --- |
| データを収集していますか | はい（広告 SDK 経由） |
| トラッキング | はい。ATT 許可時に IDFA を広告目的で使うことがあります |
| 開発者自身のサーバーへ送信 | いいえ |
| アカウント / 連絡先 / 位置情報 | 収集しない |
| 読書記録・引用・ストリーク | 端末内のみ。収集データには含めない |

収集する可能性があるデータ（第三者広告）:

- IDFA / デバイス ID … トラッキングに使用、サードパーティ広告
- 広告データ、製品の操作、クラッシュ等は AdMob の実装に依存。Google の開示に合わせて最終確認
- 用途: サードパーティ広告
- ユーザーに紐づく: いいえ（開発者はアカウントを持たない）

`PrivacyInfo.xcprivacy` の内容:

- Required Reason API: `UserDefaults`（理由 `CA92.1`）
- Tracking: true
- Tracking domains: googlesyndication.com など AdMob 関連
- Collected data: Device ID / Third-Party Advertising / Tracking true

暗号化: `ITSAppUsesNonExemptEncryption = NO`

## 広告 / ATT / SKAdNetwork

本番 ID（テスト ID ではない）:

- AdMob App ID: `ca-app-pub-4859622277330192~3805632538`
- Banner Ad Unit ID: `ca-app-pub-4859622277330192/4982982838`

このブランチに Google の公式テスト広告 ID は入っていません。Mac で差し替える必要はありません。シミュレータで広告が出ない場合だけ、一時的に Google のサンプル ID を使って表示確認し、提出前に上記の本番 ID に戻してください。

- ATT: 起動後に `NSUserTrackingUsageDescription` のダイアログを表示
- SKAdNetwork: Google 公開リスト（`cstr6suwn9.skadnetwork` ほか）を Info.plist に記載済み
- 広告表示箇所: ホーム画面下部のバナーのみ。読書画面には出さない

## App Review メモ

```
よむエモは、青空文庫の著作権切れ作品を収録した文学読書アプリです。ログインは不要です。

確認手順:
1. 初回起動で短い案内のあと「はじめる」を押す
2. トラッキング許可ダイアログが出ることがある（拒否しても利用可）
3. ホームの「今日の気分から選ぶ」または作品一覧から作品を開く
4. 本文をタップ送り / スワイプで読み進める。難しい語はタップで解説
5. 右上のブックマークで一文を保存し、ことば帳タブで確認
6. マイページからサポートとプライバシーポリシーを開ける

広告: ホーム画面下部にバナー広告があります。読書画面にはありません。
課金: v1.0 に App 内課金はありません。全作品を無料で読めます。
データ: 進捗・引用・ストリークは UserDefaults で端末内保存のみです。
連絡先: https://givetex.org/contact/
```

## スクリーンショット案

1. ウェルカム（よむエモ / はじめる）
2. ホーム（感情タグと作品カード）
3. 感情診断の結果
4. 読書画面（紙カードとバイブス一行）
5. 語句解説ポップアップ
6. ことば帳
7. 読了画面

## 残作業（Mac / Xcode）

この Linux 環境では `xcodebuild` が使えないため、実機ビルドは Mac で行ってください。手順は `SUBMISSION.md` を参照。
