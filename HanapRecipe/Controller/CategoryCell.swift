import UIKit

class CategoryCell : UICollectionViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        layer.cornerRadius = 10
        layer.masksToBounds = true
        
    }
    
    func configure(text: String, isSelected: Bool) {
        titleLabel.text = text
        titleLabel.adjustsFontSizeToFitWidth = true
        titleLabel.minimumScaleFactor = 0.5
        titleLabel.numberOfLines = 1
        titleLabel.textAlignment = .center

        
        if isSelected {
            backgroundColor = UIColor(red: 29/255.0, green: 149/255.0, blue: 118/255.0, alpha: 1.0)
            titleLabel.textColor = .white
        } else {
            backgroundColor = .white
            titleLabel.textColor = UIColor(red: 29/255.0, green: 149/255.0, blue: 118/255.0, alpha: 1.0)
        }
    }
}
