//
//  WelComeVC.swift
//  Pickey
//
//  Created by Sunil Pradhan on 15/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class WelComeVC: UIViewController {

   
    
    //MARK:- System Defined Methods............
    override func viewDidLoad()
    {
        super.viewDidLoad()
        
       
    }
    
    //MARK:- UIButton Actions..............
    @IBAction func btnGetStarted(_ sender: UIButton)
    {
        print("start")
//        let vc = SignInVC()
//        self.navigationController?.present(vc, animated: true, completion: nil)
        guard let vc = storyboard?.instantiateViewController(withIdentifier: "SignInVC") as? SignInVC else {
            return
        }

        present(vc, animated: true)
    }
    
    @IBAction func btnLogin(_ sender: UIButton)
    {
        print("start_Login")
    }
    
  
}



