//
//  MovieBackdropView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct MovieBackdropView: View {
    let backdropURL: URL?
    let trailerKey: String?
    @Binding var showTrailer: Bool
    
    var body: some View {
        ZStack {
            if showTrailer, let trailerKey = trailerKey {
                TrailerView(videoKey: trailerKey)
                    .frame(height: UIScreen.main.bounds.height * 0.25)
                    .clipped()
            } else if let url = backdropURL {
                AsyncImage(url: url) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Color.black.opacity(0.3)
                }
                .frame(height: UIScreen.main.bounds.height * 0.25)
                .clipped()

                Button {
                    showTrailer = true
                } label: {
                    Image(systemName: "play.circle.fill")
                        .resizable()
                        .frame(width: 60, height: 60)
                        .foregroundColor(.yellow)
                        .shadow(radius: 10)
                }
                .position(x: UIScreen.main.bounds.width / 2,
                          y: (UIScreen.main.bounds.height * 0.25) / 2)
            }
        }
    }
}
