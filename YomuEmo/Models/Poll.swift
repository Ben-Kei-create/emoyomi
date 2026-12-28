import Foundation

struct PollOption: Identifiable, Hashable {
    let id: String
    let text: String
}

struct Poll: Identifiable, Hashable {
    let id: String
    let question: String
    let options: [PollOption]
}
