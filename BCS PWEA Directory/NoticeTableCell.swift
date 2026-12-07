//
//  NoticeTableCell.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 12/09/2019.
//  Copyright © 2019 PWEA. All rights reserved.
//

import UIKit

class NoticeTableCell: UITableViewCell {

    @IBOutlet weak var title: UILabel!
    @IBOutlet weak var body: UILabel!
    @IBOutlet weak var mainImg: UIImageView!

    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    func configureCell(title: String,body:String ){
//                mainImg.image = mainImg
        self.title.text = title
        self.body.text = body
    }
}
