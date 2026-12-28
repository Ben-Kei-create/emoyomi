import SwiftUI

struct PollCard: View {
    let poll: Poll
    @State private var selectedOptionId: String?
    @State private var store = StoreManager.shared

    var body: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.md) {
            HStack(spacing: DS.Spacing.sm) {
                Text("💭")
                    .font(.system(size: 16))
                Text("読後の問い")
                    .font(DS.Fonts.caption())
                    .foregroundColor(DS.Colors.accentPink)
                    .tracking(1)
            }

            Text(poll.question)
                .font(DS.Fonts.body(16, weight: .medium))
                .foregroundColor(DS.Colors.textPaper)

            VStack(spacing: DS.Spacing.sm) {
                ForEach(poll.options) { option in
                    Button {
                        guard selectedOptionId == nil else { return }
                        Haptics.light()
                        withAnimation(DS.Motion.spring) {
                            selectedOptionId = option.id
                            store.recordVote(pollId: poll.id, optionId: option.id)
                        }
                    } label: {
                        pollOptionRow(option: option)
                    }
                    .buttonStyle(.plain)
                    .disabled(selectedOptionId != nil)
                }
            }

            if selectedOptionId != nil {
                Text("回答はこの端末にだけ保存されます")
                    .font(DS.Fonts.caption())
                    .foregroundColor(DS.Colors.textPaper.opacity(0.55))
            }
        }
        .padding(DS.Spacing.xl)
        .background(
            RoundedRectangle(cornerRadius: DS.Radius.lg, style: .continuous)
                .fill(DS.Colors.bgPaper.opacity(0.96))
                .shadow(color: .black.opacity(0.15), radius: 8, y: 2)
        )
        .onAppear {
            selectedOptionId = store.pollAnswer(for: poll.id)
        }
    }

    private func pollOptionRow(option: PollOption) -> some View {
        let isSelected = selectedOptionId == option.id
        return HStack {
            Text(option.text)
                .font(DS.Fonts.body(14, weight: isSelected ? .semibold : .regular))
                .foregroundColor(DS.Colors.textPaper)
            Spacer()
            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(DS.Colors.accentIndigo)
            }
        }
        .padding(.horizontal, DS.Spacing.lg)
        .padding(.vertical, DS.Spacing.md)
        .background(
            RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous)
                .fill(isSelected ? DS.Colors.accentIndigo.opacity(0.12) : Color.white.opacity(0.62))
                .overlay(
                    RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous)
                        .strokeBorder(
                            isSelected ? DS.Colors.accentIndigo.opacity(0.45) : DS.Colors.textPaper.opacity(0.12),
                            lineWidth: 1
                        )
                )
        )
    }
}

#Preview {
    PollCard(poll: Poll(
        id: "preview-poll",
        question: "葉蔵に共感する？",
        options: [
            PollOption(id: "a", text: "とても共感する"),
            PollOption(id: "b", text: "少し共感する"),
            PollOption(id: "c", text: "あまり共感しない"),
            PollOption(id: "d", text: "共感しない"),
        ]
    ))
    .padding()
    .background(DS.Colors.bgPrimary)
}
