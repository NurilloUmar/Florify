//
//  BannerTVC.swift
//  Florify
//
//  Created by Umar on 9/5/25.

import UIKit

class BannerTVC: UITableViewCell {
    
    private var banners: [String] = [] // Asl bannerlar

    private var infiniteBanners: [String] = [] // Takrorlanadigan bannerlar

    private var currentIndex: Int = 2

    @IBOutlet weak var collectionView: UICollectionView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        caruselView()
    }

    func updateCell(banners: [String]){
        
        self.banners = banners
        self.infiniteBanners = banners + banners + banners
        collectionView.reloadData()
        
        DispatchQueue.main.async {
            if !self.infiniteBanners.isEmpty {
                // scrollToItem faqat reload bo‘lgandan keyin ishlaydi
                let indexPath = IndexPath(item: self.currentIndex, section: 0)
                self.collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: false)
            }
        }
        
    }
}



extension BannerTVC: UICollectionViewDelegate, UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    
    func caruselView(){
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(UINib(nibName: "BannerCVC", bundle: nil), forCellWithReuseIdentifier: "BannerCVC")

        let layout = UPCarouselFlowLayout()
        layout.scrollDirection = .horizontal
        layout.sideItemScale = 1
        layout.spacingMode = .fixed(spacing: 10)
        
        collectionView.collectionViewLayout = layout
        collectionView.showsHorizontalScrollIndicator = false

    }
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        infiniteBanners.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BannerCVC", for: indexPath) as? BannerCVC else {return UICollectionViewCell()}
        

        cell.bannerImg.image = UIImage(named: infiniteBanners[indexPath.row])
        return cell
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: self.collectionView.frame.width * 0.83, height: self.collectionView.frame.height * 0.98)
    }
    

    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let visibleCenterPositionOfScrollView = CGPoint(x: collectionView.contentOffset.x + (collectionView.bounds.size.width / 2), y: collectionView.bounds.size.height / 2)
        
        if let visibleIndexPath = collectionView.indexPathForItem(at: visibleCenterPositionOfScrollView) {
            self.currentIndex = visibleIndexPath.item

            // Infinite scroll: chapga yoki o‘ngga chegaradan o‘tsa, o‘rtaga qaytaramiz
            let originalCount = banners.count

            if currentIndex < originalCount {
                // Chapga oxiriga yetdi — orqaga sakratamiz
                currentIndex = currentIndex + originalCount
                let indexPath = IndexPath(item: currentIndex, section: 0)
                collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: false)
            } else if currentIndex >= originalCount * 2 {
                // O‘ngga oxiriga yetdi — oldinga sakratamiz
                currentIndex = currentIndex - originalCount
                let indexPath = IndexPath(item: currentIndex, section: 0)
                collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: false)
            }
        }
    }

    
}
