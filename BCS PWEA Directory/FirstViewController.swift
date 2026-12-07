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
    @IBOutlet weak var sponsor: UIImageView!
    @IBOutlet weak var sponsor1: UIImageView!
    
    @IBOutlet weak var versionLbl: UILabel!
    @IBOutlet weak var menuButton: UIBarButtonItem!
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
//            self.tabBarController?.selectedIndex = 1
            performSegue(withIdentifier: "toLogin", sender: self)
//            self.tabBarController?.setViewControllers(vcs, animated: true)
            //performSegue(withIdentifier: "notLoggedIn", sender: self)
        }
    }
    
    let zoneData = "http://bcspwea.com.bd/pwd/zonedataretrive.php"
    let circleUrl = "http://bcspwea.com.bd/pwd/circledataretrieve.php"
    let divisionUrl = "http://bcspwea.com.bd/pwd/divisiondataretrieve.php"
    var updateCheckUrl = "http://bcspwea.com.bd/pwd/update_request.php"
    let adminListUrl = "http://bcspwea.com.bd/pwd/news_admin_list.php"

    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.addObserver(self,
                                               selector: Selector(("SomeNotificationAct:")),
                                                         name: NSNotification.Name(rawValue: "SomeNotification"),
                                                         object: nil)
        
        UserDefaults.standard.set("", forKey: "ID")
        UserDefaults.standard.synchronize()
        sideMenu()
        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh.png", img: sponsor)
        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh1.png", img: sponsor1)
        getAdminList()
        
        let token = UserDefaults.standard.string(forKey: "token")
       // print(token)

        
        
    }
    
    func SomeNotificationAct(notification: NSNotification){
        print("segue method")
        self.performSegue(withIdentifier: "notice", sender: self)
        
    }
    
    func sideMenu(){
        
        if revealViewController() != nil{
            menuButton.target = revealViewController()
            menuButton.action = #selector(SWRevealViewController.revealToggle(_:))
            revealViewController()?.rearViewRevealWidth = 275
            
            view.addGestureRecognizer(self.revealViewController().panGestureRecognizer())
        }
        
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
            
            performSegue(withIdentifier: "update", sender: self)
        }else{
            checkUpdate()
        }
        UserDefaults.standard.set("profile", forKey: "afterLogin")
        UserDefaults.standard.synchronize()
        UserDefaults.standard.set(false, forKey: "hide")
        UserDefaults.standard.synchronize()
    }
    
    func isFirstTime()->Bool{
        if UserDefaults.standard.object(forKey: "Officer") as? Data == nil{
            return true
        }
        return false
    }
    
    func updateAlert(msg: String, success: Int) {
        print("Need to update")
        // create the alert
        let alert = UIAlertController(title: "Update", message: msg, preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        if(success == 1){
        alert.addAction(UIAlertAction(title: "Update", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in
            //print("update")
            
            UserDefaults.standard.set(1, forKey: "update")
            UserDefaults.standard.synchronize()
            self.moveToUpdate()
        }))
        }else if(success == 2){
            alert.addAction(UIAlertAction(title: "AppStore", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in
                //print("update")
                
                if let url = URL(string: "itms-apps://itunes.apple.com/app/id1348880808"),
                    UIApplication.shared.canOpenURL(url){
                    if #available(iOS 10.0, *) {
                        UIApplication.shared.open(url, options: [:], completionHandler: nil)
                    } else {
                        UIApplication.shared.openURL(url)
                    }
                }
//                UIApplication.shared.openURL(NSURL(string: "itms://itunes.apple.com/de/app/x-gift/id1348880808")! as URL)
            }))
        }
        alert.addAction(UIAlertAction(title: "Later", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in }))
        
        
        // show the alert
        present(alert, animated: true, completion: nil)
    }
    
    func moveToUpdate(){
        
        performSegue(withIdentifier: "update", sender: self)
    }
    
    func showAlertButtonTapped() {
        
        // create the alert
        let alert = UIAlertController(title: "Connection error!!", message: "No Internet Connection", preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        alert.addAction(UIAlertAction(title: "OK", style: UIAlertActionStyle.default, handler: nil))
        
        
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    
    func showSponsor(url: String, img: UIImageView){
        let catPictureURL = URL(string: url)!
        
        // Creating a session object with the default configuration.
        // You can read more about it here https://developer.apple.com/reference/foundation/urlsessionconfiguration
        let session = URLSession(configuration: .default)
        
        // Define a download task. The download task will download the contents of the URL as a Data object and then you can do what you wish with that data.
        let downloadPicTask = session.dataTask(with: catPictureURL) { (data, response, error) in
            // The download has finished.
            if let e = error {
                print("Error downloading cat picture: \(e)")
            } else {
                // No errors found.
                // It would be weird if we didn't have a response, so check for that too.
                if let res = response as? HTTPURLResponse {
                    print("Downloaded cat picture with response code \(res.statusCode)")
                    if let imageData = data {
                        // Finally convert that Data into an image and do what you wish with it.
                        let image = UIImage(data: imageData)
                        // Do something with your image.
                        print(url)
                        DispatchQueue.main.async {
                            img.image = image
                        }
                    } else {
                        print("Couldn't get image: Image is nil")
                    }
                } else {
                    print("Couldn't get response code for some reason")
                }
            }
        }
        
        downloadPicTask.resume()
    }
    

    
    func checkUpdate() {

        guard
            let date = UserDefaults.standard.string(forKey: "date"),
            let time = UserDefaults.standard.string(forKey: "time")
        else {
            print("Missing date/time in UserDefaults")
            return
        }

        let session = URLSession.shared

        let updateCheckUrl1 =
            self.updateCheckUrl +
            "?date=\(date)&time=\(time)&version=18"

        guard let url = URL(string: updateCheckUrl1) else {
            print("Invalid URL")
            return
        }

        print(updateCheckUrl1)

        session.dataTask(with: url) { data, response, error in

            guard let responseData = data else { return }

            do {
                let json = try JSONSerialization.jsonObject(with: responseData)

                if let dict = json as? NSDictionary,
                   let res = dict["success"] as? Int {

                    DispatchQueue.main.async {

                        if res == 1 {
                            if let items = self.tabBarController?.tabBar.items {
                                items[2].badgeValue = "*"
                            }
                            self.updateAlert(msg: "Data Update Available", success: res)

                        } else if res == 2 {
                            self.updateAlert(msg: "Update your app", success: res)
                        }
                    }
                }

            } catch {
                print("JSON error:", error)
            }

        }.resume()
    }
    
    func getAdminList(){
        
        let session = URLSession.shared
        
        let url = URL(string: (self.adminListUrl))!

        //        showlink(url: updateCheckUrl1)
        session.dataTask(with: url) {(data, response, error) in
            if let responseData = data {
                do{
                    let json = try JSONSerialization.jsonObject(with: responseData, options: JSONSerialization.ReadingOptions.allowFragments)
                    
                    if let dict = json as? NSDictionary{
                        
                        if let res = dict["success"] as? Int{
                            print(res)
                            if res == 1{
                                
                                if let res = dict["results"] as? NSArray{
                                    for off in res{
                                        if let off = off as? NSDictionary{
                                            let number1 = off.value(forKey: "number1") as! String
                                            var admins = number1.components(separatedBy: ",")
                                            var i = 0;
                                            for admin in admins{
                                                print(admin)
                                                UserDefaults.standard.set(admin, forKey: "number"+String(i))
                                                i += 1
                                            }
                                            
                                            let number2 = off.value(forKey: "number2") as! String
                                            let number3 = off.value(forKey: "number3") as! String
                                            let number4 = off.value(forKey: "number4") as! String
                                            UserDefaults.standard.set(number1, forKey: "number1")
                                            UserDefaults.standard.set(number1, forKey: "number2")
                                            UserDefaults.standard.set(number1, forKey: "number3")
                                            UserDefaults.standard.set(number1, forKey: "number4")
                                            print(number1)
                                            print(number2)
                                            print(number3)
                                            print(number4)
                                        }
                                    }
                                    UserDefaults.standard.synchronize()
                                }else{
                                    print("Failed")
                                }
                                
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

