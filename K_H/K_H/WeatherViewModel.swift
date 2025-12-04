//
//  WeatherViewModel.swift
//  K_H
//
//  Created by ІПЗ-31/1 on 27.11.2025.
//WeatherViewModel - Отримувати погоду за назвою міста

//MVVM (ViewModel): Реалізувати WeatherViewModel із можливістю отримання погоди за назвою міста.

import Foundation
import Combine

class WeatherViewModel: ObservableObject {
    @Published var currentWeather: WeatherResponse?
    @Published var forecast: [ForecastItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private var weatherService = WeatherService()
    
    // Отримання поточної погоди за назвою міста
    func fetchCurrentWeather(city: String) {
        isLoading = true
        weatherService.getCurrentWeather(city: city) { result in
            DispatchQueue.main.async {
                self.isLoading = false
                switch result {
                case .success(let weather):
                    self.currentWeather = weather
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
    
    // Отримання прогнозу на кілька днів
    func fetchForecast(city: String) {
        weatherService.getWeatherForecast(city: city) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let forecastResponse):
                    self.forecast = forecastResponse.list
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
