//
//  RibbonShape.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
import SwiftUI
struct RibbonShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let cut = rect.height / 2

        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: rect.width, y: 0))
        path.addLine(to: CGPoint(x: rect.width - cut, y: rect.height / 2))
        path.addLine(to: CGPoint(x: rect.width, y: rect.height))
        path.addLine(to: CGPoint(x: 0, y: rect.height))
        path.addLine(to: CGPoint(x: cut, y: rect.height / 2))
        path.closeSubpath()

        return path
    }
}

struct CornerRibbon: View {
    let text: String
    let rating: Double
    var ribbonGradient: LinearGradient {
           switch rating {
           case 8...:
               return LinearGradient(colors: [.green, .green.opacity(0.8)],
                                     startPoint: .topLeading,
                                     endPoint: .bottomTrailing)
           case 5..<8:
               return LinearGradient(colors: [.yellow, .yellow.opacity(0.8)],
                                     startPoint: .topLeading,
                                     endPoint: .bottomTrailing)
           default:
               return LinearGradient(colors: [.red, .red.opacity(0.8)],
                                     startPoint: .topLeading,
                                     endPoint: .bottomTrailing)
           }
       }

    var body: some View {
        Text(text)
            .font(.caption2)
            .bold()
            .foregroundColor(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 5)
            .background(ribbonGradient)
            .clipShape(RibbonShape())
            .shadow(color: .black.opacity(0.4), radius: 3, x: 2, y: 2)
    }
}

struct PosterWithRibbon: View {
    let posterURL: URL
    let rating: Double
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            AsyncImage(url: posterURL) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 120, height: 190)
                    .cornerRadius(10)
                    .shadow(radius: 5)
            } placeholder: {
                Color.gray.opacity(0.3)
                    .frame(width: 120, height: 190)
                    .cornerRadius(10)
                    .shadow(radius: 5)
            }
            
            CornerRibbon(text: String(format: "⭐ %.1f", rating), rating: rating)
                .frame(width: 140, height: 30)
                .rotationEffect(.degrees(45), anchor: .topTrailing)
                .offset(x: 40, y: 50)
        }
        .frame(width: 120, height: 190)
    }
}

#Preview {
    PosterWithRibbon(
        posterURL: URL(string: "https://image.tmdb.org/t/p/w500/example.jpg")!,
        rating: 8.3
    )
}
