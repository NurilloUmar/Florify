//
//  BannerCVC.swift
//  Florify
//
//  Created by Umar on 9/5/25.
//

import UIKit

class BannerCVC: UICollectionViewCell {

    @IBOutlet weak var bannerImg: UIImageView!
    
    @IBOutlet weak var actionLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        //Bu yerda button bo'lishi kerak edi men hech qanday oyna yo'qligi uchun label qo'shib qo'ydim
        actionLbl.layer.cornerRadius = 14
        actionLbl.clipsToBounds = true
        
    }

}
