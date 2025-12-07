//
//  CollectionViewCell.swift
//  HanapRecipe
//
//  Created by test test on 12/2/25.
//

import UIKit

class NewRecipeCell: UICollectionViewCell {
    @IBOutlet weak var recipeImageView: UIImageView!
    @IBOutlet weak var categoryTitle: UILabel!
    @IBOutlet weak var titleContainer: UIView!
    @IBOutlet weak var bookmarkButton: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        recipeImageView.layer.cornerRadius = recipeImageView.frame.height / 2
        recipeImageView.clipsToBounds = true
        
        categoryTitle.adjustsFontSizeToFitWidth = true
        
//        titleContainer.frame.size.height = 200
        
        bookmarkButton.layer.cornerRadius = bookmarkButton.frame.height / 2
        
        titleContainer.layer.cornerRadius = 20

    }
}
