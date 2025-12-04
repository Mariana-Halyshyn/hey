//
//  WeatherService.swift
//  K_H
//
//  Created by ІПЗ-31/1 on 04.12.2025.
//

import Foundation

class WeatherService {
    private let apiKey = "YOUR_API_KEY"  // замініть на свій ключ API
    private let baseURL = "https://api.openweathermap.org/data/2.5/"
    
    // Запит на поточну погоду за містом
    func getCurrentWeather(city: String, completion: @escaping (Result<WeatherResponse, Error>) -> Void) {
        let urlString = "\(baseURL)weather?q=\(city)&appid=\(apiKey)&units=metric&lang=uk"
        guard let url = URL(string: urlString) else { return }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else { return }
            
            do {
                let weatherResponse = try JSONDecoder().decode(WeatherResponse.self, from: data)
                completion(.success(weatherResponse))
            } catch {
                completion(.failure(error))
            }
        }
        
        task.resume()
    }
    
    // Запит на прогноз погоди на кілька днів
    func getWeatherForecast(city: String, completion: @escaping (Result<ForecastResponse, Error>) -> Void) {
        let urlString = "\(baseURL)forecast?q=\(city)&appid=\(apiKey)&units=metric&lang=uk"
        guard let url = URL(string: urlString) else { return }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else { return }
            
            do {
                let forecastResponse = try JSONDecoder().decode(ForecastResponse.self, from: data)
                completion(.success(forecastResponse))
            } catch {
                completion(.failure(error))
            }
        }
        
        task.resume()
    }
}
