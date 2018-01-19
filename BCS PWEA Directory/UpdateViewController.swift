//
//  UpdateViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 01/12/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class UpdateViewController: UIViewController {

    @IBOutlet weak var loadinglbl: UILabel!
    @IBOutlet weak var updateBtn: UIButton!
    
    var officers = [Officer]()
    var zones = [Zone]()
    var circles = [Circle]()
    var divisions = [Division]()
    let urls: ReqUrls? = nil
    
    let zoneData = "http://bcspwea.com.bd/pwd/zonedataretrive.php"
    let circleUrl = "http://bcspwea.com.bd/pwd/circledataretrieve.php"
    let divisionUrl = "http://bcspwea.com.bd/pwd/divisiondataretrieve.php"
    
    @IBAction func onUpdateClick(_ sender: Any) {
        hide(view: updateBtn)
        show(view: loadinglbl)
        getOfficersData()
        getZoneData()
        getCircleData()
        getDivisionData()
        
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        hide(view: loadinglbl)
        // Do any additional setup after loading the view.
    }

    
    
    func hide(view : UIView){
        view.isHidden = true
    }
    
    func show(view : UIView){
        view.isHidden = false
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
                        self.show(view: self.updateBtn)
                        self.hide(view: self.loadinglbl)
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
                                    print("Not officers")
                                }
                            }
                            
                            let officerData = NSKeyedArchiver.archivedData(withRootObject: self.officers)
                            
                            UserDefaults.standard.set(officerData, forKey: "Officer")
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
    
    func assignOfficersValue(officer:NSDictionary){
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
                                Image: officer.value(forKey: "Image") as! String,
                                PersonalNumberOfficel: officer.value(forKey: "PersonalNumberOfficel") as! String,
                                Time: officer.value(forKey: "Time") as! String))
    }
    


}
