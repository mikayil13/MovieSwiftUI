//
//  MovieOverviewView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct MovieOverviewView: View {
    let overview: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Overview")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.yellow)
            Text(overview)
                .foregroundColor(.white.opacity(0.9))
        }
        .padding(.horizontal)
    }
}


#Preview {
    MovieOverviewView(overview: "")
}
