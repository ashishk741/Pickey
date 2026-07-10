//
//  FoodOptionsCell.swift
//  Picky
//
//  Created by octal on 20/11/19.
//  Copyright © 2019 octal. All rights reserved.
//

import UIKit

class FoodOptionsCell: UITableViewCell {

    @IBOutlet weak var planView: UIView!
    @IBOutlet weak var addQatityView: UIView!
    @IBOutlet weak var subcriView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        subcriView.layer.cornerRadius = self.subcriView.frame.height  / 2
        planView.layer.cornerRadius = 5
        
        addQatityView.layer.masksToBounds = true
        addQatityView.layer.borderWidth = 0.8
        addQatityView.layer.borderColor = UIColor.orange.cgColor
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
