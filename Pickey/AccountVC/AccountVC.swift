//
//  AccountVC.swift
//  Pickey
//
//  Created by Sunil Pradhan on 19/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class AccountVC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    
    var arrTitle = ["Manage Address", "Payment Method", "Reward / Loyalty Program", "Region & Languages", "Notification Settings", "Edit Profile", "Chnage Password",]
    
    var arrImages = [UIImage.init(named: "manage_address"), UIImage.init(named: "manage_payment"), UIImage.init(named: "rewards"), UIImage.init(named: "language"), UIImage.init(named: "notification"), UIImage.init(named: "edit_profile"), UIImage.init(named: "change_password")]
    override func viewDidLoad()
    {
        super.viewDidLoad()
        
    }
    
   
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrTitle.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell
    {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AccountTblCell") as! AccountTblCell
        cell.lblTitle.text = arrTitle[indexPath.row]
        cell.imgTitle.image = arrImages[indexPath.row]
        if indexPath.row == 4
        {
            cell.btnRight.isHidden = true
            cell.Switch.isHidden = false
        }
        else
        {
           cell.btnRight.isHidden = false
           cell.Switch.isHidden = true
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
}
