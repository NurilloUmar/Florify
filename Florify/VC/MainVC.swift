
//  MainVC.swift
//  Florify
//  Created by Umar on 9/4/25.


import UIKit

class MainVC: UIViewController,UISearchResultsUpdating {
 
    @IBOutlet weak var tableView: UITableView!{
        didSet{
            tableView.delegate = self
            tableView.dataSource = self
            tableView.separatorStyle = .none
            tableView.register(UINib(nibName: "BannerTVC", bundle: nil), forCellReuseIdentifier: "BannerTVC")
            tableView.register(UINib(nibName: "CategoryTVC", bundle: nil), forCellReuseIdentifier: "CategoryTVC")
            tableView.register(UINib(nibName: "ItemCategoryTVC", bundle: nil), forCellReuseIdentifier: "ItemCategoryTVC")
        }
    }
    
    var bannersInf: [String] = []
    let searchController = UISearchController(searchResultsController: nil)

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationBarEx()
        tableView.contentInsetAdjustmentBehavior = .never
        bannersInf.append(Constants.Images.b1)
        bannersInf.append(Constants.Images.b2)
        bannersInf.append(Constants.Images.b3)
        bannersInf.append(Constants.Images.b4)
        tableView.reloadData()
    }

}


extension MainVC: UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row == 0 {
            let cell = tableView.dequeueReusableCell(withIdentifier: "BannerTVC", for: indexPath) as! BannerTVC
            cell.updateCell(banners: bannersInf)
            cell.selectionStyle = .none
            return cell
        } else if indexPath.row == 1{
            let cell = tableView.dequeueReusableCell(withIdentifier: "CategoryTVC", for: indexPath) as! CategoryTVC
            cell.selectionStyle = .none
            return cell
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "ItemCategoryTVC", for: indexPath) as! ItemCategoryTVC
            cell.selectionStyle = .none
            return cell
        }
     
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.row == 0{
            return 166
        } else if indexPath.row == 1{
            return UIScreen.main.bounds.width/4+34
        }else{
            return 2000
        }
        
    }
    
   
    
}

extension MainVC{
    
    func navigationBarEx(){
     

        self.navigationItem.hidesBackButton = true
        title = "GIFTS"
        self.navigationController?.navigationBar.prefersLargeTitles = true

        self.navigationItem.largeTitleDisplayMode = .always

        // 🔹 Search Controller sozlash
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search flowers..."
        
        // 🔹 Navigation item ichiga joylash
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        
        definesPresentationContext = true
        
        // 🔹 Language tugma (o‘ng burchak)
        
        let languageItem = UIBarButtonItem(
            image: UIImage(named: Constants.Images.language),
                    style: .plain,
                    target: self,
                    action: #selector(showLanguageChoices)
        )
        
        let currencyItem = UIBarButtonItem(title: "USD", style: .done, target: self, action: #selector(showCurrencyChoices))
        currencyItem.tintColor = .black
        
        navigationItem.rightBarButtonItems = [currencyItem, languageItem]
        
    }
    
    
    func updateSearchResults(for searchController: UISearchController) {
        
    }
    
    @objc private func showLanguageChoices(_ sender: UIBarButtonItem) {
        let alert = UIAlertController(title: "Language", message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "English",  style: .default, handler: { _ in print("English tapped") }))
        alert.addAction(UIAlertAction(title: "Русский",  style: .default, handler: { _ in print("Русский tapped") }))
        alert.addAction(UIAlertAction(title: "O‘zbekcha", style: .default, handler: { _ in print("O‘zbekcha tapped") }))
        alert.addAction(UIAlertAction(title: "Cancel",   style: .cancel))


        if let popover = alert.popoverPresentationController {
            popover.barButtonItem = sender
            popover.permittedArrowDirections = .up
        }

        
        present(alert, animated: true)
    }
    
    @objc private func showCurrencyChoices(_ sender: UIBarButtonItem) {
        let alert = UIAlertController(title: "Currency", message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "USD",  style: .default, handler: { _ in print("English tapped") }))
        alert.addAction(UIAlertAction(title: "RB",  style: .default, handler: { _ in print("Русский tapped") }))
        alert.addAction(UIAlertAction(title: "UZS", style: .default, handler: { _ in print("O‘zbekcha tapped") }))
        alert.addAction(UIAlertAction(title: "Cancel",   style: .cancel))

        if let popover = alert.popoverPresentationController {
            popover.barButtonItem = sender
            popover.permittedArrowDirections = .up
        }

        present(alert, animated: true)
    }
    
}
