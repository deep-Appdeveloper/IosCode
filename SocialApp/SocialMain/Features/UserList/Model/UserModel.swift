//
//  UserModel.swift
//  SocialApp
//
//  Created by deepak saini on 02/12/25.
//
import Combine
import SwiftUI



struct UserModel : Identifiable, Codable, Hashable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let avatarURL: URL?
}
