//
//  SignUpVC.swift
//  Pickey
//
//  Created by Sunil Pradhan on 15/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class SignUpVC: UIViewController {

    //MARK:- Outlets and Variables/Objects..............
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtMobileNumber: UITextField!
    @IBOutlet weak var txtEmailAddress: UITextField!
    @IBOutlet weak var txtCountryCode: UITextField!
    @IBOutlet weak var txtSurname: UITextField!
    @IBOutlet weak var txtName: UITextField!
    
    //MARK:- System Defined Methods............
    override func viewDidLoad()
    {
        super.viewDidLoad()

        addInputAccessoryForTextFields(textFields: [txtName, txtSurname, txtCountryCode, txtEmailAddress, txtMobileNumber, txtPassword], dismissable: true, previousNextable: true)
    }
    
    //MARK:- UIButton Actions..............
    @IBAction func btnBack(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnSignUp(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnlogin(_ sender: UIButton)
    {
        
    }
}
