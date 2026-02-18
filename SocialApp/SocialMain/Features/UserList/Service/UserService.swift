//
//  UserService.swift
//  SocialApp
//
//  Created by deepak saini on 03/12/25.
//
import Foundation

// MARK: - Service (network layer / repository)
protocol UserServiceProtocol {
    func fetchUsers() async throws -> [UserModel]
}

final class UserService: UserServiceProtocol {
    func fetchUsers() async throws -> [UserModel] {
        // Simulate network latency
        try await Task.sleep(nanoseconds: 600_000_000)
        return [
            UserModel(id: 1, name: "Alice Johnson", username: "alice", email: "alice@example.com", avatarURL: URL(string: "https://i.pravatar.cc/150?img=1")),
            UserModel(id: 2, name: "Bob Kumar", username: "bob", email: "bob@example.com", avatarURL: URL(string: "https://i.pravatar.cc/150?img=2")),
            UserModel(id: 3, name: "Cecilia Rao", username: "cecilia", email: "cecilia@example.com", avatarURL: URL(string: "https://i.pravatar.cc/150?img=3")),
            UserModel(id: 4, name: "Dev Singh", username: "dev", email: "dev@example.com", avatarURL: URL(string: "https://i.pravatar.cc/150?img=4")),
        ]
    }
}
