# MathGraph Lab (MathGraphLabVer2.0) — 申請前チェック

状態: App Store 提出準備（アイコン、審査向け修正、メタデータ）。**この Linux 環境では Xcode ビルドをしていません。**

## このブランチで直したこと
- 本番 App Icon（1024×1024、不透明 RGB、アルファなし）を `AppIcon.appiconset` に配置
- デプロイターゲットをプロジェクト全体で iOS 17.0 に統一（旧プロジェクト設定 26.2 を解消）
- プライバシーポリシーの仮リンク `https://your-site.com/privacy` を、公開中の GiveTex URL に差し替え
- サポート / プライバシー / 設定画面を右上メニューから開けるようにした
- モック課金ボタンを提出ビルドから外した
- `PrivacyInfo.xcprivacy` に UserDefaults（CA92.1）と AdMob 向け収集データ型を記載
- `ITSAppUsesNonExemptEncryption = NO` を Info.plist にも明記
- AdMob 用 `SKAdNetworkItems` を追加
- ゼロサイズ Canvas、非有限座標、極端な目盛り範囲で落ちないよう描画をガード
- 重複していた `Components/` の旧ファイルと空の `Untitled.swift` を削除

## メタデータ
提出用の日本語・英語文案、プライバシー申告、審査メモは `AppStore_Metadata.md` を使う。

## Xcodeでのビルド手順
1. このブランチを取得する
2. `open MathGraphLab2/MathGraphLab2.xcodeproj`（XcodeGen 不要）
3. 実機かシミュレータで起動確認
4. 確認点：
   - グラフ描画・係数スライダー・テーマ切替・ミッション・お絵描きモード
   - ピンチズームとパン、面積・作図
   - 右上メニューから設定・サポート・プライバシーポリシーが開くこと
   - 共有ボタンで画像を共有（写真保存時は初回に許可ダイアログ）
   - iPad の縦横
   - バナー広告が表示されるか
5. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.fumiakiMogi777.MathGraphLab2`）

## 本人の作業として残っているもの
- 【必須】広告 ID が Google のテスト用のまま：AdMob でこのアプリを登録し、`Views/GraphLab/BannerAdView.swift` の `adUnitID` と、Build Settings の `GADApplicationIdentifier`（Debug/Release）を本番 ID に差し替え
- 広告を出すので、App のプライバシーで識別子・広告データ等の申告が必要。EEA 配信するなら UMP（同意画面）の追加も検討
- App Store Connect でアプリ登録（Bundle ID 上記）
- iPhone 6.9 インチと iPad 13 インチのスクリーンショット
- 同じアプリの古い版 MathGraphLab / MathGraphLab2 リポジトリは申請対象外
