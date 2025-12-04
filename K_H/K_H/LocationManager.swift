//
//  LocationManager.swift
//  K_H
//
//  Created by ІПЗ-31/1 on 04.12.2025.
//
import Foundation
import CoreLocation

class LocationManager: NSObject, CLLocationManagerDelegate {
    private var locationManager = CLLocationManager()
        //@Published var currentLocation: CLLocation?
    
    // Ініціалізація
    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters  // точність
        locationManager.requestWhenInUseAuthorization()  // Запит на дозвіл
        locationManager.startUpdatingLocation()  // Почати оновлення локації
    }
    
    // Делегат для обробки зміни локації
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.first {
            // Оновлення поточної локації
           // self.currentLocation = location
        }
    }
    
    // Обробка помилок
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Error getting location: \(error.localizedDescription)")
    }
}
