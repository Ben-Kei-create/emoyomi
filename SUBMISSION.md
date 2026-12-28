# よむエモ（emoyomi） — 申請前チェック

状態: UI/UX 品質向上と申請メタデータ整備まで（2026-12-28）。**この環境では Xcode ビルド未実施。Mac で最終確認が必要。**

## このブランチで直したこと
- 本番アプリアイコン（1024×1024 / 不透明 RGB）を `AppIcon.appiconset` に配置
- タイポグラフィ、夕暮れパレット、スプリングアニメ、ハプティクス、オンボーディング、空状態、続きから読むを改善
- 作品一覧タブの動かない「戻る」、偽の投票率、未使用の Premium 購入風画面を解消
- 読書記録・引用・お気に入り・投票回答を `@Observable` な保存状態として安定化
- マイページにサポート / プライバシー / お問い合わせリンクを追加
- Info.plist に SKAdNetwork ID と起動画面色を追加
- `AppStore_Metadata.md` を新規作成

## Xcodeでのビルド手順
1. `git fetch && git checkout cursor/app-store-uiux-quality-2055`（マージ後は対象ブランチに合わせる）
2. `open YomuEmo.xcodeproj`
3. パッケージ解決（Google Mobile Ads 12.x）が終わるのを待つ
4. 実機かシミュレータで起動確認
5. 確認点：
   - 初回オンボーディング → ホーム
   - ATT ダイアログ
   - ホーム下部のバナー広告（本番 ID。テスト ID への差し替えは不要）
   - 作品を開く → 原文 / 現代語 / エモ、語句タップ、ブックマーク
   - ことば帳・マイページ・サポート/プライバシーリンク
   - アプリ再起動後も進捗と保存した言葉が残ること
6. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.yomuemo.app`）

## 本人の作業として残っているもの
- Mac でのビルド・実機確認・Archive
- App Store Connect 登録、スクリーンショット、App プライバシー申告
- サポート URL: https://givetex.org/apps/yomuemo/
- プライバシー URL: https://givetex.org/apps/yomuemo/privacy/
- 広告 ID は本番のまま提出する。テスト時だけ Google サンプル ID を使う場合は、提出前に本番へ戻す
