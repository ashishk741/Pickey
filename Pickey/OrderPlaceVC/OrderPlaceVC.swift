//
//  OrderPlaceVC.swift
//  Pickey
//
//  Created by octal on 18/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class OrderPlaceVC: UIViewController,UITableViewDelegate,UITableViewDataSource {
 
   
    
    @IBOutlet weak var tbl_data:UITableView!
  
    override func viewDidLoad() {
        super.viewDidLoad()

        registercell()
        // Do any additional setup after loading the view.
    }
    func registercell()
    {
        tbl_data.register(UINib(nibName: "TopHeaderCell", bundle: nil), forCellReuseIdentifier: "TopHeaderCell")
        tbl_data.register(UINib(nibName: "OrderCell", bundle: nil), forCellReuseIdentifier: "OrderCell")
        tbl_data.register(UINib(nibName: "OrderDetailCell", bundle: nil), forCellReuseIdentifier: "OrderDetailCell")
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0//Top header
        {
         return 1
        }
        else if section == 1{//Ordercell
            return 5
        }
        else //orderdetails
        {
           return 1
        }
      
    }
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            if indexPath.section == 0
            {
                let cell = tableView.dequeueReusableCell(withIdentifier: "TopHeaderCell") as! TopHeaderCell
                return cell
            }
            else if indexPath.section == 1
            {
                let cell = tableView.dequeueReusableCell(withIdentifier: "OrderCell") as! OrderCell
                return cell
            }
            else
            {
                let cell = tableView.dequeueReusableCell(withIdentifier: "OrderDetailCell") as! OrderDetailCell
                return cell
            }
        }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0
        {
            return 255
        }
        else if indexPath.section == 1
        {
            return 52
        }
        else{
            return 250
            }
        }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

