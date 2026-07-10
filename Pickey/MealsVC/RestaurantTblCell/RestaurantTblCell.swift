//
//  RestaurantTblCell.swift
//  Pickey
//
//  Created by Sunil Pradhan on 21/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class RestaurantTblCell: UITableViewCell {

    @IBOutlet weak var btnMoreDetails: UIButton!
    @IBOutlet weak var btnOrderNow: UIButton!
    @IBOutlet weak var lblReview: UILabel!
    @IBOutlet weak var RatingView: FloatRatingView!
    @IBOutlet weak var ViewGF: UIView!
    @IBOutlet weak var ViewDF: UIView!
    @IBOutlet weak var ViewSF: UIView!
    @IBOutlet weak var TblRestaurantMenu: UITableView!
    @IBOutlet weak var lblTime: UILabel!
    @IBOutlet weak var lblRestaurantName: UILabel!
    @IBOutlet weak var imgRestaurant: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
