//
//  Constant.swift
//  HPD
//
//  Created by saurabh on 25/03/19.
//  Copyright © 2019 Sunil Pradhan. All rights reserved.
//

import Foundation
import UIKit

struct ScreenSize {
    static let SCREEN_WIDTH         = UIScreen.main.bounds.size.width
    static let SCREEN_HEIGHT        = UIScreen.main.bounds.size.height
    
}

//MARK:- Facebook Account..............

//Live
//user name:edisonmarzan30@yahoo.com
//password:Marzan30

//Demo
//testingavinash12@gmail.Com
//avi@123


//MARK:- GoogleSignIn Acoount..............

//Live
//user name:marzan.dev@gmail.com
//password:dev@admin2018

//Demo
//testingavinash12@gmail.com
//avinash123


let kGoogleSignInKey          = "459176912260-s7s7im0ro54nlhhcbf322h6d9lcu5jr4.apps.googleusercontent.com"

//"329771554237-97f5dlhf2svamvtmm82k8blu6vko8fha.apps.googleusercontent.com"

let kGoogleApiKey             = "AIzaSyB2ci75I_EnGeirpaCVq-cyjU5z_ZnWpp8"  //Epic google place id

//"AIzaSyAb9bLMt_qihfdTpDKD4FcwD3lFXRIUe1E"
//"AIzaSyCd0-X6yyKlDn2aox4i1yVKAUBCxU3EVNk"
let kAppName                  = "Picky"

//MARK:- LocalHost URL

let Base_URL = "http://demo2server.com/ppd/api/"    // "http://192.168.0.228/ppd/api/"
let image_URL = "http://demo2server.com//ppd/"
let termsURL = "http://demo2server.com/ppd/"

//let Base_URL = "http://homepad.ph/api/"
//let image_URL = "http://homepad.ph/"
//let termsURL = "http://homepad.ph/"

//MARK:- Constant For Cells
let kCellForSettingVc = "CellForSettingVc"
let kCellNotification = "CellNotification"
let kCellOfAgents  =  "CellOfAgents"
let kCellOfNewsDetails =  "CellOfNewsDetails"
let kCellIOfEnquiry  =  "CellIOfEnquiry"
let kCellPropertyDetail =  "CellPropertyDetail"
let kCellOfPropertyImages = "CellOfPropertyImages"

//MARK:- Server Keys
let kServerTokenKey         = "token"
let kResponseDataStatus     = "status"
let kResponseDataDict       = "data"
let kRequestDataDict        = "request_data"
let kCurrentUser            = "currentUser"
let kRestaurent             = "restaurent"
let kLoginCheck             = "isLogin"
let kMessage                = "message"
let kDeActive               = "deactive"
let kUnauthenticated        = "unauthenticated"
let kUserStatus             = "user_status"

let kAgents                  = "agents"
let kAmenities               = "amenities"

let kFeaturedProperty        = "featured"
let kBanner                  = "banner"
let kMedia                   = "media"
let kBusinessDetail          = "business_detail"
let kBusinessName            = "business_name"
let kLocation                = "location"
let kUrl                     = "url"
let ktitle                   = "title"

let kBuyPro                  = "buy_property"
let kRentPro                  = "rent_property"
let kPGPro                  = "pg_property"










//MARK:- Maximum Limit Of UITextFeilds
let kMobileNoLength         = 15
let kEmailLength            = 50
let kOTPVerificationLength  = 1
let kPasswordLength         = 20
let kUsernameLength         = 25

//MARK:- Internet Validtaion Message
let kNoInternetConnection = "No Internet Connection"
let kInternetError = "Please check your internet connetion"
let kLocationAccess = "Location access is not granted. Please change access from settings."

let kMethodCheckUser        = "check-user"
let kMethodSignUp           = "signup"
let kMethodLogin            = "login"
let kMethodForgot           = "forgot-password"
let kMethodChangePassword   = "change-password"
let kMethodOTPVerify        = "otp-verify"
let kMethodLogOut           = "logout"
let kMethodEditProfile      = "update-profile"
let kMethodResetPassword    = "update-password"
let kMethodGetProfile       = "get-profile"
let kMethodCheckSocial      = "check-social"

let kMethodDeshBordApi      = "dashboard"
let kAllFeaturedApi         = "all-featured"
let kPopularAgentApi        = "all-agents"
let kAgentDetailsApi        = "agent-info"
let kPropertyDtlsApi        = "property-info"

let kSendEnquireApi         = "send-enquiry"
let kSearchProperty         = "search-property"
let kMethodSendContactApi   = "send-contact"
let kMethodGetContactApi    = "contact"

let kNEWSApi                = "news"
let kNEWSDetailsApi         = "news-info"
let kLikeUnlikeApi          = "make-favourite"
let kAllPropertyApi         = "all-property"
let kPropertyTypeApi        = "property-type"
let kMyFaveroiteApi         = "my-favourite"
let kNotifyOnOff            = "is-notify"

let kMethodPropertyInfo     = "property-info"
let kMethodAgentInfo        = "agent-info"
let kMethodnews             = "news"
let kMethodnewsInfo         = "news-info"
let kMethodGetNotifications = "get-notifications"

//MARK:- API Keys
let kSocialID           = "social_id"
let kCountryCode        = "country_code"
let kPhoneNumber        = "phone_number"
let kMobileOTP          = "mobile"
let kName               = "name"
let kFullName           = "fullname"
let kUsername           = "username"
let kEmail              = "email"
let kDeviceType         = "device_type"
let kDeviceName         = "IOS"
let kDeviceId           = "device_id"
let kId                 = "id"
let kPassword           = "password"
let kOtp                = "otp"
let kCurrentPassword    = "current_password"
let kNewPassword        = "new_password"
let kProfileImage       = "profile"
let kGender              = "gender"
let kFacebookUserId     = "facebook_id"
let kInstagramUserId    = "instagram_id"
let kImage              = "image"
let kProfilePicture     = "profile_picture" 
let kImagesId           = "images_id"
let kLatitude           = "lat"
let kLongititude        = "lng"
let kDistance           = "distance"
let kUnit               = "unit"
let kAddress            = "address"
let kSocialId           = "social_id"
let kSocialType         = "social_type"
let kIsPassword         = "is_password"
let kNotifOnOff         = "is_notification"
let kAgentID            = "agent_id"
let kPropertyID         = "property_id"
let kNEWSID             = "news_id"
let kFilterForID        = "for_id"
let kFavUnFav           = "favourite"
let kCreatedAt          = "created_at"
let kType               = "type"
let kNEWS               = "NEWS"
let kTotalPage          = "total"


//MARK:- Registration Screen Validation Message
let emptyMobileNoError      = "Enter your mobile number."
let emptyEmailAddressError  = "Enter your email address."
let validMobileNumberError  = "Mobile number should contain min 7 and max 15 digits."
let validEmail              = "Enter a valid email address."
let emptyMobileNoAndEmailError      = "Enter your email."
let validMobile     = "Mobile number should contain min 7 and max 15 digits."
let emptyPasswordError      = "Enter your password."
let validPasswordError     = "Password should contain at least 8 characters."
let emptyFullNameError      = "Enter your name."
let validFullNameError      = "Enter a valid name."
let emptyCountryCodeError   = "Select your country code."

let emptyMessageError   = "Enter your message."

//MARK:- ResetPassword Screen Validation Message
let emptyResetPasswordError = "Re-enter your password."
let missMatchPasswordError  = "New Password and Confirm New password does not match."

//MARK:- ChangePassword Screen Validation Message
let emptyCurrentPasswordError = "Enter your current password."
let validCurrentPasswordError = "Current password should contain atleast 8 characters."
let emptyNewPasswordError = "Enter your new password."
let validNewPasswordError = "New password should contain atleast 8 characters."
let emptyConfirmPassword    = "Enter confirm new password."
let missMatchPasswordsError = "New password and confirm new password does not match."

let termsAndCondition = "Select Our Terms & Condition"
let selectGender = "Select Gender"
let selectDOBError = "Select Date of Birth"

let emptySMSCodeError       = "Please enter your SMS code."

