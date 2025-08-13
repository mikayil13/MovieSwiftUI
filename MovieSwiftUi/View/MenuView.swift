//
//  MenuView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct MenuView: View {
    var body: some View {
           TabView {
              ContentView()
                   .tabItem {
                       Image(systemName: "house.fill")
                       Text("Home")
                     
                   }

               SearchView()
                   .tabItem {
                       Image(systemName: "magnifyingglass")
                       Text("Search")
                        .foregroundStyle(.black)
                   }

               ActorView()
                   .tabItem {
                       Image(systemName: "person.fill")
                       Text("Actor")
                   }
           }
           .accentColor(Color(red: 1.0, green: 0.84, blue: 0))
           .background(Color.black.ignoresSafeArea())
       }
   }

#Preview {
    MenuView()
}
