import Foundation

struct UserProfile: Codable, Equatable {
    let name: String
    let initials: String
    let notificationCount: Int
    let currency: String
}
