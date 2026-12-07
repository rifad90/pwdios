//
//  FirstViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 11/11/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit
import SystemConfiguration



class FirstViewController: UIViewController {
    
    var officers = [Officer]()
    var zones = [Zone]()
    var circles = [Circle]()
    var divisions = [Division]()
    let urls: ReqUrls? = nil
    @IBOutlet weak var versionLbl: UILabel!
    
    @IBOutlet weak var lastUpdLbl: UILabel!
    @IBAction func clickUsers(_ sender: Any) {
        var isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        
        if isLoggedIn{
            performSegue(withIdentifier: "loggedIn", sender: self)
        }else{
            UserDefaults.standard.set("phonebook", forKey: "afterLogin")
            UserDefaults.standard.synchronize()
//            var vcs = [UIViewController]()
//            vcs.append(OfficerDetailsViewController())
//            vcs.append(SecondViewController())
            self.tabBarController?.selectedIndex = 1
//            self.tabBarController?.setViewControllers(vcs, animated: true)
            //performSegue(withIdentifier: "notLoggedIn", sender: self)
        }
    }
    
    let zoneData = "http://bcspwea.com.bd/pwd/zonedataretrive.php"
    let circleUrl = "http://bcspwea.com.bd/pwd/circledataretrieve.php"
    let divisionUrl = "http://bcspwea.com.bd/pwd/divisiondataretrieve.php"
    var updateCheckUrl = "http://bcspwea.com.bd/pwd/update_request.php"

    override func viewDidLoad() {
        super.viewDidLoad()
        UserDefaults.standard.set("", forKey: "ID")
        UserDefaults.standard.synchronize()
        
        
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        let check = NetworkCheck()
//        if check.isInternetAvailable(){
        let versionNumber = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as! String
        let lstUpld = UserDefaults.standard.object(forKey: "date") as? String
        versionLbl.text = "Version : " + versionNumber
        if lstUpld != nil{
            lastUpdLbl.text = "Last Updated: " + lstUpld!
        }
        if isFirstTime(){
            UserDefaults.standard.set(1, forKey: "first")
            UserDefaults.standard.synchronize()
            self.tabBarController?.selectedIndex = 2
        }else{
            checkUpdate()
        }
        UserDefaults.standard.set("profile", forKey: "afterLogin")
        UserDefaults.standard.synchronize()
    }
    
    func isFirstTime()->Bool{
        if UserDefaults.standard.object(forKey: "Officer") as? Data == nil{
            return true
        }
        return false
    }
    
    func updateAlert() {
        
        // create the alert
        let alert = UIAlertController(title: "Update", message: "New Update Available", preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        alert.addAction(UIAlertAction(title: "Update", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in
            //print("update")
            
            UserDefaults.standard.set(1, forKey: "update")
            UserDefaults.standard.synchronize()
            self.tabBarController?.selectedIndex = 2}))
        alert.addAction(UIAlertAction(title: "Later", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in }))
        
        
        // show the alert
        present(alert, animated: true, completion: nil)
    }
    
    func showAlertButtonTapped() {
        
        // create the alert
        let alert = UIAlertController(title: "Connection error!!", message: "No Internet Connection", preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        alert.addAction(UIAlertAction(title: "OK", style: UIAlertActionStyle.default, handler: nil))
        
        
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    

    
    func checkUpdate(){
        let session = URLSession.shared
        let updateCheckUrl1 = self.updateCheckUrl + "?date="+UserDefaults.standard.string(forKey: "date")! + "&time=" + UserDefaults.standard.string(forKey: "time")!
        let url = URL(string: (updateCheckUrl1))!
        print(updateCheckUrl1)
//        showlink(url: updateCheckUrl1)
        session.dataTask(with: url) {(data, response, error) in
            if let responseData = data {
                do{
                    let json = try JSONSerialization.jsonObject(with: responseData, options: JSONSerialization.ReadingOptions.allowFragments)
                    
                    if let dict = json as? NSDictionary{
                        
                        if let res = dict["success"] as? Int{
                            print(res)
                            if res == 1{
                                if let tabItems = self.tabBarController?.tabBar.items as NSArray?
                            {
                                // In this case we want to modify the badge number of the third tab:
                                let tabItem = tabItems[2] as! UITabBarItem
                                tabItem.badgeValue = "*"
                            }
                                self.updateAlert()

                            }
                        }
                    }
                }catch{
                    print("Could not serialize")
                }
            }
            }.resume()
    }
    
    
    func getDivisionData(){
        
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
    
    func assignDivisionValue(division:NSDictionary){
        divisions.append(Division(Id: division.value(forKey: "Id") as! String, Division_Name: division.value(forKey: "Division_Name") as! String,Division_Circle: division.value(forKey: "Division_Circle") as! String))
    }
    
    func getCircleData(){
        
        let session = URLSession.shared
        let url = URL(string: (circleUrl))!
        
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

     


}

