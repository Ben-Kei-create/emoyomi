import SwiftUI

struct EmotionTagButton: View {
    let tag: EmotionTag
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: DS.Spacing.xs) {
                Text(tag.emoji)
                    .font(DS.Fonts.body(13))
                Text(tag.rawValue)
                    .font(DS.Fonts.body(13, weight: isSelected ? .semibold : .regular))
            }
            .padding(.horizontal, DS.Spacing.md + 2)
            .padding(.vertical, DS.Spacing.sm + 2)
            .background(
                Capsule()
                    .fill(isSelected ? tag.color : DS.Colors.bgCard.opacity(0.72))
            )
            .overlay(
                Capsule()
                    .strokeBorder(
                        isSelected ? Color.clear : DS.Colors.borderSubtle,
                        lineWidth: 1
                    )
            )
            .foregroundColor(isSelected ? .white : DS.Colors.textSecondary)
            .shadow(color: isSelected ? tag.color.opacity(0.32) : .clear, radius: 8, y: 2)
            .scaleEffect(isSelected ? 1.03 : 1)
            .animation(DS.Motion.snappy, value: isSelected)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HStack {
        EmotionTagButton(tag: .孤独, isSelected: true, action: {})
        EmotionTagButton(tag: .希望, isSelected: false, action: {})
    }
    .padding()
    .background(DS.Colors.bgPrimary)
}
