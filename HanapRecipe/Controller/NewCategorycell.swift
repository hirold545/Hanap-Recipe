import UIKit

class NewCategorycell: UICollectionViewCell {
    @IBOutlet weak var titleLabel2: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        layer.cornerRadius = 10
        layer.masksToBounds = true
        
    }
    
    func configure(text: String, isSelected: Bool) {
        titleLabel2.text = text
        titleLabel2.adjustsFontSizeToFitWidth = true
        titleLabel2.minimumScaleFactor = 0.5
        titleLabel2.numberOfLines = 1
        titleLabel2.textAlignment = .center

        
        if isSelected {
            backgroundColor = UIColor(red: 29/255.0, green: 149/255.0, blue: 118/255.0, alpha: 1.0)
            titleLabel2.textColor = .white
        } else {
            backgroundColor = .white
            titleLabel2.textColor = UIColor(red: 29/255.0, green: 149/255.0, blue: 118/255.0, alpha: 1.0)
        }
    }
    
}
