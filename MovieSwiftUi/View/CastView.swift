//
//  CastView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

struct CastView: View {
    let director: String?
    var directorImageURL: URL?
    let cast: [CastMember]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Director")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.yellow)
                .padding(.horizontal)
                .padding(.top, 20)
            if let director = director {
                HStack {
                    if let url = directorImageURL {
                        AsyncImage(url: url) { image in
                            image.resizable().scaledToFill()
                        } placeholder: {
                            Color.gray
                        }
                        .frame(width: 60, height: 60)
                        .clipShape(Circle())
                    } else {
                        Image(systemName: "person.fill")
                            .resizable()
                            .frame(width: 60, height: 60)
                            .foregroundColor(.gray)
                    }
                    Text(director)
                        .font(.headline)
                        .foregroundColor(.white)
                }
            }
            
            Text("Cast")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.yellow)
                .padding(.horizontal)
                .padding(.top, 20)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(cast) { member in
                        VStack {
                            AsyncImage(url: member.profileImageURL) { image in
                                image.resizable().scaledToFill()
                            } placeholder: {
                                Color.gray
                            }
                            .frame(width: 80, height: 80)
                            .clipShape(Circle())
                            
                            Text(member.name)
                                .foregroundColor(.white)
                                .font(.caption)
                            Text(member.role ?? "")
                                .foregroundColor(.gray)
                                .font(.caption2)
                        }
                        .frame(width: 100)
                    }
                }
            }
        }
    }
}

#Preview {
    CastView(
        director: "Christopher McQuarrie", cast: [
            CastMember(id: 1, name: "Tom Cruise", character: "Ethan Hunt", profilePath: nil, role: nil),
            CastMember(id: 2, name: "Rebecca Ferguson", character: "Ilsa Faust", profilePath: nil, role: nil),
            CastMember(id: 3, name: "Simon Pegg", character: "Benji Dunn", profilePath: nil, role: nil),
        ]
    )
}

