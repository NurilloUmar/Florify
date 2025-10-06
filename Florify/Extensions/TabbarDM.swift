//
//  TabbarDM.swift
//  Florify
//
//  Created by Umar on 9/5/25.
//

import UIKit

class TabbarDM: UITabBarController {

    
    let vc0 = UINavigationController(rootViewController: MainVC())
    let vc1 = UINavigationController(rootViewController: GiftVC())
    let vc2 = UINavigationController(rootViewController: EventVC())
    let vc3 = UINavigationController(rootViewController: CartVC())
    let vc4 = UINavigationController(rootViewController: SettingVC())
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
        vc0.tabBarItem = UITabBarItem(title: "Gifts", image: UIImage(named: Constants.Images.gift), tag: 0)
        vc1.tabBarItem = UITabBarItem(title: "Flowers", image: UIImage(named: Constants.Images.flower), tag: 1)
        vc2.tabBarItem = UITabBarItem(title: "Events", image: UIImage(named: Constants.Images.event), tag: 2)
        vc3.tabBarItem = UITabBarItem(title: "Cart", image: UIImage(named: Constants.Images.cart), tag: 3)
        vc4.tabBarItem = UITabBarItem(title: "Settings", image: UIImage(named: Constants.Images.settings), tag: 4)

        tabBar.unselectedItemTintColor = Constants.Colors.tabbarUnselected
        tabBar.tintColor = Constants.Colors.tabbarSelected
        viewControllers = [vc0, vc1, vc2, vc3, vc4]
    }
    

 

}
