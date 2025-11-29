//
//  RecipeViewController.swift
//  HanapRecipe
//
//  Created by test test on 11/6/25.
//

import UIKit
import SDWebImage

class RecipeViewController: UIViewController {
    

    @IBOutlet weak var searchContainer: UIView!
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var categoryCollectionView: UICollectionView!
    @IBOutlet weak var collectionView: UICollectionView!
    
    
    let categories = ["All","African", "Asian", "American", "British", "Cajun", "Caribbean", "Chinese", "Eastern European", "European", "French", "German", "Greek", "Indian", "Irish", "Italian", "Japanese", "Jewish", "Korean", "Latin American", "Mediterranean", "Mexican", "Middle Eastern", "Nordic", "Southern", "Spanish", "Thai", "Vietnamese"]

    var selectedCategoryIndex = 0
    
    var recipes: [RecipeModel] = []
    var recipeManager = RecipeManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        
        searchBar.delegate = self
        recipeManager.delegate = self
        
        collectionView.dataSource = self
        collectionView.delegate = self
        categoryCollectionView.dataSource = self
        categoryCollectionView.delegate = self
    
        collectionView.reloadData()
        

    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
//            let spacing: CGFloat = 5
//            layout.minimumInteritemSpacing = spacing  // between columns
            layout.minimumLineSpacing = 40    // between rows
//            layout.sectionInset = UIEdgeInsets(top: spacing, left: spacing, bottom: spacing, right: spacing)
        }
    }

    
}



extension RecipeViewController : UISearchBarDelegate {
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        performSegue(withIdentifier: "gotoSearch", sender: self)
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        if let searchText = searchBar.text {
            recipeManager.fetchRecipe(recipeName: searchText)
        }
        searchBar.resignFirstResponder()
    }
    
}

extension RecipeViewController: UICollectionViewDelegateFlowLayout, UICollectionViewDataSource, UICollectionViewDelegate {

    func setupUI() {
        
        //Search Container
        searchContainer.layer.cornerRadius = 20
        searchContainer.layer.masksToBounds = true
        searchContainer.backgroundColor = UIColor.systemGray6
        searchBar.backgroundImage = UIImage()
        
        // Removes fixed background
        searchBar.isTranslucent = true
        searchBar.barTintColor = .clear
        searchBar.backgroundColor = .white
        searchBar.layer.cornerRadius = 20
        searchBar.searchBarStyle = .minimal
        
        // Make text field background clear
        
        if let textField = searchBar.value(forKey: "searchField") as? UITextField{
            textField.backgroundColor = UIColor(red: 246/255, green: 246/255, blue: 246/255, alpha: 1.0)
            // light transparent white
            textField.clipsToBounds = true
            textField.textColor = .darkGray
            textField.tintColor = .darkGray
            // cursor color
            textField.leftView?.tintColor = .darkGray
            // magnifying glass tint
            textField.bounds.size.height = 50
            textField.layer.cornerRadius = 12
        }

        collectionView.backgroundColor = .clear

    }
    

    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == categoryCollectionView {
            return categories.count
        } else {
            return recipes.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == categoryCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryCell", for: indexPath) as! CategoryCell
            let text = categories[indexPath.item]
            
            let isSelected = indexPath.item == selectedCategoryIndex
            cell.configure(text: text, isSelected: isSelected)
            return cell

        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "RecipeCell", for: indexPath) as! RecipeCell
            let recipe = recipes[indexPath.item]
            cell.titleLabel.text = recipe.title
            
            cell.recipeImageView.sd_setImage(with: URL(string: recipe.imageUrl)!)
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if collectionView == categoryCollectionView {
            
            let layout = categoryCollectionView.collectionViewLayout as! UICollectionViewFlowLayout
            layout.minimumLineSpacing = 10
            layout.sectionInset = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10)
            layout.estimatedItemSize = .zero
            let fixedWidth: CGFloat = 100  // choose your desired width
            let fixedHeight: CGFloat = 37

            return CGSize(width: fixedWidth, height: fixedHeight)
            
        } else {
            
            let layout = collectionViewLayout as! UICollectionViewFlowLayout
            let sectionInsets = layout.sectionInset
            let spacing: CGFloat = 30
            let totalSpacing = sectionInsets.left + sectionInsets.right + spacing
            
            let availableWidth = collectionView.bounds.width - totalSpacing
            let width = availableWidth / 2
            
            layout.collectionView?.backgroundColor = .clear
            
            
            return CGSize(width: width, height: 225)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == categoryCollectionView {
            selectedCategoryIndex = indexPath.item
            categoryCollectionView.reloadData()
            let text = categories[indexPath.row]
            recipeManager.fetchRecipe(recipeName: text)
        }
    }

}


extension RecipeViewController: RecipeManagerDelegate {
    
    func didUpdateRecipe(_ recipeManager: RecipeManager, recipe: [RecipeModel]) {
        DispatchQueue.main.async {
            self.recipes = recipe
            self.collectionView.reloadData()
        }
    }
    
    
    func didFailedWithError(error: any Error) {
        print(error)
    }
    
    
}
