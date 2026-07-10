//
//  KitchenDetailVC.swift
//  Picky
//
//  Created by octal on 20/11/19.
//  Copyright © 2019 octal. All rights reserved.
//

import UIKit

class KitchenDetailVC: UIViewController, UITableViewDataSource, UITableViewDelegate  {

    @IBOutlet weak var btnPay: UIButton!
    @IBOutlet weak var viewBtnPay: UIView!
    @IBOutlet weak var tableView: UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        btnPay.layer.cornerRadius = 5
        btnPay.layer.borderWidth = 0.7
        btnPay.layer.borderColor = UIColor.red.cgColor

        viewBtnPay.layer.shadowColor = UIColor.gray.cgColor
        viewBtnPay.layer.shadowOpacity = 0.6
        viewBtnPay.layer.shadowOffset = CGSize.zero
        viewBtnPay.layer.shadowRadius = 6
        
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
       
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        if indexPath.row == 0
        {
            let FoodDetailCell = tableView.dequeueReusableCell(withIdentifier: "FoodDetailCell", for: indexPath as IndexPath) as! FoodDetailCell
            
            return FoodDetailCell
        }
          if indexPath.row == 1
          {
            
            let FoodOptionsCell = tableView.dequeueReusableCell(withIdentifier: "FoodOptionsCell", for: indexPath as IndexPath) as! FoodOptionsCell
            
            return FoodOptionsCell
          }
          else
        {
            let FoodPlansCell = tableView.dequeueReusableCell(withIdentifier: "FoodPlansCell", for: indexPath as IndexPath) as! FoodPlansCell
            
            return FoodPlansCell
        }
        
       
    }
    
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        if indexPath.row  % 2 == 0
//        {
//            return 150
//        }
//        else
//        {
//            return 110
//        }
//
//    }
}
