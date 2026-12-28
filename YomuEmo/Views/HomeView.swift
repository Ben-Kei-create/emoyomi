import SwiftUI

struct HomeView: View {
    @Binding var selectedTab: Int
    @State private var selectedTag: EmotionTag?
    @State private var store = StoreManager.shared

    init(selectedTab: Binding<Int> = .constant(0)) {
        self._selectedTab = selectedTab
    }

    private var filteredWorks: [Work] {
        if let tag = selectedTag {
            return WorksData.works(withTag: tag)
        }
        return WorksData.all
    }

    private let displayTags: [EmotionTag] = EmotionTag.displayOrder

    var body: some View {
        ZStack(alignment: .bottom) {
            DS.AtmosphereBackground()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    headerSection
                    continueSection
                    streakBanner
                    diagnosisCard
                    emotionTagsSection
                    worksSection
                    authorsSection
                    Color.clear.frame(height: 72)
                }
            }

            BannerAdView(adUnitID: "ca-app-pub-4859622277330192/4982982838")
                .frame(height: 50)
                .frame(maxWidth: .infinity)
                .background(DS.Colors.bgPrimary.opacity(0.92))
        }
        .navigationBarHidden(true)
    }

    private var headerSection: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                Text("よむエモ")
                    .font(DS.Fonts.serifBold(28))
                    .foregroundStyle(DS.Gradients.brandTitle)
                Text("今日はどんな気分？")
                    .font(DS.Fonts.body(15))
                    .foregroundColor(DS.Colors.textSecondary)
            }
            Spacer()
        }
        .padding(.horizontal, DS.Spacing.xl)
        .padding(.top, DS.Spacing.lg)
        .padding(.bottom, DS.Spacing.xl)
    }

    private var continueSection: some View {
        Group {
            if let work = store.currentlyReading.first {
                NavigationLink(destination: ReadingView(work: work)) {
                    HStack(spacing: DS.Spacing.md) {
                        Text(work.coverEmoji)
                            .font(.system(size: 28))
                        VStack(alignment: .leading, spacing: 4) {
                            Text("続きから読む")
                                .font(DS.Fonts.caption())
                                .foregroundColor(DS.Colors.accentPeach)
                            Text(work.title)
                                .font(DS.Fonts.body(16, weight: .semibold))
                                .foregroundColor(DS.Colors.textPrimary)
                            let progress = store.getProgress(for: work.id)
                            Text("\(progress.currentIndex)/\(work.segments.count)  ·  \(work.authorName)")
                                .font(DS.Fonts.caption())
                                .foregroundColor(DS.Colors.textSecondary)
                        }
                        Spacer()
                        Image(systemName: "arrow.right")
                            .foregroundColor(DS.Colors.accentLavender)
                    }
                    .padding(DS.Spacing.lg)
                    .glassCardHighlight(DS.Colors.accentPeach)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, DS.Spacing.xl)
                .padding(.bottom, DS.Spacing.xl)
            }
        }
    }

    private var streakBanner: some View {
        Group {
            let streak = store.streak
            if streak.streakAlive && streak.currentStreak > 0 {
                HStack(spacing: DS.Spacing.md) {
                    Text(streak.currentStreak >= 3 ? "🔥" : "📖")
                        .font(.system(size: 20))

                    VStack(alignment: .leading, spacing: 2) {
                        Text("\(streak.currentStreak)日連続読書中")
                            .font(DS.Fonts.body(14, weight: .medium))
                            .foregroundColor(DS.Colors.textPrimary)
                        Text(streak.isActiveToday ? "今日の読書は記録済みです" : "今日も読んでストリークを伸ばそう")
                            .font(DS.Fonts.caption())
                            .foregroundColor(DS.Colors.textSecondary)
                    }

                    Spacer()
                }
                .padding(DS.Spacing.lg)
                .glassCardHighlight(streak.currentStreak >= 7 ? DS.Colors.accentWarm : DS.Colors.accentIndigo)
                .padding(.horizontal, DS.Spacing.xl)
                .padding(.bottom, DS.Spacing.xl)
            }
        }
    }

    private var diagnosisCard: some View {
        NavigationLink(destination: EmotionDiagnosisView()) {
            HStack(spacing: DS.Spacing.lg) {
                VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                    Text("今日の気分から選ぶ")
                        .font(DS.Fonts.body(16, weight: .semibold))
                        .foregroundColor(DS.Colors.textPaper)

                    Text("3つの質問で、あなたにぴったりの\n文学作品を見つけます")
                        .font(DS.Fonts.body(13))
                        .foregroundColor(DS.Colors.textPaper.opacity(0.72))
                        .lineSpacing(2)
                }

                Spacer()

                Image(systemName: "sparkles")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(DS.Colors.textPaper.opacity(0.7))
            }
            .padding(DS.Spacing.xl)
            .background(
                RoundedRectangle(cornerRadius: DS.Radius.lg, style: .continuous)
                    .fill(DS.Gradients.diagnosisCard)
                    .shadow(color: DS.Colors.softPink.opacity(0.28), radius: 12, y: 4)
            )
        }
        .buttonStyle(.plain)
        .padding(.horizontal, DS.Spacing.xl)
        .padding(.bottom, DS.Spacing.xxl)
    }

    private var emotionTagsSection: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.md) {
            Text("感情から選ぶ")
                .sectionHeader()
                .padding(.horizontal, DS.Spacing.xl)

            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: DS.Spacing.sm) {
                    ForEach(displayTags) { tag in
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
        }
        .padding(.bottom, 28)
    }

    private var worksSection: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.md) {
            Text(selectedTag.map { "「\($0.rawValue)」の作品" } ?? "すべての作品")
                .sectionHeader()
                .padding(.horizontal, DS.Spacing.xl)

            if filteredWorks.isEmpty {
                EmptyStateView(
                    emoji: "🌙",
                    title: "この感情の作品はまだありません",
                    message: "別の感情タグを選ぶか、すべての作品から探してみてください。",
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
        .padding(.bottom, 28)
    }

    private var authorsSection: some View {
        VStack(alignment: .leading, spacing: DS.Spacing.md) {
            Text("文豪たち")
                .sectionHeader()
                .padding(.horizontal, DS.Spacing.xl)

            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: DS.Spacing.md) {
                    ForEach(AuthorsData.all) { author in
                        NavigationLink(destination: AuthorProfileView(author: author)) {
                            authorCard(author)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, DS.Spacing.xl)
            }
        }
        .padding(.bottom, DS.Spacing.xxxl)
    }

    private func authorCard(_ author: Author) -> some View {
        VStack(alignment: .leading, spacing: DS.Spacing.sm) {
            Text(author.icon)
                .font(.system(size: 28))

            Text(author.name)
                .font(DS.Fonts.body(14, weight: .medium))
                .foregroundColor(DS.Colors.textPrimary)

            Text(author.bio)
                .font(DS.Fonts.caption())
                .foregroundColor(DS.Colors.textSecondary)
                .lineLimit(2)
        }
        .frame(width: 158, alignment: .leading)
        .padding(DS.Spacing.lg)
        .glassCard()
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
