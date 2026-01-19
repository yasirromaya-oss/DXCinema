//
//  AppDelegate.swift
//  DXCinema
//
//  Created by Yasir N.Ramaya on 1/25/20.
//  Copyright © 2020 DXCinema. All rights reserved.
//

import UIKit
import CoreData

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?
    var tracks: [NSManagedObject] = []
    var managedContext: NSManagedObjectContext?
    
    var restrictRotation:UIInterfaceOrientationMask = .portrait
    
    var appDependencies: AppDependencies?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        checkIsIQ()
        
        setAppDependencies()
        
        
        return true
    }
    
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return self.restrictRotation
    }
    
    func setAppDependencies(){
        self.window = UIWindow(frame: UIScreen.main.bounds)
        // Set app-wide accent color
        self.window?.tintColor = UIColor(red: 0x1E/255.0, green: 0x90/255.0, blue: 0xFF/255.0, alpha: 1.0)
        self.appDependencies = AppDependencies.initWithWindow(window: self.window!)
    }
    
    
    func checkIsIQ(){
        // Simplified for open source showcase - check local data instead of network connection
        isIQ = fetchTracks()
    }
    
    
    func fetchTracks() -> Bool{
        return DBManager.sharedInstance.getDataFromDB(item: DownloadTrackRealmModel()).count > 0 ? true : false
    }
    
    
    // Remote notifications removed for demo/showcase app
    
    // MARK: UISceneSession Lifecycle
    
    @available(iOS 13.0, *)
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
    
    @available(iOS 13.0, *)
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }
    
    // FCM posting removed for demo/showcase app
}


// Firebase extensions removed for demo/showcase app
