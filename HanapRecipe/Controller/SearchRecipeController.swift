//
//  SearchRecipeController.swift
//  HanapRecipe
//
//  Created by test test on 11/26/25.
//

import UIKit

class SearchRecipeController: UIViewController {
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var profileImage: UIImageView!
    @IBOutlet weak var categoryCollectionView: UICollectionView!
    @IBOutlet weak var newRecipeCategoryCollectionView: UICollectionView!
    @IBOutlet weak var filterButton: UIButton!
    
    let categories = ["All","African", "Asian", "American", "British", "Cajun", "Caribbean", "Chinese", "Eastern European", "European", "French", "German", "Greek", "Indian", "Irish", "Italian", "Japanese", "Jewish", "Korean", "Latin American", "Mediterranean", "Mexican", "Middle Eastern", "Nordic", "Southern", "Spanish", "Thai", "Vietnamese"]
    
    let recipeCat = ["Greek Chuchu", "Fuck that", "Lolololol", "hehehehe", "Adobo sa Gata", "Ginataang Tulingan"]
    
    var selectedCategoryIndex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        categoryCollectionView.delegate = self
        categoryCollectionView.dataSource = self
        
        newRecipeCategoryCollectionView.delegate = self
        newRecipeCategoryCollectionView.dataSource = self
        
        let nib = UINib(nibName: "NewRecipeCell", bundle: nil)
        newRecipeCategoryCollectionView.register(nib, forCellWithReuseIdentifier: "NewRecipeCell")
        
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        searchBar.backgroundImage = UIImage()
        
        if let textField = searchBar.value(forKey: "searchField") as? UITextField{
            textField.backgroundColor = .white
            textField.textColor = .black
        }
        
        filterButton.layer.cornerRadius = 10
        profileImage.layer.cornerRadius = 10
        
        if let layout = newRecipeCategoryCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.minimumLineSpacing = 15
            layout.sectionInset = UIEdgeInsets(top: 10, left: 0, bottom: 10, right: 10)
            layout.estimatedItemSize = .zero
        }


        
    }
}

extension SearchRecipeController : UISearchBarDelegate {
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        performSegue(withIdentifier: "gotoSearch", sender: self)
    }
    
}

extension SearchRecipeController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == newRecipeCategoryCollectionView {
            return recipeCat.count
        } else {
            return categories.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == newRecipeCategoryCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NewRecipeCell", for: indexPath) as! NewRecipeCell
            cell.categoryTitle.text = recipeCat[indexPath.row]
            return cell
            
        } else {
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NewCategorycell", for: indexPath) as! NewCategorycell
            let text = categories[indexPath.row]
            let isSelected = indexPath.item == selectedCategoryIndex
            cell.configure(text: text, isSelected: isSelected)
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if collectionView == newRecipeCategoryCollectionView {
            let layout = collectionViewLayout as! UICollectionViewFlowLayout
            let totalSpacing = layout.sectionInset.left + layout.sectionInset.right + layout.minimumInteritemSpacing
            let width = (collectionView.frame.width - totalSpacing) / 2
            return CGSize(width: width, height: 250)
        } else {
            let layout = collectionView.collectionViewLayout as! UICollectionViewFlowLayout
            layout.minimumLineSpacing = 10
            layout.sectionInset = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10)
            layout.estimatedItemSize = .zero
            return CGSize(width: 80, height: 37)
        }
    }
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        if collectionView == newRecipeCategoryCollectionView {

        } else {
            let item = indexPath.item
            print(item)
            selectedCategoryIndex = indexPath.item
            categoryCollectionView.reloadData()
        }

    }
    
}


    
