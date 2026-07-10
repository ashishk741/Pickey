//
//  FoodDetailCell.swift
//  Picky
//
//  Created by octal on 20/11/19.
//  Copyright © 2019 octal. All rights reserved.
//

import UIKit

class FoodDetailCell: UITableViewCell {

    @IBOutlet weak var MoneyView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        MoneyView.layer.cornerRadius = self.MoneyView.frame.height / 2
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
