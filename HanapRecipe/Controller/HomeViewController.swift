//
//  ViewController.swift
//  HanapRecipe
//
//  Created by test test on 11/6/25.
//

import UIKit

class HomeViewController: UIViewController {

//    @IBOutlet weak var overlayView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var stackView: UIStackView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var topView: UIView!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        view.backgroundColor = .black
        
//         2. Dark Overlay
        stackView.backgroundColor = UIColor.black.withAlphaComponent(0.5) // change 0.3–0.7
        bottomView.backgroundColor = UIColor.black.withAlphaComponent(0.5) // change 0.3–0.7
        topView.backgroundColor = UIColor.black.withAlphaComponent(0.5) // change 0.3–0.7



    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        animateText("HANAP SANGKAP", label: titleLabel)
    }
    
    func animateText(_ text: String, label: UILabel, interval: TimeInterval = 0.10) {
        label.text = ""
        var charIndex = 0.0
        for letter in text {
            Timer.scheduledTimer(withTimeInterval: interval * charIndex, repeats: false) { _ in
                label.text?.append(letter)
            }
            charIndex += 1
        }
    }

    @IBAction func startButton(_ sender: UIButton) {
        performSegue(withIdentifier: "gotoMain", sender: self)
//        let storyboard = UIStoryboard(name: "Main", bundle: nil)
//        let tabBar = storyboard.instantiateViewController(withIdentifier: "MainTabBar")
//        tabBar.modalPresentationStyle = .fullScreen
//        self.present(tabBar, animated: true)
    }
    
}

