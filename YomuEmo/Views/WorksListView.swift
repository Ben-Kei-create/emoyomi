import SwiftUI

struct WorksListView: View {
    @State private var selectedTag: EmotionTag?
    @State private var store = StoreManager.shared

    private var filteredWorks: [Work] {
        if let tag = selectedTag {
            return WorksData.works(withTag: tag)
        }
        return WorksData.all
    }

    private let allTags: [EmotionTag] = EmotionTag.displayOrder

    var body: some View {
        ZStack {
            DS.AtmosphereBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    headerSection
                    if !store.favoriteWorks.isEmpty {
                        favoritesSection
                    }
                    filterSection
                    worksSection
                }
            }
        }
        .navigationBarHidden(true)
    }

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.sm) {
            Text("作品一覧")
                .font(DS.Fonts.serifBold(28))
                .foregroundColor(DS.Colors.textPrimary)
            Text("青空文庫の名作を、短い区切りで読めます")
                .font(DS.Fonts.body(14))
                .foregroundColor(DS.Colors.textSecondary)
        }
        .padding(.horizontal, DS.Spacing.xl)
        .padding(.top, DS.Spacing.lg)
        .padding(.bottom, DS.Spacing.xl)
    }

    private var favoritesSection: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.md) {
            Text("お気に入り")
                .sectionHeader()
                .padding(.horizontal, DS.Spacing.xl)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: DS.Spacing.md) {
                    ForEach(store.favoriteWorks) { work in
                        NavigationLink(destination: ReadingView(work: work)) {
                            VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                                Text(work.coverEmoji)
                                    .font(.system(size: 28))
                                Text(work.title)
                                    .font(DS.Fonts.body(14, weight: .medium))
                                    .foregroundColor(DS.Colors.textPrimary)
                                Text(work.authorName)
                                    .font(DS.Fonts.caption())
                                    .foregroundColor(DS.Colors.textSecondary)
                            }
                            .frame(width: 132, alignment: .leading)
                            .padding(DS.Spacing.lg)
                            .glassCardHighlight(DS.Colors.accentPink)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, DS.Spacing.xl)
            }
        }
        .padding(.bottom, DS.Spacing.xl)
    }

    private var filterSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: DS.Spacing.sm) {
                Button(action: {
                    Haptics.selection()
                    withAnimation(DS.Motion.snappy) { selectedTag = nil }
                }) {
                    Text("すべて")
                        .font(DS.Fonts.small())
                        .foregroundColor(selectedTag == nil ? .white : DS.Colors.textSecondary)
                        .padding(.horizontal, DS.Spacing.md)
                        .padding(.vertical, DS.Spacing.sm)
                        .background(
                            Capsule().fill(
                                selectedTag == nil
                                    ? DS.Colors.accentIndigo
                                    : DS.Colors.bgCard.opacity(0.7)
                            )
                        )
                        .overlay(
                            Capsule().strokeBorder(
                                selectedTag == nil ? Color.clear : DS.Colors.borderSubtle,
                                lineWidth: 1
                            )
                        )
                }

                ForEach(allTags) { tag in
                    EmotionTagButton(
                        tag: tag,
                        isSelected: selectedTag == tag,
                        action: {
                            Haptics.selection()
                            withAnimation(DS.Motion.snappy) {
                                selectedTag = selectedTag == tag ? nil : tag
                            }
                        }
                    )
                }
            }
            .padding(.horizontal, DS.Spacing.xl)
        }
        .padding(.bottom, DS.Spacing.xl)
    }

    private var worksSection: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.md) {
            Text("\(filteredWorks.count)作品")
                .font(DS.Fonts.small())
                .foregroundColor(DS.Colors.textSecondary)
                .padding(.horizontal, DS.Spacing.xl)

            if filteredWorks.isEmpty {
                EmptyStateView(
                    emoji: "📚",
                    title: "該当する作品がありません",
                    message: "別の感情を選ぶと、ほかの名作が見つかります。",
                    actionTitle: "すべて表示",
                    action: { selectedTag = nil }
                )
            } else {
                LazyVStack(spacing: DS.Spacing.md) {
                    ForEach(filteredWorks) { work in
                        NavigationLink(destination: ReadingView(work: work)) {
                            WorkCard(work: work)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, DS.Spacing.xl)
            }
        }
        .padding(.bottom, DS.Spacing.xxxl)
    }
}

#Preview {
    NavigationStack {
        WorksListView()
    }
}
