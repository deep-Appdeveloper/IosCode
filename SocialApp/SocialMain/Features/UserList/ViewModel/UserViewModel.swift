//
//  UserViewModel.swift
//  SocialApp
//
//  Created by deepak saini on 02/12/25.
//
import Foundation
import Combine

// MARK: - ViewModel
@MainActor
final class UserViewModel: ObservableObject {
    @Published private(set) var users: [UserModel] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var searchText: String = ""

    private let service: UserServiceProtocol

    // Designated initializer (no default argument to avoid cross-actor default evaluation)
    init(service: UserServiceProtocol) {
        self.service = service
    }

    // Convenience initializer that creates the default service on the main actor
    convenience init() {
        self.init(service: UserService())
    }

    var filteredUsers: [UserModel] {
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return users }
        let q = trimmed.lowercased()
        return users.filter {
            $0.name.lowercased().contains(q)
            || $0.username.lowercased().contains(q)
            || $0.email.lowercased().contains(q)
        }
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        do {
            let fetched = try await service.fetchUsers()
            users = fetched
        } catch {
            errorMessage = "Failed to load users: \(error.localizedDescription)"
        }
        isLoading = false
    }

    func refresh() async {
        await load()
    }

    // Remove without relying on SwiftUI's remove(atOffsets:)
    func delete(at offsets: IndexSet) {
        // Remove indices in descending order to keep indices valid
        for index in offsets.sorted(by: >) {
            guard users.indices.contains(index) else { continue }
            users.remove(at: index)
        }
    }
}
