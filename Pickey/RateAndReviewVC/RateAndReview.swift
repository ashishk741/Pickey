//
//  RateAndReview.swift
//  Picky
//
//  Created by octal on 20/11/19.
//  Copyright © 2019 octal. All rights reserved.
//

import UIKit

class RateAndReview: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return 10
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            if indexPath.row  % 2 == 0
            {
                let RateCell = tableView.dequeueReusableCell(withIdentifier: "RateCell", for: indexPath as IndexPath) as! RateCell
               
                
                return RateCell
            }else
            {
                let ReviewCell = tableView.dequeueReusableCell(withIdentifier: "ReviewCell", for: indexPath as IndexPath) as! ReviewCell
                
                return ReviewCell
            }
            
           
        }
        
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            if indexPath.row  % 2 == 0
            {
                  return 150
            }
            else
            {
                  return 110
            }
          
        }
        
    }
    
