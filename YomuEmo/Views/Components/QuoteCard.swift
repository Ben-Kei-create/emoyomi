import SwiftUI

struct QuoteCard: View {
    let quote: SavedQuote
    var onDelete: (() -> Void)?

    private var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy.MM.dd"
        formatter.locale = Locale(identifier: "ja_JP")
        return formatter.string(from: quote.savedAt)
    }

    private var tilt: Double {
        let hash = abs(quote.id.hashValue % 30)
        return Double(hash) / 10.0 - 1.5
    }

    var body: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.md) {
            Text("「\(quote.text)」")
                .font(DS.Fonts.serif(15))
                .foregroundColor(DS.Colors.textPaper)
                .lineSpacing(6)

            Rectangle()
                .fill(DS.Colors.textPaper.opacity(0.1))
                .frame(height: 1)

            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(quote.workTitle)
                        .font(DS.Fonts.body(12, weight: .medium))
                        .foregroundColor(DS.Colors.textPaper.opacity(0.8))
                    Text(quote.authorName)
                        .font(DS.Fonts.body(11))
                        .foregroundColor(DS.Colors.textPaper.opacity(0.5))
                }

                Spacer()

                Text(dateString)
                    .font(DS.Fonts.body(10))
                    .foregroundColor(DS.Colors.textPaper.opacity(0.4))

                if let onDelete {
                    Button(action: {
                        Haptics.light()
                        onDelete()
                    }) {
                        Image(systemName: "trash")
                            .font(.system(size: 12))
                            .foregroundColor(DS.Colors.textPaper.opacity(0.45))
                            .frame(width: 28, height: 28)
                    }
                    .accessibilityLabel("この一文を削除")
                }
            }
        }
        .padding(DS.Spacing.xl)
        .background(
            RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous)
                .fill(DS.Gradients.stickyNote)
                .shadow(color: .black.opacity(0.12), radius: 6, y: 3)
        )
        .rotationEffect(.degrees(tilt))
    }
}

#Preview {
    VStack(spacing: 16) {
        QuoteCard(
            quote: SavedQuote(
                text: "恥の多い生涯を送って来ました。",
                workId: "ningen-shikkaku",
                workTitle: "人間失格",
                authorId: "dazai",
                authorName: "太宰治"
            ),
            onDelete: {}
        )
    }
    .padding()
    .background(DS.Colors.bgPrimary)
}
