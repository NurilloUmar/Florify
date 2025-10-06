

//  UserdefaultDM.swift
//  Florify
//  Created by Umar on 9/5/25.

import Foundation
import UIKit


enum Constants {
    enum Images {
        static let flower = "flower"
        static let cart = "cart"
        static let settings = "setting"
        static let gift = "gift"
        static let event = "event"
        static let language = "lang"
        static let banner = "banner"
        static let b1 = "b1"
        static let b2 = "b2"
        static let b3 = "b3"
        static let b4 = "b4"
        static let category = "category"
        static let cat = "cat"


    }

    enum Strings {
        static let appName = "Flower Shop"
        static let termsTitle = "Terms of Use"
        static let privacyTitle = "Privacy Policy"
        static let loginSubtitle = "Fresh flowers, delivered daily."
    }

    enum URLs {
        static let terms = URL(string: "https://assetsy.com/terms")!
        static let privacy = URL(string: "https://assetsy.com/privacy")!
        static let apiBase = URL(string: "https://api.assetsy.com")!
    }

    enum Colors {
        static let textSecondary = UIColor(hex: "#757E9A")
        static let tabbarSelected = UIColor(hex: "#010C2D")
        static let tabbarUnselected = UIColor(hex: "#7585B7")
        static let backgroundCOlor = UIColor(hex: "#EFF3FF")
    }

    enum Layout {
        static let corner: CGFloat = 12
        static let padding: CGFloat = 16
    }

    enum Keys {
        static let accessToken = "ACCESS_TOKEN"
        static let hasOnboarded = "HAS_ONBOARDED"
    }
}


extension UIColor {
    convenience init(hex: String, alpha: CGFloat = 1.0) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let b = CGFloat(rgb & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b, alpha: alpha)
    }
}
