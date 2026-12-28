import SwiftUI

struct EmptyStateView: View {
    let emoji: String
    let title: String
    let message: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: DS.Spacing.lg) {
            Text(emoji)
                .font(.system(size: 48))
                .padding(.bottom, DS.Spacing.xs)

            Text(title)
                .font(DS.Fonts.body(16, weight: .semibold))
                .foregroundColor(DS.Colors.textPrimary)
                .multilineTextAlignment(.center)

            Text(message)
                .font(DS.Fonts.body(13))
                .foregroundColor(DS.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)

            if let actionTitle, let action {
                Button(action: {
                    Haptics.light()
                    action()
                }) {
                    Text(actionTitle)
                        .font(DS.Fonts.body(14, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, DS.Spacing.xxl)
                        .frame(height: 44)
                        .background(Capsule().fill(DS.Colors.accentIndigo))
                }
                .padding(.top, DS.Spacing.sm)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, DS.Spacing.xxl)
        .padding(.vertical, 48)
    }
}
