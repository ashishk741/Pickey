//
//  WalletVC.swift
//  Pickey
//
//  Created by octal on 19/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class WalletVC: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    @IBOutlet weak var tbl_data:UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()
       
        registercell()
        // Do any additional setup after loading the view.
    }
    func registercell()
    {
        tbl_data.register(UINib(nibName: "HeaderWalletCell", bundle: nil), forCellReuseIdentifier: "HeaderWalletCell")
        tbl_data.register(UINib(nibName: "PayWalletCell", bundle: nil), forCellReuseIdentifier: "PayWalletCell")
       
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0//Top header
        {
            return 1
        }
        else{
            return 12
        }
    
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0
        {
            let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderWalletCell") as! HeaderWalletCell
            return cell
        }
        else
        {
            let cell = tableView.dequeueReusableCell(withIdentifier: "PayWalletCell") as! PayWalletCell
            return cell
        }
       
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0
        {
            return 190
        }
        else
        {
            return 82
        }
       
    }
    @IBAction func openTopup(_ sender:UIButton)
    {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "TopUPVC") as! TopUPVC
        let navigationController = UINavigationController(rootViewController: vc)
        self.present(navigationController, animated: true, completion: nil)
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
