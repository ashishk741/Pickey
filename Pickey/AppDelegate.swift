//
//  AppDelegate.swift
//  Pickey
//
//  Created by Sunil Pradhan on 15/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit
import GoogleMaps
import GooglePlaces
import CoreLocation
import SystemConfiguration

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate, CLLocationManagerDelegate {

    var window: UIWindow?
    
    var currentLocation:CLLocation!
    var locationManager = CLLocationManager()
    var addressString : String = ""
    var strCityName : String = ""
    var Latitude = ""
    var Longitude = ""
    var lat = 0.0
    var long = 0.0
    
    //Find Current Date......
    var formattedDate = ""


    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool
    {
        Thread.sleep(forTimeInterval: 0.3)
        
        GMSServices.provideAPIKey(kGoogleApiKey)
        GMSPlacesClient.provideAPIKey(kGoogleApiKey)
        GMSServices.openSourceLicenseInfo()
        
        locationManager.delegate = self;
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestAlwaysAuthorization()
        locationManager.startUpdatingLocation()
        
        let date = Date()
        let format = DateFormatter()
        format.dateFormat = "EEEE-yyyy-MM-dd"
        formattedDate = format.string(from: date)
        
        
       
        return true
    }

    func applicationWillResignActive(_ application: UIApplication) {
        // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
        // Use this method to pause ongoing tasks, disable timers, and invalidate graphics rendering callbacks. Games should use this method to pause the game.
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
        // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        // Called as part of the transition from the background to the active state; here you can undo many of the changes made on entering the background.
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    }

    func applicationWillTerminate(_ application: UIApplication) {
        // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    }


    //Location Manager Methods
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation])
    {
        let locValue:CLLocationCoordinate2D = manager.location!.coordinate
        // print("locations = \(locValue.latitude) \(locValue.longitude)")
        
        lat = locValue.latitude
        long = locValue.longitude
        
        Latitude = String(lat)
        Longitude = String(long)
        currentLocation = manager.location!
        
        let location = CLLocation(latitude: lat, longitude: long) //changed!!!
        // print(location)
        
        CLGeocoder().reverseGeocodeLocation(location, completionHandler: {(placemarks, error) -> Void in
            // print(location)
            
            if error != nil
            {
                //  print("Reverse geocoder failed with error" + error!.localizedDescription)
                return
            }
            
            if (placemarks?.count)! > 0
            {
                let pm = placemarks![0]
                
                if pm.subLocality != nil
                {
                    self.addressString = self.addressString + pm.subLocality! + ", "
                }
                
                if pm.thoroughfare != nil
                {
                    self.addressString = self.addressString + pm.thoroughfare! + ", "
                }
                
                if pm.locality != nil
                {
                    self.addressString = self.addressString + pm.locality! + ", "
                    self.strCityName = pm.locality!
                }
                
                if pm.country != nil
                {
                    self.addressString = self.addressString + pm.country! + ", "
                }
                
                if pm.postalCode != nil
                {
                    self.addressString = self.addressString + pm.postalCode! + " "
                }
            }
        })
    }
}

