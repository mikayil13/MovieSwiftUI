//
//  SearchViewModel.swift
//  MovieSwiftUi
//
//  Created by Mikayil on 12.08.25.
//

import Foundation
import SwiftUI

@MainActor
class SearchViewModel: ObservableObject {
    @Published var query: String = ""
    @Published var results: [Movie] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    @Published var lastViewedMovies: [Movie] = [] {
        didSet {
            saveLastViewedMovies()
        }
    }

    private let movieService = MovieService()
    private let lastViewedKey = "lastViewedMovies"

    init() {
        loadLastViewedMovies()
    }

    func search() async {
        let trimmedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedQuery.isEmpty else {
            results = []
            errorMessage = nil
            return
        }

        isLoading = true
        errorMessage = nil

        do {
            let movies = try await movieService.searchMovies(query: trimmedQuery)
            var seenIDs = Set<Int>()
            let uniqueResults = movies.filter {
                if seenIDs.contains($0.id) { return false }
                seenIDs.insert($0.id)
                return true
            }
            results = uniqueResults
        } catch {
            errorMessage = error.localizedDescription
            results = []
        }
        isLoading = false
    }

    func addLastViewedMovie(_ movie: Movie) {
        // Əgər artıq listdə varsa, əvvəldən silirik ki, təkrar olmasın
        lastViewedMovies.removeAll { $0.id == movie.id }
        
        // Ən əvvələ əlavə edirik
        lastViewedMovies.insert(movie, at: 0)
        
        // Maksimum 5 dənə saxlanılır
        if lastViewedMovies.count > 5 {
            lastViewedMovies = Array(lastViewedMovies.prefix(5))
        }
    }

    // MARK: - UserDefaults save/load

    private func saveLastViewedMovies() {
        if let encoded = try? JSONEncoder().encode(lastViewedMovies) {
            UserDefaults.standard.set(encoded, forKey: lastViewedKey)
        }
    }

    private func loadLastViewedMovies() {
        guard let data = UserDefaults.standard.data(forKey: lastViewedKey),
              let movies = try? JSONDecoder().decode([Movie].self, from: data) else {
            lastViewedMovies = []
            return
        }
        lastViewedMovies = movies
    }
}
