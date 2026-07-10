//
//  LocationVC.swift
//  Pickey
//
//  Created by Sunil Pradhan on 18/11/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import UIKit
import GoogleMaps

class LocationVC: UIViewController {

    @IBOutlet weak var txtLandmark: UITextField!
    @IBOutlet weak var txtHouseNo: UITextField!
    @IBOutlet weak var lblFullAddress: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var MapView: GMSMapView!
    
    @IBOutlet weak var viewHome: UIView!
    @IBOutlet weak var imgHome: UIImageView!
    @IBOutlet weak var lblHome: UILabel!
    
    @IBOutlet weak var viewWork: UIView!
    @IBOutlet weak var imgWork: UIImageView!
    @IBOutlet weak var lblWork: UILabel!
    
    @IBOutlet weak var viewOther: UIView!
    @IBOutlet weak var imgOther: UIImageView!
    @IBOutlet weak var lblOther: UILabel!
    
    override func viewDidLoad()
    {
        super.viewDidLoad()
        
        let camera = GMSCameraPosition.camera(withLatitude: self.appDelegate.lat, longitude: self.appDelegate.long, zoom: 6.0)
        let mapView = GMSMapView.map(withFrame: CGRect.zero, camera: camera)
        MapView = mapView
        
        // Creates a marker in the center of the map.
        let marker = GMSMarker()
        marker.position = CLLocationCoordinate2D(latitude: self.appDelegate.lat, longitude: self.appDelegate.long)
        marker.title = "Sydney"
        marker.snippet = "Australia"
        marker.map = mapView
        
        addInputAccessoryForTextFields(textFields: [txtHouseNo, txtLandmark], dismissable: true, previousNextable: true)

    }
    
    @IBAction func btnChange(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnHome(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnWork(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnOther(_ sender: UIButton)
    {
        
    }
    
    @IBAction func btnSaveAndContinue(_ sender: UIButton)
    {
        
    }
}
