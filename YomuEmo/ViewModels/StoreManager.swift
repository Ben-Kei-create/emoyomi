import Foundation

struct ReadingProgress: Codable {
    let workId: String
    var currentIndex: Int
    var completed: Bool
}

@Observable
final class StoreManager {
    static let shared = StoreManager()

    private let progressKey = "emoyomi_progress"
    private let favoritesKey = "emoyomi_favorites"
    private let quotesKey = "emoyomi_quotes"
    private let pollVotesKey = "emoyomi_poll_votes"
    private let pollAnswersKey = "emoyomi_poll_answers"
    private let achievementsKey = "emoyomi_achievements"
    private let streakKey = "emoyomi_streak"
    private let onboardingKey = "emoyomi_onboarding_done"
    private let lastDiagnosisKey = "emoyomi_last_diagnosis_work"

    var favorites: [String] = []
    var savedQuotes: [SavedQuote] = []
    var unlockedAchievementIds: [String] = []
    var streak: ReadingStreak = ReadingStreak()
    var hasCompletedOnboarding: Bool = false
    var lastDiagnosisWorkId: String?
    var progressRevision: Int = 0

    var isPremium: Bool { true }

    private init() {
        load()
    }

    private func load() {
        favorites = UserDefaults.standard.stringArray(forKey: favoritesKey) ?? []
        unlockedAchievementIds = UserDefaults.standard.stringArray(forKey: achievementsKey) ?? []
        hasCompletedOnboarding = UserDefaults.standard.bool(forKey: onboardingKey)
        lastDiagnosisWorkId = UserDefaults.standard.string(forKey: lastDiagnosisKey)

        if let data = UserDefaults.standard.data(forKey: quotesKey),
           let quotes = try? JSONDecoder().decode([SavedQuote].self, from: data) {
            savedQuotes = quotes
        }

        if let data = UserDefaults.standard.data(forKey: streakKey),
           let stored = try? JSONDecoder().decode(ReadingStreak.self, from: data) {
            streak = stored
        }
    }

    func completeOnboarding() {
        hasCompletedOnboarding = true
        UserDefaults.standard.set(true, forKey: onboardingKey)
    }

    func saveLastDiagnosis(workId: String) {
        lastDiagnosisWorkId = workId
        UserDefaults.standard.set(workId, forKey: lastDiagnosisKey)
    }

    // MARK: - Favorites

    func toggleFavorite(_ workId: String) {
        if favorites.contains(workId) {
            favorites.removeAll { $0 == workId }
        } else {
            favorites.append(workId)
        }
        UserDefaults.standard.set(favorites, forKey: favoritesKey)
    }

    func isFavorite(_ workId: String) -> Bool {
        favorites.contains(workId)
    }

    var favoriteWorks: [Work] {
        WorksData.all.filter { favorites.contains($0.id) }
    }

    // MARK: - Reading Progress

    func getProgress(for workId: String) -> ReadingProgress {
        _ = progressRevision
        guard let data = UserDefaults.standard.data(forKey: "\(progressKey)_\(workId)"),
              let progress = try? JSONDecoder().decode(ReadingProgress.self, from: data)
        else {
            return ReadingProgress(workId: workId, currentIndex: 0, completed: false)
        }
        return progress
    }

    func saveProgress(_ progress: ReadingProgress) {
        if let data = try? JSONEncoder().encode(progress) {
            UserDefaults.standard.set(data, forKey: "\(progressKey)_\(progress.workId)")
            progressRevision += 1
        }
    }

    // MARK: - Saved Quotes

    func saveQuote(_ quote: SavedQuote) {
        guard !savedQuotes.contains(where: { $0.text == quote.text && $0.workId == quote.workId }) else { return }
        savedQuotes.insert(quote, at: 0)
        persistQuotes()
    }

    func removeQuote(_ quote: SavedQuote) {
        savedQuotes.removeAll { $0.id == quote.id }
        persistQuotes()
    }

    func randomQuote() -> SavedQuote? {
        savedQuotes.randomElement()
    }

    private func persistQuotes() {
        if let data = try? JSONEncoder().encode(savedQuotes) {
            UserDefaults.standard.set(data, forKey: quotesKey)
        }
    }

    // MARK: - Polls

    func hasVoted(pollId: String) -> Bool {
        pollAnswer(for: pollId) != nil
    }

    func pollAnswer(for pollId: String) -> String? {
        let answers = UserDefaults.standard.dictionary(forKey: pollAnswersKey) as? [String: String] ?? [:]
        return answers[pollId]
    }

    func recordVote(pollId: String, optionId: String) {
        var answers = UserDefaults.standard.dictionary(forKey: pollAnswersKey) as? [String: String] ?? [:]
        answers[pollId] = optionId
        UserDefaults.standard.set(answers, forKey: pollAnswersKey)

        var votes = UserDefaults.standard.stringArray(forKey: pollVotesKey) ?? []
        if !votes.contains(pollId) {
            votes.append(pollId)
            UserDefaults.standard.set(votes, forKey: pollVotesKey)
        }
        progressRevision += 1
    }

    // MARK: - Reading Stats

    var completedWorkCount: Int {
        _ = progressRevision
        return WorksData.all.filter { getProgress(for: $0.id).completed }.count
    }

    var completedAuthorCount: Int {
        _ = progressRevision
        let completedWorkIds = Set(WorksData.all.filter { getProgress(for: $0.id).completed }.map(\.authorId))
        return completedWorkIds.count
    }

    var currentlyReading: [Work] {
        _ = progressRevision
        return WorksData.all.filter { work in
            let progress = getProgress(for: work.id)
            return progress.currentIndex > 0 && !progress.completed
        }
    }

    func allWorksCompleted(by authorId: String) -> Bool {
        let authorWorks = WorksData.all.filter { $0.authorId == authorId }
        return !authorWorks.isEmpty && authorWorks.allSatisfy { getProgress(for: $0.id).completed }
    }

    // MARK: - Achievements

    func isAchievementUnlocked(_ id: String) -> Bool {
        unlockedAchievementIds.contains(id)
    }

    @discardableResult
    func unlockAchievement(_ id: String) -> Bool {
        guard !isAchievementUnlocked(id) else { return false }
        unlockedAchievementIds.append(id)
        UserDefaults.standard.set(unlockedAchievementIds, forKey: achievementsKey)
        return true
    }

    @discardableResult
    func checkAchievements() -> [Achievement] {
        var newlyUnlocked: [Achievement] = []

        let checks: [(String, Bool)] = [
            ("first-complete", completedWorkCount >= 1),
            ("three-complete", completedWorkCount >= 3),
            ("all-complete", completedWorkCount >= WorksData.all.count),
            ("first-quote", savedQuotes.count >= 1),
            ("ten-quotes", savedQuotes.count >= 10),
            ("twentyfive-quotes", savedQuotes.count >= 25),
            ("streak-3", streak.longestStreak >= 3),
            ("streak-7", streak.longestStreak >= 7),
            ("streak-30", streak.longestStreak >= 30),
            ("author-dazai", allWorksCompleted(by: "dazai")),
            ("author-akutagawa", allWorksCompleted(by: "akutagawa")),
            ("author-natsume", allWorksCompleted(by: "natsume")),
            ("author-miyazawa", allWorksCompleted(by: "miyazawa")),
        ]

        for (id, condition) in checks {
            if condition && unlockAchievement(id) {
                if let achievement = AchievementsData.find(by: id) {
                    newlyUnlocked.append(achievement)
                }
            }
        }

        return newlyUnlocked
    }

    // MARK: - Reading Streak

    func recordDailyReading() {
        var s = streak
        s.recordReading()
        streak = s
        if let data = try? JSONEncoder().encode(s) {
            UserDefaults.standard.set(data, forKey: streakKey)
        }
    }
}
