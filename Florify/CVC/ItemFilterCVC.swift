//
//  ItemFilterCVC.swift
//  Florify
//
//  Created by hayot on 9/12/25.
//

import UIKit

class ItemFilterCVC: UICollectionViewCell {

    @IBOutlet weak var categoryLbl: UILabel!{
        didSet{
            categoryLbl.layer.cornerRadius = 20
            categoryLbl.layer.borderWidth = 2
            categoryLbl.layer.borderColor = UIColor.systemGray6.cgColor
            categoryLbl.clipsToBounds = true

            
        }
    }
    
    @IBOutlet weak var giftView: UIView!{
        didSet{
            giftView.layer.cornerRadius = giftView.frame.height/2
            giftView.clipsToBounds = true
            
        }
    }
    
    @IBOutlet weak var forHerView: UIView!{
        didSet{
            forHerView.layer.cornerRadius = forHerView.frame.height/2
            forHerView.clipsToBounds = true
            
        }
    }
    @IBOutlet weak var popularView: UIView!{
        didSet{
            popularView.layer.cornerRadius = popularView.frame.height/2
            popularView.clipsToBounds = true
            
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
