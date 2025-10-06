

//  AppDelegate.swift
//  Florify
//  Created by Umar on 9/4/25.

import GoogleSignIn
import UIKit
import FirebaseCore
import FirebaseAuth
import AuthenticationServices

@main
class AppDelegate: UIResponder, UIApplicationDelegate{

    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        window = UIWindow(frame: UIScreen.main.bounds)
       // let vc = TabbarDM(nibName: "TabbarDM", bundle: nil)

        FirebaseApp.configure()

        let vc = LoginVC(nibName: "LoginVC", bundle: nil)
        let nav = UINavigationController(rootViewController: vc)
        window?.rootViewController = nav
        window?.makeKeyAndVisible()
        
       
        window?.makeKeyAndVisible()
        
        return true
    }


}

func application(_ app: UIApplication,
                 open url: URL,
                 options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
    print("\(url)❤️❤️❤️❤️❤️❤️❤️")
    return GIDSignIn.sharedInstance.handle(url)
}

