import SwiftUI

struct PremiumView: View {
    @Environment(\.dismiss) private var dismiss

    private let features: [(icon: String, title: String, desc: String)] = [
        ("📚", "全作品アクセス", "収録6作品をすべて読めます"),
        ("💬", "バイブス解説", "原文・現代語・エモの3つの読みかた"),
        ("📊", "感情メーター", "各シーンの感情の空気を可視化"),
        ("🖋️", "文豪プロフィール", "太宰・芥川・漱石・賢治の紹介"),
        ("🔖", "ことば帳", "心に残った一文を端末に保存"),
        ("❤️", "お気に入り", "また読みたい作品をすぐ開けます"),
    ]

    var body: some View {
        ZStack {
            DS.AtmosphereBackground()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    backButton
                    titleSection
                    featuresGrid
                    noteSection
                    linksSection
                }
            }
        }
        .navigationBarHidden(true)
    }

    private var backButton: some View {
        HStack {
            Button(action: { dismiss() }) {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                    Text("戻る")
                }
                .font(DS.Fonts.body(14, weight: .medium))
                .foregroundColor(DS.Colors.textSecondary)
            }
            Spacer()
        }
        .padding(.horizontal, DS.Spacing.xl)
        .padding(.top, DS.Spacing.md)
        .padding(.bottom, DS.Spacing.lg)
    }

    private var titleSection: some View {
        VStack(spacing: DS.Spacing.md) {
            Text("よむエモ v1.0")
                .font(DS.Fonts.small().weight(.medium))
                .foregroundColor(DS.Colors.accentPeach)
                .padding(.horizontal, DS.Spacing.lg)
                .padding(.vertical, 6)
                .background(
                    Capsule().fill(DS.Colors.accentWarm.opacity(0.12))
                )

            VStack(spacing: DS.Spacing.xs) {
                Text("すべての文学体験を")
                    .font(DS.Fonts.serifBold(26))
                    .foregroundColor(DS.Colors.textPrimary)

                Text("無料で読めます")
                    .font(DS.Fonts.serifBold(26))
                    .foregroundStyle(DS.Gradients.brandTitle)
            }

            Text("アカウント登録は不要です。読書の記録は端末の中にだけ保存されます。ホーム画面にはバナー広告が表示されます。")
                .font(DS.Fonts.body(14))
                .foregroundColor(DS.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, DS.Spacing.xl)
        }
        .padding(.bottom, DS.Spacing.xxxl)
    }

    private var featuresGrid: some View {
        LazyVGrid(columns: [
            GridItem(.flexible(), spacing: DS.Spacing.md),
            GridItem(.flexible(), spacing: DS.Spacing.md),
        ], spacing: DS.Spacing.md) {
            ForEach(Array(features.enumerated()), id: \.offset) { _, feature in
                VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                    Text(feature.icon)
                        .font(.system(size: 28))

                    Text(feature.title)
                        .font(DS.Fonts.body(14, weight: .medium))
                        .foregroundColor(DS.Colors.textPrimary)

                    Text(feature.desc)
                        .font(DS.Fonts.caption())
                        .foregroundColor(DS.Colors.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(DS.Spacing.lg)
                .glassCard()
            }
        }
        .padding(.horizontal, DS.Spacing.xl)
        .padding(.bottom, DS.Spacing.xxl)
    }

    private var noteSection: some View {
        VStack(spacing: DS.Spacing.sm) {
            Text("収録作品は青空文庫の著作権切れ作品です")
                .font(DS.Fonts.body(14, weight: .medium))
                .foregroundColor(DS.Colors.textPrimary)
            Text("人間失格、羅生門、走れメロス、蜘蛛の糸、こころ、銀河鉄道の夜")
                .font(DS.Fonts.body(13))
                .foregroundColor(DS.Colors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(DS.Spacing.xxl)
        .glassCard()
        .padding(.horizontal, DS.Spacing.xl)
        .padding(.bottom, DS.Spacing.xl)
    }

    private var linksSection: some View {
        VStack(spacing: DS.Spacing.md) {
            Link(destination: AppLinks.support) {
                Text("サポートページを開く")
                    .font(DS.Fonts.body(15, weight: .medium))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(Capsule().fill(DS.Colors.accentIndigo))
            }

            Link(destination: AppLinks.privacy) {
                Text("プライバシーポリシー")
                    .font(DS.Fonts.body(14))
                    .foregroundColor(DS.Colors.textSecondary)
            }
        }
        .padding(.horizontal, DS.Spacing.xl)
        .padding(.bottom, 40)
    }
}

#Preview {
    NavigationStack {
        PremiumView()
    }
}
