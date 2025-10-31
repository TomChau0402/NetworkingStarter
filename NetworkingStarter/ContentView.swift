//
//  ContentView.swift
//  NetworkingStarter
//
import SwiftUI

struct ContentView: View {
    // This says "I want to use MyViewModel and watch for changes"
    @StateObject private var vm = PostsViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                Picker ("User Filter", selection: $vm.selectedUserID) {
                    Text("All").tag(Int?.none)
                    ForEach(1..<6) {id in
                        Text("User \(id)").tag(Int?(id))
                    }
                }
                .pickerStyle(.segmented)
                .padding(10)
                .onChange(of: vm.selectedUserID) { oldValue, newValue in
                    Task { await vm.load() }
                    
                }
                List {
                    ForEach(vm.posts) { post in
                        Text(post.title)
                    }
                }
            }
            .navigationTitle("Networking Starter")
        }
        .task {
            await vm.load()
        }
    }
}
        
