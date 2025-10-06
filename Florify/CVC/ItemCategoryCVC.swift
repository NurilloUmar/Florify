//
//  ItemCategoryCVC.swift
//  Florify
//
//  Created by hayot on 9/12/25.
//

import UIKit

class ItemCategoryCVC: UICollectionViewCell {

    @IBOutlet weak var likeImg: UIImageView!{
        didSet{
            likeImg.layer.cornerRadius = likeImg.frame.width/2
            likeImg.layer.borderWidth = 1
            likeImg.layer.borderColor = UIColor.systemGray6.cgColor
            likeImg.clipsToBounds = true
            
        }
    }
    
    @IBOutlet weak var imgView: UIImageView!{
        didSet{
            imgView.image = UIImage(named: Constants.Images.cat)
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    

}
