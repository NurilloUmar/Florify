//
//  CategoryTVC.swift
//  Florify
//
//  Created by hayot on 9/11/25.
//

import UIKit

class CategoryTVC: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!{
        didSet{
            collectionView.delegate = self
            collectionView.dataSource = self
            collectionView.register(UINib(nibName: "CategoryCVC", bundle: nil), forCellWithReuseIdentifier: "CategoryCVC")
            collectionView.register(UINib(nibName: "CategoryShowCVC", bundle: nil), forCellWithReuseIdentifier: "CategoryShowCVC")
            
        }
    }
    
    
    var imageData: [String] = [Constants.Images.category, Constants.Images.b1, Constants.Images.b2, Constants.Images.b3, Constants.Images.b4]
    
    var titleData: [String] = ["Flowers", "Gifts", "Sets", "Special", "Love"]
    
    override func awakeFromNib() {
        super.awakeFromNib()
      
        collectionView.semanticContentAttribute = .forceRightToLeft
    }

    
}


extension CategoryTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imageData.count+1
    }
    
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if indexPath.row == 0{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryShowCVC", for: indexPath) as! CategoryShowCVC
            return cell
        }
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryCVC", for: indexPath) as! CategoryCVC
        
        cell.imgView.image = UIImage(named: imageData[indexPath.row-1])
        cell.nameTitleLbl.text = titleData[indexPath.row-1]

        return cell
        
    }
    
    

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: UIScreen.main.bounds.width/4, height: UIScreen.main.bounds.width/4+34)
    }
    
    
    
}
