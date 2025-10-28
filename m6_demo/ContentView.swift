//
//  ContentView.swift
//  m6_demo
//
//  Created by Hussain Hassan on 10/27/25.
//

import SwiftUI

struct ContentView: View {
    @State private var appTeamUsers: [User] = []
    @State private var index: Int = 0
    
    var body: some View {
        VStack (spacing: 10.0){
            Text("Our Football Teams")
                .font(.title)
                .fontWeight(.bold)
            
            Spacer()
            
            if appTeamUsers.isEmpty {
                Button("Load App Team") {
                    Task { await loadData() }
                }
                .font(.title2)
                
            } else {
                let currentUser = appTeamUsers[index]
                
                //if let example
                if let nicky = currentUser.nickname {
                    Text(nicky)
                        .font(.title3)
                        .fontWeight(.bold)
                } else {
                    Text("**\(currentUser.name)** (no nickname)")
                        .font(.title3)
                }
                
                
                // Nil-coalescing example
                // maybe showcase the danger of force unwrapping here if wanted
                let team = currentUser.footballTeam ?? "No football team 😢"
                Text("Favorite Team: \(team)" )
                    .font(.title3)
                
                Button("Next User") {
                    index = (index + 1) % appTeamUsers.count
                }
                
            }
            Spacer()
        }
    }
}


extension ContentView {
    func loadData() async {
        
        //guard let, we don't want to continue loading users if the file cannot be found
        guard let url = Bundle.main.url(forResource: "users", withExtension: "json") else {return}
        do {
            let data = try Data(contentsOf: url)
            let users = try JSONDecoder().decode([User].self, from: data)
            appTeamUsers = users
        } catch {
            print("Bad Read")
        }
    }
}

#Preview {
    ContentView()
}
