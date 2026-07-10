//
//  ProfileVC.swift
//  Pickey
//
//  Created by Sunil Pradhan on 18/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class ProfileVC: UIViewController {
    
    //MARK:- Outlets and Variables/Objects..............
    @IBOutlet weak var ViewProfile: UIView!
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var imgCover: UIImageView!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var txtMobileNo: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    
    //MARK:- System Defined Methods............
    override func viewDidLoad()
    {
        super.viewDidLoad()

        ViewProfile.layer.cornerRadius = ViewProfile.frame.height/2
        imgProfile.layer.cornerRadius = imgProfile.frame.height/2
        self.blurEffect(Image: imgCover)
        
        addInputAccessoryForTextFields(textFields: [txtEmail, txtMobileNo], dismissable: true, previousNextable: true)
    }
    
    //MARK:- UIButton Actions..............
    @IBAction func btnBack(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnChangePassword(_ sender: UIButton)
    {
        
    }
}
