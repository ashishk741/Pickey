//
//  Extension+Controller.swift
//  Rombot
//
//  Created by New Idea Technology on 1/15/18.
//  Copyright © 2018 Anveshan It Solutions. All rights reserved.
//

import Foundation
import UIKit
import AVFoundation
import Photos


typealias addressCompletion = (_: String) -> Void

private var AssociatedObjectHandle: UInt8 = 0
var context = CIContext(options: nil)

// MARK: - Used to scale UIImages use for exact size of image (line no. 42)
extension UIImage
{
    
    func scaleTo(_ newSize: CGSize) -> UIImage {
        UIGraphicsBeginImageContextWithOptions(newSize, false, 0.0)
        self.draw(in: CGRect(x: 0, y: 0, width: newSize.width, height: newSize.height))
        let newImage: UIImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return newImage
    }
}

extension UIViewController {
    
    var appDelegate : AppDelegate
    {
        return UIApplication.shared.delegate as! AppDelegate
    }
    
    

    func navigationBarWithBackButton(strTitle : String, leftbuttonImageName : String)
    {
        
//        self.navigationItem.title = strTitle
//        self.navigationController?.navigationBar.isOpaque = false
//        self.navigationController?.navigationBar.isHidden = false
//        self.navigationController?.navigationBar.shadowImage = UIImage()
//        self.navigationController?.navigationBar.isTranslucent = true
        
        self.navigationItem.title = strTitle
        self.navigationController?.navigationBar.isHidden = false
        
        UINavigationBar.appearance().tintColor = UIColor(red: 81/255, green: 81/255, blue: 81/255, alpha: 1.0)
        var sel: Selector!
        if (leftbuttonImageName == "back" || leftbuttonImageName == "back_01")
        {
            sel = #selector(methodBack(_:))
        }
        let menuButton : UIBarButtonItem = UIBarButtonItem.init(image: UIImage.init(named: leftbuttonImageName)?.scaleTo(CGSize(width: 23, height: 15)).withRenderingMode(.alwaysOriginal), style: .plain, target: self, action: sel)
        self.navigationItem.leftBarButtonItem = menuButton
    }
    
    @objc func methodBack(_ sender : UIButton)
    {
        self.view.endEditing(true)
        self.navigationController?.popViewController(animated: true)
    }
    
    func blurEffect(Image: UIImageView) {
        
        let currentFilter = CIFilter(name: "CIGaussianBlur")
        let beginImage = CIImage(image: Image.image!)
        currentFilter!.setValue(beginImage, forKey: kCIInputImageKey)
        currentFilter!.setValue(4, forKey: kCIInputRadiusKey)
        
        let cropFilter = CIFilter(name: "CICrop")
        cropFilter!.setValue(currentFilter!.outputImage, forKey: kCIInputImageKey)
        cropFilter!.setValue(CIVector(cgRect: beginImage!.extent), forKey: "inputRectangle")
        
        let output = cropFilter!.outputImage
        let cgimg = context.createCGImage(output!, from: output!.extent)
        let processedImage = UIImage(cgImage: cgimg!)
        Image.image = processedImage
    }
    
    func addInputAccessoryForTextFields(textFields: [UITextField], dismissable: Bool = true, previousNextable: Bool = false)
    {
        for (index, textField) in textFields.enumerated() {
            let toolbar: UIToolbar = UIToolbar()
            toolbar.sizeToFit()
            
            var items = [UIBarButtonItem]()
            if previousNextable {
                let previousButton = UIBarButtonItem(image: UIImage(named: "Previous"), style: .plain, target: nil, action: nil)
                previousButton.width = 50
                if textField == textFields.first {
                    previousButton.isEnabled = false
                } else {
                    previousButton.target = textFields[index - 1]
                    previousButton.action = #selector(UITextField.becomeFirstResponder)
                }
                
                let nextButton = UIBarButtonItem(image: UIImage(named: "Next"), style: .plain, target: nil, action: nil)
                nextButton.width = 50
                if textField == textFields.last {
                    nextButton.isEnabled = false
                } else {
                    nextButton.target = textFields[index + 1]
                    nextButton.action = #selector(UITextField.becomeFirstResponder)
                }
                
                items.append(contentsOf: [previousButton, nextButton])
            }
            
            let spacer = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
            let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: view, action: #selector(UIView.endEditing))
            items.append(contentsOf: [spacer, doneButton])
            
            toolbar.setItems(items, animated: false)
            textField.inputAccessoryView = toolbar
        }
    }
    
    func addInputAccessoryForTextView(textViews: [UITextView], dismissable: Bool = true, previousNextable: Bool = false)
    {
        for (index, textView) in textViews.enumerated() {
            let toolbar: UIToolbar = UIToolbar()
            toolbar.sizeToFit()
            
            var items = [UIBarButtonItem]()
            if previousNextable {
                let previousButton = UIBarButtonItem(image: UIImage(named: "Previous"), style: .plain, target: nil, action: nil)
                previousButton.width = 50
                if textView == textViews.first {
                    previousButton.isEnabled = false
                } else {
                    previousButton.target = textViews[index - 1]
                    previousButton.action = #selector(UITextField.becomeFirstResponder)
                }
                
                let nextButton = UIBarButtonItem(image: UIImage(named: "Next"), style: .plain, target: nil, action: nil)
                nextButton.width = 50
                if textView == textViews.last {
                    nextButton.isEnabled = false
                } else {
                    nextButton.target = textViews[index + 1]
                    nextButton.action = #selector(UITextField.becomeFirstResponder)
                }
                
                items.append(contentsOf: [previousButton, nextButton])
            }
            
            let spacer = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
            let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: view, action: #selector(UIView.endEditing))
            items.append(contentsOf: [spacer, doneButton])
            
            toolbar.setItems(items, animated: false)
            textView.inputAccessoryView = toolbar
        }
    }

    // show alert controller
    func onShowAlertController(title : String?,message : String?,strbtntitle:String?)
    {
        
        let alertVC = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let alertAction = UIAlertAction(title: strbtntitle, style: .cancel, handler: nil)
        alertVC.addAction(alertAction)
        self.present(alertVC, animated: true, completion: nil)
        
    }
    
    func isValidEmail(testStr:String) -> Bool
    {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: testStr)
    }
    
    func isPasswordValid(testStr:String) -> Bool{
        let passwordTest = NSPredicate(format: "SELF MATCHES %@", "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[d$@$!%*?&#])[A-Za-z\\dd$@$!%*?&#]{8,}")
        return passwordTest.evaluate(with: testStr)
    }
 /*
    func showActivity(text : String)
    {
        let viewTemp = activityView()
        viewTemp.frame = (appDelegate.window?.bounds)!
        viewTemp.backgroundColor = UIColor.init(red: 0.0/255.0, green: 0.0/255.0, blue: 0.0/255.0, alpha: 0.4)
        viewTemp.showHudFor(view: viewTemp, withText: text)
        self.view.addSubview(viewTemp)
    }
    
    func hideActivity()
    {
        for view in self.view.subviews
        {
            if view is activityView
            {
                view.removeFromSuperview()
            }
        }
    }
    
    func windowShowActivity(text : String)
    {
        let viewTemp = activityView()
        viewTemp.frame = (appDelegate.window?.bounds)!
        viewTemp.backgroundColor = UIColor.init(red: 0.0/255.0, green: 0.0/255.0, blue: 0.0/255.0, alpha: 0.4)
        viewTemp.showHudFor(view: viewTemp, withText: text)
        appDelegate.window?.addSubview(viewTemp)
    }
    
    func hideActivityFromWindow(){
        if let window = self.appDelegate.window {
            for view in window.subviews {
                if view is activityView {
                    view.removeFromSuperview()
                }
            }
        }
    }
    
  */
    func onShowAlertController(title : String?,message : String?)
    {
        let alertVC = UIAlertController(title: "", message: message, preferredStyle: .alert)
        let alertAction = UIAlertAction(title: "OK", style: .cancel, handler: nil)
        alertVC.addAction(alertAction)
        self.present(alertVC, animated: true, completion: nil)
    }
    
    func checkCameraPermission(completionHandler:@escaping (Bool) -> ())
    {
        if AVCaptureDevice.authorizationStatus(for: AVMediaType.video) ==  AVAuthorizationStatus.authorized {
            completionHandler(true)
            // Already Authorized
        } else {
            AVCaptureDevice.requestAccess(for: AVMediaType.video, completionHandler: { (granted: Bool) -> Void in
                if granted == true {
                    completionHandler(true)
                    // User granted
                } else {
                    //                    self.TabLogin.selectedIndex = self.selectTab
                    completionHandler(false)
                    let alert:UIAlertController=UIAlertController(title: "Permissions", message: "Camera permission is not granted. Go to settings and allow app to access your Camera.", preferredStyle: UIAlertController.Style.alert)
                    
                    let settingsAction = UIAlertAction(title: "Settings", style: .default) { (_) -> Void in
                        guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
                            return
                        }
                        
                        if UIApplication.shared.canOpenURL(settingsUrl) {
                            if #available(iOS 10.0, *) {
                                UIApplication.shared.open(settingsUrl, completionHandler: { (success) in
                                    print("Settings opened: \(success)") // Prints true
                                })
                            } else {
                                // Fallback on earlier versions
                            }
                        }
                    }
                    alert.addAction(settingsAction)
                    let cancelAction = UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel)
                    {
                        UIAlertAction in
                        
                    }
                    // Add the actions
                    alert.addAction(cancelAction)
                    self.appDelegate.window?.rootViewController?.present(alert, animated: true, completion: nil)
                    // User Rejected
                }
            })
        }
    }
    
    func checkGalleryPermission(completionHandler:@escaping (Bool) -> ())
    {
        let status: PHAuthorizationStatus = PHPhotoLibrary.authorizationStatus()
        // check the status for PHAuthorizationStatusAuthorized or ALAuthorizationStatusDenied e.g
        if status == PHAuthorizationStatus.notDetermined
        {
            PHPhotoLibrary.requestAuthorization({ (statusinner) in
                if statusinner != PHAuthorizationStatus.authorized {
                    //show alert for asking the user to give permission
                    completionHandler(false)
                    let alert:UIAlertController=UIAlertController(title: "Permissions", message: "Gallery permission is not granted. Go to settings and allow app to access your gallery.", preferredStyle: UIAlertController.Style.alert)
                    
                    let settingsAction = UIAlertAction(title: "Settings", style: .default) { (_) -> Void in
                        guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
                            return
                        }
                        
                        if UIApplication.shared.canOpenURL(settingsUrl) {
                            if #available(iOS 10.0, *) {
                                UIApplication.shared.open(settingsUrl, completionHandler: { (success) in
                                    print("Settings opened: \(success)") // Prints true
                                })
                            } else {
                                // Fallback on earlier versions
                            }
                        }
                    }
                    alert.addAction(settingsAction)
                    let cancelAction = UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel)
                    {
                        UIAlertAction in
                    }
                    // Add the actions
                    alert.addAction(cancelAction)
                    self.appDelegate.window?.rootViewController?.present(alert, animated: true, completion: nil)
                }
                else
                {
                    completionHandler(true)
                }
            })
        }
        else if status != PHAuthorizationStatus.authorized {
            //show alert for asking the user to give permission
            completionHandler(false)
            let alert:UIAlertController=UIAlertController(title: "Permissions", message: "App doesn't have gallery access permissions. Please go to settings and allow for gallery access permissions.", preferredStyle: UIAlertController.Style.alert)
            
            let settingsAction = UIAlertAction(title: "Settings", style: .default) { (_) -> Void in
                guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
                    return
                }
                
                if UIApplication.shared.canOpenURL(settingsUrl) {
                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(settingsUrl, completionHandler: { (success) in
                            print("Settings opened: \(success)") // Prints true
                        })
                    } else {
                        // Fallback on earlier versions
                    }
                }
            }
            alert.addAction(settingsAction)
            let cancelAction = UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel)
            {
                UIAlertAction in
            }
            // Add the actions
            alert.addAction(cancelAction)
            self.appDelegate.window?.rootViewController?.present(alert, animated: true, completion: nil)
        }
        else
        {
            completionHandler(true)
        }
    }
    
    func jsonString(Object: Any) -> String?
    {
        if let objectData = try? JSONSerialization.data(withJSONObject: Object, options: JSONSerialization.WritingOptions(rawValue: 0))
        {
            let objectString = String(data: objectData, encoding: .utf8)
            return objectString
        }
        
        return nil
    }
    
    func jsonValue(from: String) -> [String: Any]? {
        if let data = from.data(using: .utf8) {
            do {
                return try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
            } catch {
                print(error.localizedDescription)
            }
        }
        return nil
    }
}

/*

class activityView: UIView
{

    func showHudFor(view:UIView, withText strText:String)
    {

        let viewContainer : UIView = UIView.init(frame: CGRect.init(x: 30, y: (ScreenSize.SCREEN_HEIGHT/2) - 100, width: (ScreenSize.SCREEN_WIDTH) - 60, height: 200))

        let rectFrame : CGRect = CGRect.init(x: (viewContainer.frame.size.width/2)-30, y: (viewContainer.frame.size.height/2)-58, width: 60, height: 60)

        let objAJProgressView = AJProgressView()


        // Pass your image here which will come in centre of ProgressView

        // Pass the colour for the layer of progressView
        objAJProgressView.firstColor = UIColor.white

        // If you  want to have layer of animated colours you can also add second and third colour
        objAJProgressView.secondColor = UIColor.white
        objAJProgressView.thirdColor = UIColor.white

        // Set duration to control the speed of progressView
        objAJProgressView.duration = 3.0

        // Set width of layer of progressView
        objAJProgressView.lineWidth = 4.0

        //Set backgroundColor of progressView
        objAJProgressView.bgColor =  UIColor.black.withAlphaComponent(0.2)

        objAJProgressView.show()

        viewContainer.backgroundColor = UIColor.white

        self.addSubview(objAJProgressView)
}
}
 */

