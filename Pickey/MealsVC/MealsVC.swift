//
//  MealsVC.swift
//  Pickey
//
//  Created by Sunil Pradhan on 20/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit

class MealsVC: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var TblView: UITableView!
    @IBOutlet weak var CollectionViewOutlet: UICollectionView!
    @IBOutlet weak var btnSelfPickUp: UIButton!
    @IBOutlet weak var btnDelivery: UIButton!
    @IBOutlet weak var txtSearch: UITextField!
    
  //  var numberArray = ["1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30","31"];
   // var arrDays = ["MON", "TUE", "WED", "THR", "FRI", "SAT", "SUN"]
    
    var year = Int()
    var month = Int()
    var arrDatesInGivenMonthYear = [Date]()
    var arrAllWeekDayName = [String]()
    var arrAllDate = [String]()
    
    // Select Multiple index From TableView DidSelect
    var isIndexSelected = false
    var arrSelectedDate :[Int] = [0]
    
     //MARK:- System Defined Methods................
    override func viewDidLoad()
    {
        super.viewDidLoad()

        let nib1 = UINib(nibName: "DateCollCell", bundle: nil)
        CollectionViewOutlet.register(nib1, forCellWithReuseIdentifier: "DateCollCell")
        
        year = Int(self.appDelegate.formattedDate.convertDatetring_TopreferredFormat(currentFormat: "EEEE-yyyy-mm-dd", toFormat: "yyyy"))!
        month = Int(self.appDelegate.formattedDate.convertDatetring_TopreferredFormat(currentFormat: "EEEE-yyyy-mm-dd", toFormat: "m"))!
        
      //   Array of dates
        arrDatesInGivenMonthYear = getAllDates(month: month, year: year)
        debugPrint(arrDatesInGivenMonthYear)
      //  like: [2018-01-01 00:00:00 +0000, 2018-01-02 00:00:00 +0000, ... , 2018-01-31 00:00:00 +0000]
        
      //   Totoal day in months
        let numberOfDays = arrDatesInGivenMonthYear.count
        debugPrint(numberOfDays)
       //  like : 31 days
        
//        let cal = Calendar.current
//        var date = cal.startOfDay(for: Date())
//        var days = [Int]()
//        for i in 1 ... 30 {
//            let day = cal.component(.day, from: date)
//            days.append(day)
//            date = cal.date(byAdding: .day, value: 1, to: date)!
//
//            let formatter = DateFormatter()
//            formatter.dateFormat = "yyyy MM dd"
//            formatter.timeZone = TimeZone(abbreviation: "GMT+0:00")
//            let dateString = "\(year) \(month) \(day)"
//            if let date = formatter.date(from: dateString) {
//
//                let StrAllWeekDay = dateString.convertDatetring_TopreferredFormat(currentFormat: "yyyy MM dd", toFormat: "EEE")
//                let StrAllDates = dateString.convertDatetring_TopreferredFormat(currentFormat: "yyyy MM dd", toFormat: "dd")
//                arrAllWeekDayName.append(StrAllWeekDay)
//                arrAllDate.append(StrAllDates)
//            }
//        }
    }
    
    //MARK:- UIButton Actions.........
    @IBAction func btnFilter(_ sender: UIButton)
    {
        
    }
    
    //MARK:- User Defined Methods................
    
    //MARK:- Get All Months Date Array.....
    func getAllDates(month: Int, year: Int) -> [Date] {
        
        let dateComponents = DateComponents(year: year, month: month)
        let calendar = Calendar.current
        let date = calendar.date(from: dateComponents)!
        let range = calendar.range(of: .day, in: .month, for: date)!
        let numDays = range.count
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy MM dd"
        formatter.timeZone = TimeZone(abbreviation: "GMT+0:00")
        var arrDates = [Date]()
        for day in 1...numDays {
            let dateString = "\(year) \(month) \(day)"
            if let date = formatter.date(from: dateString) {
                
                arrDates.append(date)
                
                let StrAllWeekDay = dateString.convertDatetring_TopreferredFormat(currentFormat: "yyyy MM dd", toFormat: "EEE")
                let StrAllDates = dateString.convertDatetring_TopreferredFormat(currentFormat: "yyyy MM dd", toFormat: "dd")
                arrAllWeekDayName.append(StrAllWeekDay)
                arrAllDate.append(StrAllDates)
            }
        }
        
        return arrDates
    }
    
    //MARK: - Uicollection ViewDelegate and DataSource.........
    
    func numberOfSections(in collectionView: UICollectionView) -> Int
    {
        return 1
    }
    
        func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int
    {
        return arrDatesInGivenMonthYear.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell
    {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DateCollCell", for: indexPath) as! DateCollCell
        
            if arrSelectedDate.contains(indexPath.row)
            {
                cell.lblDate.textColor = UIColor.init(red: 230/255.0, green: 107/255.0, blue: 47/255.0, alpha: 1.0)
                cell.lblWeekDayName.textColor = UIColor.init(red: 230/255.0, green: 107/255.0, blue: 47/255.0, alpha: 1.0)
            }
            else
            {
                cell.lblDate.textColor = UIColor.init(red: 149/255.0, green: 152/255.0, blue: 153/255.0, alpha: 1.0)
                cell.lblWeekDayName.textColor = UIColor.init(red: 149/255.0, green: 152/255.0, blue: 153/255.0, alpha: 1.0)
            
        }

        cell.lblDate.text = arrAllDate[indexPath.row]
        cell.lblWeekDayName.text = arrAllWeekDayName[indexPath.row]
            
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize
    {
        return CGSize(width: collectionView.frame.width/7, height: 45)
        // return CGSize(width: collectionView.frame.width/4 - 10, height: 40)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath)
    {
        
        if self.arrSelectedDate.contains(indexPath.row)
        {
            let myIndex = self.arrSelectedDate.firstIndex(of: indexPath.row)
            self.arrSelectedDate.remove(at: myIndex!)
        }
        else
        {
            self.arrSelectedDate.append(indexPath.row)
        }
        self.CollectionViewOutlet.reloadData()
    }
    
    //MARK: - Uicollection ViewDelegate and DataSource.........
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int
    {
        if tableView.tag == 100
        {
            return 5
        }
        else
        {
            return 3
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell
    {
        if tableView.tag == 100
        {
            if indexPath.row == 0
            {
                let cell = tableView.dequeueReusableCell(withIdentifier: "CouponTblCell") as! CouponTblCell
                return cell
            }
            else
            {
                let cell = tableView.dequeueReusableCell(withIdentifier: "RestaurantTblCell") as! RestaurantTblCell
                cell.TblRestaurantMenu.delegate = self
                cell.TblRestaurantMenu.dataSource = self
                
                cell.imgRestaurant.layer.cornerRadius = 8
               // cell.imgRestaurant.clipsToBounds = true
                cell.imgRestaurant.layer.masksToBounds = true
                
                return cell
            }
        }
        else
        {
            let cell = tableView.dequeueReusableCell(withIdentifier: "MenuTblCell") as! MenuTblCell
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat
    {
        if tableView.tag == 100
        {
            if indexPath.row == 0
            {
                return 75
            }
            else
            {
                return 450
            }
        }
        else
        {
            return 55
        }
    }
}



//MARK:- Convert Date Format like dd/mm/yyy to d/m/yy
extension String {
    
    func convertDatetring_TopreferredFormat(currentFormat: String, toFormat : String) ->  String {
        let dateFormator = DateFormatter()
        dateFormator.dateFormat = currentFormat
        let resultDate = dateFormator.date(from: self)
        dateFormator.dateFormat = toFormat
        return dateFormator.string(from: resultDate!)
    }
    
}
