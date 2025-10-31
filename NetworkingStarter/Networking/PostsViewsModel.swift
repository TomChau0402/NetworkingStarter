//
//  PostsViewsModel.swift
//  NetworkingStarter
//
import Foundation
import SwiftUI
import Combine

@MainActor
final class PostsViewModel: ObservableObject {
    @Published var posts: [Post] = []
    @Published var state: LoadState = .idle
    @Published var selectedUserID: Int? = nil
    
    enum LoadState: Equatable {
        case idle, loading, loaded, failed(NetError)
    }
    
    private let api = APIClient()
    
    func load() async {
        state = .loading
        do {
            let out = try await api.fetchPosts(userId: selectedUserID)
            self.posts = out
            self.state = .loaded
        } catch {
            self.state = .failed(mapError(error))
        }
            
        }
        
    }
    

