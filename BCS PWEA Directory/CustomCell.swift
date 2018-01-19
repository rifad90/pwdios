//
//  CustomCell.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 13/11/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class CustomCell: UITableViewCell {
    
    @IBOutlet weak var mainImg: UIImageView!
    @IBOutlet weak var mainName:UILabel!
    @IBOutlet weak var mainZone:UILabel!
    @IBOutlet weak var mainCircle:UILabel!
    

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    func configureCell(image:UIImage,name: String,zone:String,circle: String ){
        mainImg.image = image
        mainName.text = name
        mainZone.text = zone
        mainCircle.text = circle
    }

}
