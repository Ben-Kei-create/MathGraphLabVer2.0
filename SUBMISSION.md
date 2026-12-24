# MathGraph Lab (MathGraphLabVer2.0) — 申請前チェック

状態: 申請直前の準備まで（2026-12-24, Claude）。**このブランチはまだXcodeでビルドしていません。**

## このブランチで直したこと
- PrivacyInfo.xcprivacy を追加（UserDefaults 利用の申告つき。同期フォルダなのでXcodeが自動で取り込みます）
- 表示名を「MathGraph Lab」に、カテゴリを教育に、暗号化申告 NO を追加
- 写真保存の説明文が英語だったので日本語に統一
- Swiftのコードは変更していません（古い build_output.txt にあった GraphLabView のエラーは、今のコードでは該当行が書き換わっています）

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/MathGraphLabVer2.0.git && cd MathGraphLabVer2.0 && git checkout claude/submission-prep`（既にあるなら `git fetch && git checkout claude/submission-prep`）
2. Xcodeで直接開けます（XcodeGen不要）
3. `open MathGraphLab2/MathGraphLab2.xcodeproj` → 実機かシミュレータで起動確認
4. 確認点：
- グラフ描画・数式入力・テーマ切替・ミッション（クイズ）・お絵描きモード
- 共有ボタンで画像を写真に保存（初回に許可ダイアログ）
- iPadでも縦横どちらでも崩れないか（iPad対応ONのため、iPadのスクリーンショットも必要）
- バナー広告が表示されるか
5. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.fumiakiMogi777.MathGraphLab2`）

## 本人の作業として残っているもの
- 【必須】広告IDがGoogleのテスト用のまま：AdMobでこのアプリを登録し、Views/GraphLab/BannerAdView.swift の adUnitID と、Build Settings の GADApplicationIdentifier（Debug/Release）を本番IDに差し替え
- 広告を出すので、Appのプライバシーで「識別子・使用状況データ（広告目的）」の申告が必要。EEA配信するならUMP（同意画面）の追加も検討
- App Store Connect でアプリ登録（Bundle ID 上記）
- サポートURL・プライバシーポリシーURL（GiveTeX に /apps/mathgraphlab/ のページ案を別ブランチで用意、公開は確認後）
- iPhone 6.9インチと iPad 13インチのスクリーンショット
- 同じアプリの古い版 MathGraphLab / MathGraphLab2 リポジトリは申請対象外として扱っています
