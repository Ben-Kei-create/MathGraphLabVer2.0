import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section("環境設定") {
                    Toggle(isOn: $appState.isGridSnapEnabled) {
                        Label {
                            Text("グリッド吸着")
                            Text("整数座標にスナップします")
                                .font(.caption).foregroundColor(.secondary)
                        } icon: {
                            Image(systemName: "grid")
                                .foregroundColor(.blue)
                        }
                    }

                    Toggle(isOn: $appState.isHapticsEnabled) {
                        Label("触覚フィードバック", systemImage: "iphone.radiowaves.left.and.right")
                    }
                }

                Section("外観") {
                    Picker("テーマ", selection: $appState.appTheme) {
                        ForEach(AppState.AppTheme.allCases) { theme in
                            Text(theme.rawValue).tag(theme)
                        }
                    }
                    .pickerStyle(.menu)
                }

                Section("サポート") {
                    Link(destination: AppLinks.support) {
                        Label("サポートページ", systemImage: "questionmark.circle")
                    }
                    Link(destination: AppLinks.privacy) {
                        Label("プライバシーポリシー", systemImage: "doc.text")
                    }
                    Link(destination: AppLinks.marketing) {
                        Label("MathGraph Lab の紹介", systemImage: "safari")
                    }
                }

                Section {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(appVersionLabel)
                            .foregroundColor(.secondary)
                    }
                } footer: {
                    Text("中学数学の関数学習向けグラフアプリです。設定は端末内に保存され、アカウント登録は不要です。画面下部に広告が表示されます。")
                }
            }
            .navigationTitle("設定")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("閉じる") {
                        dismiss()
                    }
                }
            }
        }
    }

    private var appVersionLabel: String {
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
        return "\(version) (\(build))"
    }
}
