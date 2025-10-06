//
//  CategoryCVC.swift
//  Florify
//
//  Created by hayot on 9/11/25.
//

import UIKit

class CategoryCVC: UICollectionViewCell {
    
    @IBOutlet weak var nameTitleLbl: UILabel!
    @IBOutlet weak var imgView: UIImageView!{
        didSet{
            imgView.layer.cornerRadius = 10
            imgView.clipsToBounds = true
        }
    }
    
 
    override func awakeFromNib() {
        super.awakeFromNib()
    }
 
}
