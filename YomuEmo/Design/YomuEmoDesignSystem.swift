import SwiftUI
import UIKit

enum DS {

    // MARK: - Colors

    enum Colors {
        static let bgPrimary = Color(hex: "0C0A14")
        static let bgSecondary = Color(hex: "161222")
        static let bgCard = Color(hex: "1E1830")
        static let bgPaper = Color(hex: "F6F0E6")
        static let bgPaperEnd = Color(hex: "EDE4D4")

        static let textPrimary = Color(hex: "F3EEE6")
        static let textSecondary = Color(hex: "B7B1C4")
        static let textPaper = Color(hex: "2C1810")

        static let accentIndigo = Color(hex: "8B7CFF")
        static let accentNeon = Color(hex: "B7A8FF")
        static let accentWarm = Color(hex: "F0B27A")
        static let accentPink = Color(hex: "F0A0C0")
        static let accentLavender = Color(hex: "C9B6FF")
        static let accentPeach = Color(hex: "F3C1A8")

        static let borderSubtle = Color.white.opacity(0.10)
        static let glowIndigo = Color(hex: "8B7CFF").opacity(0.28)
        static let glowPeach = Color(hex: "F3C1A8").opacity(0.22)

        static let paperCream = Color(hex: "FFF8F0")
        static let warmIvory = Color(hex: "FDF6EC")
        static let softPink = Color(hex: "FFD6E0")
        static let popYellow = Color(hex: "FFE66D")
        static let skyBlue = Color(hex: "A0D2DB")
        static let mintGreen = Color(hex: "B5EAD7")
        static let lavender = Color(hex: "C7CEEA")
    }

    // MARK: - Gradients

    enum Gradients {
        static let brandTitle = LinearGradient(
            colors: [Colors.accentLavender, Colors.accentPink, Colors.accentPeach],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )

        static let progressBar = LinearGradient(
            colors: [Colors.accentIndigo, Colors.accentLavender, Colors.accentPink],
            startPoint: .leading,
            endPoint: .trailing
        )

        static let paperCard = LinearGradient(
            colors: [Colors.bgPaper.opacity(0.98), Colors.bgPaperEnd.opacity(0.94)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )

        static let stickyNote = LinearGradient(
            colors: [Colors.popYellow.opacity(0.96), Color(hex: "F6D98A")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )

        static let diagnosisCard = LinearGradient(
            colors: [Color(hex: "F6D5E4"), Color(hex: "D9D0F5")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )

        static let xpBar = LinearGradient(
            colors: [Colors.accentWarm, Color(hex: "f97316"), Colors.accentPink],
            startPoint: .leading,
            endPoint: .trailing
        )

        static let streakFire = LinearGradient(
            colors: [Color(hex: "f97316"), Color(hex: "ef4444")],
            startPoint: .top,
            endPoint: .bottom
        )

        static let emotionBook = LinearGradient(
            colors: [Colors.accentLavender.opacity(0.85), Colors.accentPink.opacity(0.65)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )

        static let levelBadge = LinearGradient(
            colors: [Colors.accentWarm, Color(hex: "fbbf24")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )

        static let duskAtmosphere = LinearGradient(
            colors: [
                Color(hex: "1A1230"),
                Colors.bgPrimary,
                Color(hex: "1A1020")
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    // MARK: - Typography

    enum Fonts {
        static func serif(_ size: CGFloat) -> Font {
            .custom("HiraginoMincho-W3", size: size)
        }

        static func serifBold(_ size: CGFloat) -> Font {
            .custom("HiraginoMincho-W6", size: size)
        }

        static func body(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
            .system(size: size, weight: weight, design: .default)
        }

        static func caption() -> Font {
            .system(size: 11, weight: .medium)
        }

        static func label() -> Font {
            .system(size: 12, weight: .semibold)
        }

        static func small() -> Font {
            .system(size: 13)
        }
    }

    // MARK: - Spacing

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 20
        static let xxl: CGFloat = 24
        static let xxxl: CGFloat = 32
    }

    // MARK: - Radius

    enum Radius {
        static let sm: CGFloat = 10
        static let md: CGFloat = 14
        static let lg: CGFloat = 18
        static let xl: CGFloat = 22
    }

    // MARK: - Motion

    enum Motion {
        static let spring = Animation.spring(response: 0.42, dampingFraction: 0.82)
        static let snappy = Animation.spring(response: 0.32, dampingFraction: 0.78)
        static let gentle = Animation.spring(response: 0.55, dampingFraction: 0.88)
        static let fade = Animation.easeInOut(duration: 0.28)
    }

    // MARK: - View Modifiers

    struct GlassCard: ViewModifier {
        var cornerRadius: CGFloat = Radius.lg

        func body(content: Content) -> some View {
            content
                .background(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(Colors.bgCard.opacity(0.72))
                        .overlay(
                            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                                .strokeBorder(Colors.borderSubtle, lineWidth: 1)
                        )
                        .shadow(color: .black.opacity(0.22), radius: 12, y: 6)
                )
        }
    }

    struct GlassCardHighlight: ViewModifier {
        let highlightColor: Color
        var cornerRadius: CGFloat = Radius.md

        func body(content: Content) -> some View {
            content
                .background(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(Colors.bgCard.opacity(0.72))
                        .overlay(
                            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                                .strokeBorder(highlightColor.opacity(0.35), lineWidth: 1)
                        )
                )
        }
    }

    struct SectionHeader: ViewModifier {
        func body(content: Content) -> some View {
            content
                .font(Fonts.label())
                .foregroundColor(Colors.textSecondary)
                .tracking(1.2)
        }
    }

    struct AtmosphereBackground: View {
        var body: some View {
            ZStack {
                DS.Gradients.duskAtmosphere.ignoresSafeArea()

                Circle()
                    .fill(DS.Colors.accentIndigo.opacity(0.16))
                    .frame(width: 280, height: 280)
                    .blur(radius: 70)
                    .offset(x: -110, y: -220)

                Circle()
                    .fill(DS.Colors.accentPink.opacity(0.12))
                    .frame(width: 220, height: 220)
                    .blur(radius: 64)
                    .offset(x: 130, y: 80)

                Circle()
                    .fill(DS.Colors.accentPeach.opacity(0.10))
                    .frame(width: 180, height: 180)
                    .blur(radius: 50)
                    .offset(x: 40, y: 280)
            }
        }
    }
}

// MARK: - View Extensions

extension View {
    func glassCard(cornerRadius: CGFloat = DS.Radius.lg) -> some View {
        modifier(DS.GlassCard(cornerRadius: cornerRadius))
    }

    func glassCardHighlight(_ color: Color, cornerRadius: CGFloat = DS.Radius.md) -> some View {
        modifier(DS.GlassCardHighlight(highlightColor: color, cornerRadius: cornerRadius))
    }

    func sectionHeader() -> some View {
        modifier(DS.SectionHeader())
    }

    func atmosphereBackground() -> some View {
        background(DS.AtmosphereBackground())
    }
}

// MARK: - Color hex init

extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        self.init(
            red: Double((rgb >> 16) & 0xFF) / 255.0,
            green: Double((rgb >> 8) & 0xFF) / 255.0,
            blue: Double(rgb & 0xFF) / 255.0
        )
    }
}

enum AppLinks {
    static let support = URL(string: "https://givetex.org/apps/yomuemo/")!
    static let privacy = URL(string: "https://givetex.org/apps/yomuemo/privacy/")!
    static let contact = URL(string: "https://givetex.org/contact/")!
}
