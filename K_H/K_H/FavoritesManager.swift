//
//  FavoritesManager.swift
//  K_H
//
//  Created by ІПЗ-31/1 on 04.12.2025.
//

import Foundation

class FavoritesManager {
    private let userDefaults = UserDefaults.standard
    
    func addFavoriteCity(_ city: String) {
        var favorites = getFavoriteCities()
        if !favorites.contains(city) {
            favorites.append(city)
            userDefaults.set(favorites, forKey: "favoriteCities")
        }
    }
    
    func getFavoriteCities() -> [String] {
        return userDefaults.stringArray(forKey: "favoriteCities") ?? []
    }
}
