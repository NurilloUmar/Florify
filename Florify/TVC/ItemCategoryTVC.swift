//
//  ItemCategoryTVC.swift
//  Florify
//
//  Created by hayot on 9/12/25.
//

import UIKit

class ItemCategoryTVC: UITableViewCell {

    @IBOutlet weak var contView: UIView!{
        didSet{
            contView.layer.cornerRadius = 12
            contView.clipsToBounds = true
        }
    }
    @IBOutlet weak var collectionView: UICollectionView!{
        didSet{
            collectionView.delegate = self
            collectionView.dataSource = self
            collectionView.register(UINib(nibName: "ItemCategoryCVC", bundle: nil), forCellWithReuseIdentifier: "ItemCategoryCVC")
            
            collectionView.register(UINib(nibName: "ItemFilterCVC", bundle: nil), forCellWithReuseIdentifier: "ItemFilterCVC")
            
            
            
        }
    }
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    

}

extension ItemCategoryTVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        10
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.row == 0{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ItemFilterCVC", for: indexPath) as! ItemFilterCVC
            return cell
        }else{
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ItemCategoryCVC", for: indexPath) as! ItemCategoryCVC
            return cell
        }
     
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if indexPath.row == 0{
            return CGSize(width: collectionView.bounds.width, height: 110)
        }
        return CGSize(width: (UIScreen.main.bounds.width-48)/2, height: (UIScreen.main.bounds.width-48)/2)
    }
    
    
    
    
}
