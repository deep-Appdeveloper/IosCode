import Foundation
import SwiftUI
import Combine
//
//enum AppRoute: Hashable {
//    case login
//    case home
//    case details(itemID: Int)
//    case settings
//}
//
//class NavigationRouter: ObservableObject {
//    @Published var path: [AppRoute] = []
//    
//    func push(_ route: AppRoute) {
//        path.append(route)
//    }
//    
//    func pop() {
//        _ = path.popLast()
//    }
//    
//    func popToRoot() {
//        path.removeAll()
//    }
//}

protocol NavigationDestination:Hashable,Codable,Equatable {
    associatedtype Destination: View
    var title: String { get }
    @ViewBuilder
    var destinationView:Destination { get }
}

final class Router<Destination: NavigationDestination>:ObservableObject {
    @Published var navPath:[Destination] = []
    @Published var root : RootFlow = .AuthRoot
    
    func navigate(to destination:Destination) {
            navPath.append(destination)
    }
    
    func navigateBack() {
        guard !navPath.isEmpty else { return }
        navPath.removeLast()
    }
    
    func navigateRoot() {
        navPath.removeLast(navPath.count)
    }
    func navigateToDestination(){
        navPath.removeLast(navPath.count-1)
    }
    
    func setNewRoot(_ root: RootFlow, with destination: Destination){
        self.root = root
      //  navPath = [destination]
        navigateRoot()
        
        
    }
    

    enum RootFlow {
        case AuthRoot
        case HomeRoute
        case DashboardRoot
    }
}

