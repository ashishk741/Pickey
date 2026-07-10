//
//  InviteFriendVC.swift
//  Pickey
//
//  Created by Sunil Pradhan on 18/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class InviteFriendVC: UIViewController {

    //MARK:- Outlets and Variables/Objects..............
    @IBOutlet weak var lblCode: UILabel!
    @IBOutlet weak var lblBalance: UILabel!
    @IBOutlet weak var lblReferAndEarn: UILabel!
    @IBOutlet weak var ViewCode: UIView!
    
    //MARK:- System Defined Methods............
    override func viewDidLoad()
    {
        super.viewDidLoad()

       // ViewCode.addDashedBorder(UIColor.init(red: 184/255.0, green: 184/255.0, blue: 184/255.0, alpha: 1.0), withWidth: 2, cornerRadius: 5, dashPattern: [6,3])
    }
    
     //MARK:- UIButton Actions..............
    @IBAction func btnBack(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnShare(_ sender: UIButton)
    {
        
    }
}
