//
//  ContentView.swift
//  K_H
//
//  Created by ІПЗ-31/1 on 20.11.2025.
//

//кнопки  улюблені

//KEY   480936d07fc6be7125e719a8597b7135

//SwiftUI (View): Головний екран -  горизонтальним скролом для погодинного прогнозу. Корекція відображенння на екрані + скрол вю.  зРОБМИТИ ФОРМУ ДЛЯ ЗБЕРКЕЖЕНННЯ УЛЮБЛЕНИХ МІСТ. оБРОБИТИ ПОМИЛКИ ВИВОДУ МІСТА АБО НЕПРАВИЛЬНО ВКАЗАНОЇ НАЗВИ.  форма для збереження улюблених міст
import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = WeatherViewModel()
    @State private var city: String = "Kyiv" // Початкове місто
    
    var body: some View {
        NavigationView {
            VStack {
                // Введення міста
                TextField("Введіть місто", text: $city, onCommit: {
                    viewModel.fetchCurrentWeather(city: city)
                    viewModel.fetchForecast(city: city)
                })
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
                
                if viewModel.isLoading {
                    ProgressView()
                } else if let currentWeather = viewModel.currentWeather {
                    // Поточна погода
                    VStack {
                        Text("\(currentWeather.name), \(currentWeather.sys.country)")
                            .font(.title)
                        Text("\(Int(currentWeather.main.temp))°C")
                            .font(.largeTitle)
                        Text(currentWeather.weather.first?.description ?? "")
                            .font(.title2)
                    }
                    .padding()
                    
                    // Прогноз погоди
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(viewModel.forecast, id: \.dt_txt) { item in
                                VStack {
                                    Text(item.dt_txt)
                                        .font(.caption)
                                    Text("\(Int(item.main.temp))°C")
                                        .font(.body)
                                    Image(systemName: "cloud.sun.fill") // Вставити відповідну іконку
                                }
                                .padding()
                            }
                        }
                    }
                } else if let errorMessage = viewModel.errorMessage {
                    Text("Помилка: \(errorMessage)")
                        .foregroundColor(.red)
                        .padding()
                }
            }
            .navigationTitle("Прогноз погоди")
        }
        .onAppear {
            viewModel.fetchCurrentWeather(city: city)
            viewModel.fetchForecast(city: city)
        }
    }
}
