# よむエモ（emoyomi） — 申請前チェック

状態: 申請直前の準備まで（2026-12-24, Claude）。**このブランチはまだXcodeでビルドしていません。**

## このブランチで直したこと
- コードで GoogleMobileAds を使っているのに、プロジェクトにパッケージが登録されておらずビルドが通らない状態だったため、Swift Package（swift-package-manager-google-mobile-ads 12.x）をプロジェクトに追加
- チームIDを設定
- Info.plist に暗号化申告 NO を追加
- PrivacyInfo・アイコン・本番の広告IDは既に入っていました

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/emoyomi.git && cd emoyomi && git checkout claude/submission-prep`（既にあるなら `git fetch && git checkout claude/submission-prep`）
2. Xcodeで直接開けます（XcodeGen不要）
3. `open YomuEmo.xcodeproj` → 実機かシミュレータで起動確認
4. 確認点：
- Xcodeが開いたときにパッケージの取得（Resolve Packages）が終わるのを待つ
- 起動時のトラッキング許可ダイアログ（ATT）
- バナー広告の表示
- プレミアム画面・Welcome画面の遷移（11/1の修正分）
5. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.yomuemo.app`）

## 本人の作業として残っているもの
- もしMacの手元で既にパッケージを追加済みで未コミットなら、このブランチの project.pbxproj とぶつかるので、手元の方を優先してOK
- Appのプライバシーで広告用の識別子（トラッキングあり）を申告
- GiveTeX の /apps/yomuemo/ がサポート・プライバシーURL
- App Store Connect 登録・スクリーンショット
