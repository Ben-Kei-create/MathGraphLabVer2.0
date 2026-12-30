import SwiftUI

/// 以前のモック課金行。App Store 提出版では購入導線を出さない。
struct IAPRow: View {
    let title: String
    let description: String
    let icon: String
    let color: Color
    let price: String
    @Binding var isPurchased: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(color)
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline)
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text(isPurchased ? "利用可" : "準備中")
                .font(.system(size: 14, weight: .bold))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.gray.opacity(0.15))
                .foregroundColor(.secondary)
                .cornerRadius(20)
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title)。アプリ内課金は現在利用できません。")
    }
}
