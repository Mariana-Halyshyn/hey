//
//  WeatherResponse.swift.swift
//  K_H
//
//  Created by ІПЗ-31/1 on 04.12.2025.
//
import Foundation

// Основна модель для поточної погоди
struct WeatherResponse: Decodable {
    let main: MainWeather
    let weather: [WeatherCondition]
    let name: String
    let sys: SystemInfo
}

// Модель для даних про температуру
struct MainWeather: Decodable {
    let temp: Double
    let humidity: Double
}

// Модель для умов погоди (наприклад, "ясно", "дощ")
struct WeatherCondition: Decodable {
    let description: String
    let icon: String
}

// Модель для системної інформації, наприклад, країна
struct SystemInfo: Decodable {
    let country: String
}

// Модель для погодного прогнозу на кілька днів
struct ForecastResponse: Decodable {
    let list: [ForecastItem]
}

// Модель для погодного прогнозу для кожної години
struct ForecastItem: Decodable {
    let main: MainWeather
    let weather: [WeatherCondition]
    let dt_txt: String // час прогнозу
}
