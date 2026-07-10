//
//  OrderCartVC.swift
//  Pickey
//
//  Created by octal on 19/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class OrderCartVC: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    @IBOutlet weak var tbl_data:UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        registercell()
        // Do any additional setup after loading the view.
    }
    func registercell()
    {
        tbl_data.register(UINib(nibName: "OrderAddressCell", bundle: nil), forCellReuseIdentifier: "OrderAddressCell")
        tbl_data.register(UINib(nibName: "OrderCartcell", bundle: nil), forCellReuseIdentifier: "OrderCartcell")
        tbl_data.register(UINib(nibName: "OrderAmountCell", bundle: nil), forCellReuseIdentifier: "OrderAmountCell")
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
            return 2
        }
        else //orderdetails
        {
            return 1
        }
        
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0
        {
            let cell = tableView.dequeueReusableCell(withIdentifier: "OrderAddressCell") as! OrderAddressCell
            return cell
        }
        else if indexPath.section == 1
        {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "OrderCartcell") as! OrderCartcell
            return cell
        }
        else
        {
            let cell = tableView.dequeueReusableCell(withIdentifier: "OrderAmountCell") as! OrderAmountCell
            return cell
        }
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0
        {
            return 270
            
        }
        else if indexPath.section == 1
        {
            return 60
        }
        else{
            return 142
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
