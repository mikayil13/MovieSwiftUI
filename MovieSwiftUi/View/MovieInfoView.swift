//
//  MovieInfoView.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import SwiftUI

    struct MovieInfoView: View {
        let languageCode: String
        let runtime: Int
        let releaseDate: String
        
        var body: some View {
            let locale = Locale(identifier: "en")
            let languageName = locale.localizedString(forLanguageCode: languageCode) ?? languageCode
            
            HStack(spacing: 20) {
                HStack(spacing: 6) {
                    Image(systemName: "globe")
                        .foregroundColor(.white)
                    Text(languageName.capitalized)
                        .foregroundColor(.white)
                        .fontWeight(.medium)
                }
                HStack(spacing: 6) {
                    Image(systemName: "clock")
                        .foregroundColor(.gray)
                    Text("\(runtime) min")
                        .foregroundColor(.white)
                        .fontWeight(.medium)
                }
                HStack(spacing: 6) {
                    Image(systemName: "calendar")
                        .foregroundColor(.white)
                    Text(releaseDate)
                        .foregroundColor(.white)
                        .fontWeight(.medium)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
#Preview {
    MovieInfoView(languageCode: "en", runtime: 120, releaseDate: "Aug 12, 2025")
}

