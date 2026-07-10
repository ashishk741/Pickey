//
//  PlaceCell.swift
//  Picky
//
//  Created by octal on 20/11/19.
//  Copyright © 2019 octal. All rights reserved.
//

import UIKit

class FoodPlansCell: UITableViewCell {

    @IBOutlet weak var planView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        planView.layer.cornerRadius = 8
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
