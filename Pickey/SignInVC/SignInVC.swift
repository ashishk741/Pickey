//
//  SignInVC.swift
//  Pickey
//
//  Created by Sunil Pradhan on 15/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class SignInVC: UIViewController {

    //MARK:- Outlets and Variables/Objects..............
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var btnRememberMe: UIButton!
    
    //MARK:- System Defined Methods............
    override func viewDidLoad()
    {
        super.viewDidLoad()
        
        addInputAccessoryForTextFields(textFields: [txtEmail, txtPassword], dismissable: true, previousNextable: true)
    }
    
    //MARK:- UIButton Actions..............
    @IBAction func btnBack(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnRememberMe(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnLogin(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnSignup(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnForgotPassword(_ sender: UIButton)
    {
        
    }
}
