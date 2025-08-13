//
//  ReviewsView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct ReviewsView: View {
    let reviews: [Review]
    
    @State private var isExpanded = false 
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if reviews.isEmpty {
                Text("No reviews available.")
                    .foregroundColor(.white)
                    .italic()
                    .padding()
            } else {
                // Header with arrow
                Button(action: {
                    withAnimation {
                        isExpanded.toggle()
                    }
                }) {
                    HStack {
                        Text("Reviews")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.yellow)
                        Spacer()
                        Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                            .foregroundColor(.yellow)
                    }
                    .padding(.horizontal)
                }
                
                if isExpanded {
                    VStack(alignment: .leading) {
                        ForEach(reviews) { review in
                            VStack(alignment: .leading, spacing: 5) {
                                Text(review.author)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                
                                Text(review.content)
                                    .foregroundColor(.white)
                            }
                            .padding(.vertical, 5)
                            Divider()
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
}

#Preview {
    ReviewsView(reviews: [
        Review(id: "1", author: "John Doe", content: "Amazing movie! Loved every moment of it.", created_at: "2023-08-10T12:34:56Z"),
        Review(id: "2", author: "Jane Smith", content: "Pretty good but could be better.", created_at: "2023-07-22T09:12:45Z"),
        Review(id: "3", author: "Movie Buff", content: "A must-watch for fans of the genre.", created_at: "2023-06-30T15:00:00Z"),
    ])
}

