import SwiftUI

struct WelcomeView: View {
    @State private var store = StoreManager.shared
    @State private var page = 0
    @State private var showContent = false

    private let pages: [(emoji: String, title: String, body: String)] = [
        ("📖", "よむエモ", "100年前の感情を、いまの気分で読む。"),
        ("🌙", "感情から選ぶ", "孤独、不安、希望。いまの気持ちに近い作品から入れます。"),
        ("✨", "ことばを残す", "心に残った一文は、ことば帳にそっと保存できます。"),
    ]

    var body: some View {
        ZStack {
            DS.AtmosphereBackground()

            VStack(spacing: 0) {
                Spacer()

                Text(pages[page].emoji)
                    .font(.system(size: 68))
                    .padding(.bottom, DS.Spacing.xxl)
                    .id(page)
                    .transition(.scale.combined(with: .opacity))

                Text(pages[page].title)
                    .font(DS.Fonts.serifBold(page == 0 ? 46 : 32))
                    .foregroundStyle(page == 0 ? AnyShapeStyle(DS.Gradients.brandTitle) : AnyShapeStyle(DS.Colors.textPrimary))
                    .padding(.bottom, DS.Spacing.md)
                    .id("title-\(page)")

                Text(pages[page].body)
                    .font(DS.Fonts.body(17, weight: .light))
                    .foregroundColor(DS.Colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 36)
                    .padding(.bottom, DS.Spacing.sm)

                if page == 0 {
                    Text("純文学 × タップ読書 × バイブス解説")
                        .font(DS.Fonts.body(13))
                        .foregroundColor(DS.Colors.textSecondary.opacity(0.75))
                        .padding(.bottom, 36)
                } else {
                    Color.clear.frame(height: 36)
                }

                pageDots
                    .padding(.bottom, DS.Spacing.xxl)

                Button(action: advance) {
                    Text(page == pages.count - 1 ? "はじめる" : "つぎへ")
                        .font(DS.Fonts.body(18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 220, height: 56)
                        .background(
                            Capsule()
                                .fill(DS.Colors.accentIndigo)
                                .shadow(color: DS.Colors.glowIndigo, radius: 20, y: 6)
                        )
                }
                .accessibilityLabel(page == pages.count - 1 ? "はじめる" : "つぎへ")

                if page < pages.count - 1 {
                    Button("スキップ") {
                        finish()
                    }
                    .font(DS.Fonts.body(14))
                    .foregroundColor(DS.Colors.textSecondary)
                    .padding(.top, DS.Spacing.lg)
                }

                Spacer()

                HStack(spacing: DS.Spacing.xl) {
                    ForEach(["太宰治", "芥川龍之介", "夏目漱石", "宮沢賢治"], id: \.self) { name in
                        Text(name)
                            .font(DS.Fonts.body(11))
                            .foregroundColor(DS.Colors.textSecondary.opacity(0.55))
                    }
                }
                .padding(.bottom, 40)
            }
            .opacity(showContent ? 1 : 0)
            .offset(y: showContent ? 0 : 18)
        }
        .onAppear {
            withAnimation(DS.Motion.gentle) {
                showContent = true
            }
        }
    }

    private var pageDots: some View {
        HStack(spacing: 8) {
            ForEach(0..<pages.count, id: \.self) { index in
                Capsule()
                    .fill(index == page ? DS.Colors.accentLavender : DS.Colors.bgCard)
                    .frame(width: index == page ? 22 : 8, height: 8)
            }
        }
        .animation(DS.Motion.snappy, value: page)
    }

    private func advance() {
        Haptics.light()
        if page < pages.count - 1 {
            withAnimation(DS.Motion.spring) {
                page += 1
            }
        } else {
            finish()
        }
    }

    private func finish() {
        Haptics.success()
        withAnimation(DS.Motion.gentle) {
            store.completeOnboarding()
        }
    }
}

#Preview {
    WelcomeView()
}
