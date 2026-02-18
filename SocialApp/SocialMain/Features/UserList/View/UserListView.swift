//
//  UserList.swift
//  SocialApp
//
//  Created by deepak saini on 02/12/25.
//
import SwiftUI

struct UserListView: View {
    
    @StateObject private var vm: UserViewModel

    init(viewModel: UserViewModel = UserViewModel()) {
        _vm = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationView {
            Group {
                if vm.isLoading && vm.users.isEmpty {
                    VStack { ProgressView("Loading users...") }
                } else if let error = vm.errorMessage, vm.users.isEmpty {
                    VStack(spacing: 12) {
                        Text(error)
                        Button("Retry") {
                            Task { await vm.load() }
                        }
                    }
                } else {
                    List {
                        ForEach(vm.filteredUsers) { user in
                            NavigationLink(destination: UserDetailView(user: user)) {
                                UserRowView(user: user)
                            }
                        }
                        .onDelete(perform: vm.delete)
                    }
                    .listStyle(.insetGrouped)
                    .refreshable {
                        await vm.refresh()
                    }
                }
            }
            .navigationTitle("Users")
            .searchable(text: $vm.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search users")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { Task { await vm.load() } }) {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .onAppear {
                if vm.users.isEmpty {
                    Task { await vm.load() }
                }
            }
        }
    }
}

struct UserDetailView: View {
    let user: User

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let url = user.avatarURL {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable().scaledToFill()
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())
                    default:
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 120, height: 120)
                    }
                }
            }
            Text(user.name).font(.title)
            Text("@\(user.username)").foregroundColor(.secondary)
            Text(user.email)
            Spacer()
        }
        .padding()
        .navigationTitle(user.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Preview
struct UserListModule_Previews: PreviewProvider {
    static var previews: some View {
        UserListView(viewModel: UserListViewModel(service: MockUserService()))
    }
}
