import SwiftUI

struct WorkCard: View {
    let work: Work
    @State private var store = StoreManager.shared

    var body: some View {
        HStack(alignment: .top, spacing: DS.Spacing.md) {
            Text(work.coverEmoji)
                .font(.system(size: 32))
                .padding(.top, 2)

            VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                HStack(spacing: DS.Spacing.sm) {
                    Text(work.title)
                        .font(DS.Fonts.body(16, weight: .semibold))
                        .foregroundColor(DS.Colors.textPrimary)

                    Spacer(minLength: 8)

                    Button(action: {
                        Haptics.light()
                        store.toggleFavorite(work.id)
                    }) {
                        Image(systemName: store.isFavorite(work.id) ? "heart.fill" : "heart")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(store.isFavorite(work.id) ? DS.Colors.accentPink : DS.Colors.textSecondary)
                            .frame(width: 32, height: 32)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(store.isFavorite(work.id) ? "お気に入りから外す" : "お気に入りに追加")
                }

                Text("\(work.authorName) ・ \(work.readTime)")
                    .font(DS.Fonts.small())
                    .foregroundColor(DS.Colors.textSecondary)

                Text(work.description)
                    .font(DS.Fonts.small())
                    .foregroundColor(DS.Colors.textSecondary.opacity(0.86))
                    .lineLimit(2)
                    .padding(.top, 2)

                progressRow

                HStack(spacing: 6) {
                    ForEach(work.tags) { tag in
                        Text(tag.rawValue)
                            .font(DS.Fonts.caption())
                            .foregroundColor(DS.Colors.textSecondary)
                            .padding(.horizontal, DS.Spacing.sm)
                            .padding(.vertical, 3)
                            .background(
                                Capsule().fill(Color.white.opacity(0.06))
                            )
                    }
                }
                .padding(.top, DS.Spacing.xs)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(DS.Spacing.lg)
        .glassCard()
    }

    @ViewBuilder
    private var progressRow: some View {
        let progress = store.getProgress(for: work.id)
        if progress.completed {
            Text("読了")
                .font(DS.Fonts.caption())
                .foregroundColor(DS.Colors.accentPeach)
                .padding(.top, 2)
        } else if progress.currentIndex > 0 {
            Text("続き \(progress.currentIndex)/\(work.segments.count)")
                .font(DS.Fonts.caption())
                .foregroundColor(DS.Colors.accentLavender)
                .padding(.top, 2)
        }
    }
}

#Preview {
    WorkCard(work: WorksData.all[0])
        .padding()
        .background(DS.Colors.bgPrimary)
}
