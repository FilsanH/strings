//
//  ViewController.swift
//  strings
//
//  Created by Filsan Hassan on 21/10/2025.
//

import UIKit

class ViewController: UIViewController {
    
    lazy var label: UILabel = {
        let label = UILabel()
        label.attributedText = makeText()
        label.numberOfLines = 0
        return label
    }()
    
    func makeText() -> NSMutableAttributedString {
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.firstLineHeadIndent = 20
        paragraphStyle.lineSpacing = 4
        paragraphStyle.alignment = .justified
        paragraphStyle.tailIndent = -8
        paragraphStyle.paragraphSpacingBefore = 4
        
        let attributes : [NSAttributedString.Key : Any] =
        [.backgroundColor: UIColor.systemBrown,
         .font : UIFont.boldSystemFont(ofSize: 17),
         .paragraphStyle:paragraphStyle]
        
        
        let rootString = NSMutableAttributedString(string: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.\n", attributes: attributes)

        let secondParagraph = NSAttributedString(string: "Vulputate enim nulla aliquet porttitor lacus. Ipsum suspendisse ultrices gravida dictum fusce ut placerat. In fermentum et sollicitudin ac orci phasellus egestas tellus. Eu facilisis sed odio morbi quis commodo odio.", attributes: attributes)
            
        rootString.append(secondParagraph)
        
        return rootString
        
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemPink
        view.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.adjustsFontSizeToFitWidth = true
        
        
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: view.topAnchor, constant: 60),
            label.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 30),
            label.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -30),
            label.heightAnchor.constraint(equalToConstant: 500)])
        
        // Do any additional setup after loading the view.
    }


}

#Preview{
    ViewController()
}
