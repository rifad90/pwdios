//
//  UpdateViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 01/12/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class UpdateViewController: UIViewController {

    @IBOutlet weak var updateBtn: UIButton!
    var loadingalert :  UIAlertController!
    @IBOutlet weak var loading: UIActivityIndicatorView!
    var officers = [Officer]()
    var zones = [Zone]()
    var circles = [Circle]()
    var divisions = [Division]()
    let urls: ReqUrls? = nil
    
    let zoneData = "http://bcspwea.com.bd/pwd/zonedataretrive.php"
    let circleUrl = "http://bcspwea.com.bd/pwd/circledataretrieve.php"
    let divisionUrl = "http://bcspwea.com.bd/pwd/divisiondataretrieve.php"
    
    @IBAction func onUpdateClick(_ sender: Any) {
        let check = NetworkCheck()
        
        officers = [Officer]()
        zones = [Zone]()
        circles = [Circle]()
        divisions = [Division]()
        
        if check.isInternetAvailable(){
            hide(view: updateBtn)
            show(view: loading)
            getOfficersData()
            getZoneData()
            getCircleData()
            getDivisionData()
        }else{
            showAlertButtonTapped()
        }
        
    }
    
    func isFirstTime()->Bool{
        if UserDefaults.standard.object(forKey: "Officer") as? Data == nil{
            return true
        }
        return false
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        hide(view: loading)
        
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        let check = NetworkCheck()
        let  isNew = UserDefaults.standard.integer(forKey: "update")
        
        if isFirstTime() || isNew == 1{
            if check.isInternetAvailable(){
                loadingalert = displaySignUpPendingAlert()
                hide(view: updateBtn)
                show(view: loading)
                getOfficersData()
                
            }else{
                showAlertButtonTapped()
            }
        }
        
    }

    func displaySignUpPendingAlert() -> UIAlertController {
        //create an alert controller
        let pending = UIAlertController(title: "    ", message: "\n Please wait \n It may take few minutes.", preferredStyle: .alert)
        
        //create an activity indicator
        let indicator = UIActivityIndicatorView(frame: pending.view.bounds)
        indicator.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        indicator.color = UIColor.green
        
        let text = UILabel()
        text.text = "Loading, it may take few minutes!!"
        text.textColor = UIColor.green
        
        //add the activity indicator as a subview of the alert controller's view
        pending.view.addSubview(indicator)
        pending.view.addSubview(text)
        
        indicator.isUserInteractionEnabled = false // required otherwise if there buttons in the UIAlertController you will not be able to press them
        indicator.startAnimating()
        
        self.present(pending, animated: true, completion: nil)
        
        return pending
    }
    
    
    func hide(view : UIView){
        view.isHidden = true
    }
    
    func show(view : UIView){
        view.isHidden = false
    }

    func showAlertButtonTapped() {
        
        // create the alert
        let alert = UIAlertController(title: "No Internet Connection", message: "Make sure your device is connected to the internet", preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        alert.addAction(UIAlertAction(title: "OK", style: UIAlertActionStyle.default, handler: nil))
        
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    
    
    func getDivisionData(){
        print("division")
        let session = URLSession.shared
        let url = URL(string: (divisionUrl))!
        
        session.dataTask(with: url) {(data, response, error) in
            if let responseData = data {
                do{
                    let json = try JSONSerialization.jsonObject(with: responseData, options: JSONSerialization.ReadingOptions.allowFragments)
                    
                    if let dict = json as? NSDictionary{
                        if let res = dict["results"] as? NSArray{
                            for off in res{
                                if let off = off as? NSDictionary{
                                    self.assignDivisionValue(division:off)
                                }else{
                                    print("Not officers")
                                }
                            }
                            
                            let divisionData = NSKeyedArchiver.archivedData(withRootObject: self.divisions)
                            
                            UserDefaults.standard.set(divisionData, forKey: "Division")
                            UserDefaults.standard.synchronize()
                            UserDefaults.standard.set(0, forKey: "update")
                            UserDefaults.standard.synchronize()
                        }else{
                            print("Failed")
                        }
                        var today = self.getTodayString()
                        var date = today.split(separator: " ")
                        UserDefaults.standard.set(date[0], forKey: "date")
                        UserDefaults.standard.synchronize()
                        UserDefaults.standard.set(date[1], forKey: "time")
                        UserDefaults.standard.synchronize()
                        if let tabItems = self.tabBarController?.tabBar.items as NSArray?
                        {
                            // In this case we want to modify the badge number of the third tab:
                            let tabItem = tabItems[2] as! UITabBarItem
                            tabItem.badgeValue = nil
//                            self.updateAlert()
                        }
                        self.show(view: self.updateBtn)
                        self.hide(view: self.loading)
                        if self.loadingalert != nil{
                           try self.loadingalert.dismiss(animated: true, completion: nil)
                        }
                        if UserDefaults.standard.integer(forKey: "first") == 1{
                        self.tabBarController?.selectedIndex = 0
                        }
                        
                        
                    }
                }catch{
                    print("Could not serialize")
                }catch{
                    print("NUll")
                }
            }
            }.resume()
    }
    
    
    func getTodayString() -> String{
        
        let date = Date()
        let calender = Calendar.current
        let components = calender.dateComponents([.year,.month,.day,.hour,.minute,.second], from: date)
        
        let year = components.year
        let month = components.month
        let day = components.day
        var hour = components.hour
        let minute = components.minute
        let second = components.second
        var hourS = ""
        if hour! < 10{
             hourS = "0" + String(hour!)
        }else{
            hourS = String(hour!)
        }
        let today_string = String(year!) + "-" + String(month!) + "-" + String(day!) + " " + (hourS)  + ":" + String(minute!)
        
        return today_string
        
    }
    
    func assignDivisionValue(division:NSDictionary){
        divisions.append(Division(Id: division.value(forKey: "Id") as! String, Division_Name: division.value(forKey: "Division_Name") as! String,Division_Circle: division.value(forKey: "Division_Circle") as! String))
    }
    
    func getCircleData(){
        
        let session = URLSession.shared
        let url = URL(string: (circleUrl))!
        
        print("Circle")
        
        session.dataTask(with: url) {(data, response, error) in
            if let responseData = data {
                do{
                    let json = try JSONSerialization.jsonObject(with: responseData, options: JSONSerialization.ReadingOptions.allowFragments)
                    
                    if let dict = json as? NSDictionary{
                        if let res = dict["results"] as? NSArray{
                            for off in res{
                                if let off = off as? NSDictionary{
                                    self.assignCircleValue(circle:off)
                                }else{
                                    print("Not officers")
                                }
                            }
                            let circleData = NSKeyedArchiver.archivedData(withRootObject: self.circles)
                            
                            UserDefaults.standard.set(circleData, forKey: "Circle")
                            UserDefaults.standard.synchronize()
                            self.getDivisionData()
                        }else{
                            print("Failed")
                        }
                    }
                }catch{
                    print("Could not serialize")
                }
            }
            }.resume()
    }
    
    func assignCircleValue(circle:NSDictionary){
        circles.append(Circle(Id: circle.value(forKey: "Id") as! String, Circle_Name: circle.value(forKey: "Circle_Name") as! String,Circle_Zone: circle.value(forKey: "Circle_Zone") as! String))
        print("Circle IN")

    }
    
    func getZoneData(){
        
        let session = URLSession.shared
        let url = URL(string: (zoneData))
        
        session.dataTask(with: url!) {(data, response, error) in
            if let responseData = data {
                do{
                    let json = try JSONSerialization.jsonObject(with: responseData, options: JSONSerialization.ReadingOptions.allowFragments)
                    
                    if let dict = json as? NSDictionary{
                        if let res = dict["results"] as? NSArray{
                            for off in res{
                                if let off = off as? NSDictionary{
                                    self.assignZoneValue(zone:off)
                                }else{
                                    print("No officers")
                                }
                            }
                            
                            let zoneData = NSKeyedArchiver.archivedData(withRootObject: self.zones)
                            
                            UserDefaults.standard.set(zoneData, forKey: "Zone")
                            UserDefaults.standard.synchronize()
                            self.getCircleData()
                        }else{
                            print("Failed")
                        }
                    }
                }catch{
                    print("Could not serialize")
                }
            }
            }.resume()
    }
    
    func assignZoneValue(zone:NSDictionary){
        zones.append(Zone(Id: zone.value(forKey: "Id") as! String, Zone_Name: zone.value(forKey: "Zone_Name") as! String))
    }
    
    func getOfficersData(){
        let officeData = "http://bcspwea.com.bd/pwd/"+"officer_data_retrive.php"
        let session = URLSession.shared
        let url = URL(string: (officeData))
        session.dataTask(with: url!) {(data, response, error) in
            if let responseData = data {
                do{
                    let json = try JSONSerialization.jsonObject(with: responseData, options: JSONSerialization.ReadingOptions.allowFragments)
                    
                    if let dict = json as? NSDictionary{
                        if let res = dict["results"] as? NSArray{
                            for off in res{
                                if let off = off as? NSDictionary{
                                
                                    self.assignOfficersValue(officer:off)
                                }else{
                                    //print("Not officers")
                                }
                            }
                            
                            let officerData = NSKeyedArchiver.archivedData(withRootObject: self.officers)
                            
                            UserDefaults.standard.set(officerData, forKey: "Officer")
                            UserDefaults.standard.synchronize()
                            self.getZoneData()

                        }else{
                            print("Failed")
                        }
                    }
                }catch{
                    print("Could not serialize")
                }
            }
            }.resume()
    }
    
    func assignOfficersValue(officer:NSDictionary){
        var data: Data! = Data()
        let url = officer.value(forKey: "Image") as! String
        
//        if url.contains("h") && !url.contains("\n"){
//            //print("url" ,url,"end")
//            do{
//            if  let imgUrl = try NSURL(string: url)! as? URL {
//
////                data = try NSData(contentsOf: imgUrl as URL)! as Data
//    //            imageData = UIImagePNGRepresentation(UIImage(data: data! as Data )!)
//            }
//            }catch{
//                print("error")
//            }
//        }
        officers.append(Officer(userId: officer.value(forKey: "userId") as! String,
                                SN: officer.value(forKey: "SN") as! String,
                                Name: officer.value(forKey: "Name") as! String,
                                Batch: officer.value( forKey: "Batch") as! String,
                                Designation: officer.value(forKey: "Designation") as! String,
                                Sub_cadre: officer.value(forKey: "Sub_cadre") as! String,
                                Zone: officer.value(forKey: "Zone") as! String,
                                Circle: officer.value(forKey: "Circle") as! String,
                                Division: officer.value(forKey: "Division") as! String,
                                Sub_division: officer.value(forKey: "Sub_division") as! String,
                                DOB: officer.value(forKey: "DOB") as! String,
                                HomeDistrict: officer.value( forKey: "HomeDistrict") as! String,
                                Blood: officer.value(forKey: "Blood") as! String,
                                OfficialEmail: officer.value(forKey: "OfficialEmail") as! String,
                                PersonalEmail: officer.value(forKey: "PersonalEmail") as! String,
                                OffcialNumber: officer.value(forKey: "OffcialNumber") as! String,
                                Fax: officer.value(forKey: "Fax") as! String,
                                OfficialMobileNumber: officer.value(forKey: "OfficialMobileNumber") as! String,
                                PersonalMobile: officer.value(forKey: "PersonalMobile") as! String,
                                Date: officer.value(forKey: "Date") as! String,
                                Image: data,
                                PersonalNumberOfficel: officer.value(forKey: "PersonalNumberOfficel") as! String,
                                Time: officer.value(forKey: "Time") as! String,
                                UpdateDate: officer.value(forKey: "UpdateDate") as! String,
                                ImageUrl: url ))
    }
    


}
