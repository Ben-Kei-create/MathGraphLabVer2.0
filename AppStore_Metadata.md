# MathGraph Lab — App Store 提出メタデータ

対象リポジトリ: `Ben-Kei-create/MathGraphLabVer2.0`  
Bundle ID: `com.fumiakiMogi777.MathGraphLab2`  
バージョン: 1.0（ビルド 1）  
カテゴリ: Education（教育）  
対応: iPhone / iPad、iOS 17.0 以降

---

## 日本語（メイン）

### 名前（30文字以内）
MathGraph Lab

### サブタイトル（30文字以内）
グラフを動かして関数がわかる

### キーワード（100文字以内・カンマ区切り）
数学,関数,グラフ,放物線,一次関数,中学数学,交点,面積,授業,学習,iPad,黒板

### プロモーションテキスト（170文字以内）
放物線と直線の係数を動かしながら、交点・面積・接線をその場で確かめられます。ミッションで理解を確認できる、教室向けの関数グラフアプリです。

### 説明
MathGraph Lab は、中学数学の関数を「グラフを動かしながら」学べるアプリです。iPhone と iPad に対応しています。

放物線 y = a(x − p)² + q と直線 y = mx + n を、スライダーでリアルタイムに変えられます。係数を動かすとグラフの形や位置がすぐに変わるので、変化の様子を目で追えます。

できること
- 放物線と直線の同時表示、表示のオン／オフ
- 交点の自動計算と表示（0個・1個・2個）
- 交点から x 軸への垂線
- 頂点または原点と交点でできる三角形の面積表示
- 2点を指定して直線を作る作図
- 動点 P と軌跡の観察
- 指や Apple Pencil での書き込み
- ライト／ダーク／黒板のテーマ
- ミッション（面積・通る点・接線）で理解を確認
- 画面の共有

こんな人に
- 一次関数・二次関数をこれから学ぶ中学生
- 授業でグラフの変化を見せたい先生
- 家庭で関数のイメージをつかみたい人

アカウント登録は不要です。テーマや吸着などの設定は端末内に保存されます。画面下部に広告が表示されます。

サポート: https://www.givetex.org/apps/mathgraphlab/support/  
プライバシーポリシー: https://www.givetex.org/apps/mathgraphlab/privacy/

### サポートURL
https://www.givetex.org/apps/mathgraphlab/support/

### マーケティングURL
https://www.givetex.org/apps/mathgraphlab/

### プライバシーポリシーURL
https://www.givetex.org/apps/mathgraphlab/privacy/

### 著作権
© 2026 GiveTex

---

## English（補助）

### Name
MathGraph Lab

### Subtitle
Move graphs to learn functions

### Keywords
math,graph,function,parabola,algebra,education,geometry,classroom,iPad

### Promotional Text
Change the coefficients of a parabola and a line, then watch intercepts, intersections, and area update instantly. Built for junior-high function lessons.

### Description
MathGraph Lab is a classroom graph app for junior-high functions. It runs on iPhone and iPad.

Move the sliders for y = a(x − p)² + q and y = mx + n to see how each coefficient changes the graph. Intersection points, drop lines, triangle area, tangent snap, a moving point, locus, drawing, themes, and short missions are included.

No account is required. Settings stay on device. A banner ad appears at the bottom of the screen.

Support: https://www.givetex.org/apps/mathgraphlab/support/  
Privacy Policy: https://www.givetex.org/apps/mathgraphlab/privacy/

---

## App Store Connect 入力チェックリスト

### 価格と配信
- [ ] 価格: 無料
- [ ] 配信地域を選択
- [ ] App 内課金: なし（提出ビルドでは購入ボタンを出していません）

### App のプライバシー
申告の目安（AdMob バナーを表示するため）:

| データ | 収集 | 用途 | ユーザーに紐づく | トラッキング |
| --- | --- | --- | --- | --- |
| デバイス ID | はい（広告 SDK） | 第三者広告 | いいえ | いいえ（ATT ダイアログなし） |
| 広告データ | はい（広告 SDK） | 第三者広告 | いいえ | いいえ |
| 製品の操作 | はい（広告の表示・操作） | 第三者広告 / 分析 | いいえ | いいえ |
| おおよその位置情報 | はい（IP から推定される場合） | 第三者広告 | いいえ | いいえ |
| クラッシュデータ | はい（広告 SDK の場合あり） | App の機能 | いいえ | いいえ |
| パフォーマンスデータ | はい（広告 SDK の場合あり） | App の機能 / 分析 | いいえ | いいえ |
| 連絡先情報 | いいえ | — | — | — |
| 写真 | いいえ（共有シート経由。アプリが写真を読み取りません） | — | — | — |

- プライバシーポリシー URL: https://www.givetex.org/apps/mathgraphlab/privacy/
- `PrivacyInfo.xcprivacy`: UserDefaults（理由 CA92.1）、上記の収集データ型、`NSPrivacyTracking = false`
- `ITSAppUsesNonExemptEncryption = NO`

### 年齢制限
- 教育アプリ。広告を含むため、アンケートで「広告」を申告
- 制限なし想定。最終判断は App Store Connect の質問票に従う

### スクリーンショット（提出前に実機またはシミュレータで撮影）
- iPhone 6.9 インチ（必須）
- iPad 13 インチ（iPad 対応のため必須）
- 推奨カット: 初期グラフ、係数変更後、交点と面積、ミッション、黒板テーマ

### 審査用メモ（App Review Notes）
```
MathGraph Lab is a junior-high math graphing app for iPhone and iPad.

How to review:
1. Launch the app. The graph workspace opens immediately. No login is required.
2. Tap the sliders button at the bottom-right to change parabola and line coefficients.
3. Pinch to zoom (0.5x–5.0x) and drag to pan.
4. Use the top toolbar for Share, Theme, Mission (quiz), Drawing, and the ellipsis menu.
5. Ellipsis menu > Settings / Support / Privacy Policy. Support and privacy pages are live:
   - https://www.givetex.org/apps/mathgraphlab/support/
   - https://www.givetex.org/apps/mathgraphlab/privacy/
6. Share captures the current screen and opens the system share sheet. Saving to Photos uses the system permission prompt.

Notes:
- There is no account, no user-generated public content, and no in-app purchase in this build.
- A Google AdMob banner is shown at the bottom. This submission still uses Google sample/test ad unit IDs until production IDs are entered in BannerAdView.swift and GADApplicationIdentifier.
- The app does not request App Tracking Transparency.
- Encryption: ITSAppUsesNonExemptEncryption = NO.
```

---

## 提出前に Mac / Xcode で残る作業

1. AdMob で本番アプリを登録し、`BannerAdView.swift` の `adUnitID` と Debug/Release の `GADApplicationIdentifier` を本番 ID に差し替える（現状は Google のテスト ID）。
2. Xcode で `MathGraphLab2/MathGraphLab2.xcodeproj` を開き、実機またはシミュレータで起動確認する。
3. iPhone 6.9 インチと iPad 13 インチのスクリーンショットを撮る。
4. Product > Archive → App Store Connect へアップロードする。
5. App Store Connect に本ファイルの文言・URL・プライバシー申告を入力する。
6. EEA / 英国向けに配信する場合は、Google UMP の同意画面追加を検討する。
