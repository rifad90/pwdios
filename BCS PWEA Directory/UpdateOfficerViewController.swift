//
//  UpdateOfficerViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 12/12/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class UpdateOfficerViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate {
    
    var alert : UIAlertController!

    @IBOutlet weak var nameTF: UITextField!
    @IBOutlet weak var offiEmailTF: UITextField!
    @IBOutlet weak var faxTF: UITextField!
    @IBOutlet weak var offiNoTF: UITextField!
    @IBOutlet weak var offiMobileTF: UITextField!
    @IBOutlet weak var pNoTF: UITextField!
    @IBOutlet weak var subCdrTF: UITextField!
    @IBOutlet weak var desigTF: UITextField!
    @IBOutlet weak var subDivTF: UITextField!
    @IBOutlet weak var zoneName: UIButton!
    @IBOutlet weak var circleName: UIButton!
    @IBOutlet weak var divisionName: UIButton!
    
    @IBAction func selectZone(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Zones",tag: 0)
    }
    
    @IBAction func selectCircle(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Circle", tag: 1)
    }
    
    @IBAction func selectDivi(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Divisions", tag: 2)
    }
    
    
    @IBOutlet weak var img: UIImageView!
    
    var zones = [String]()
    var circles = [String]()
    var divisions = [String]()
    var ID: String!
    var officer: Officer!
    
    @IBAction func cancel(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func update(_ sender: Any) {
        
        let session = URLSession.shared
        let url = URL(string: ("http://bcspwea.com.bd/pwd/officer_update.php"))!
        var req = getRequest(url: url)
        
        session.dataTask(with: req, completionHandler: {data, response, error -> Void in
        
            if let responseData = data {
                do{
                    let json = try JSONSerialization.jsonObject(with: responseData, options: JSONSerialization.ReadingOptions.allowFragments)
                    
                    if let dict = json as? NSDictionary{
                        if let res = dict["success"] as? Int{
                            
                            if res == 1{
                                self.dismiss(animated: true, completion: nil)
                            }
                        }
                    }
                }catch{
                    print("Could not serialize")
                }
            }
            }).resume()
        
    }
    
    
//    func data_request()
//    {
//        let url:NSURL = NSURL(string: ("http://bcspwea.com.bd/pwd/officer_update.php"))!
//        let session = URLSession.shared
//
//        let request = NSMutableURLRequest(url: url as URL)
//        request.httpMethod = "POST"
////        request.cachePolicy = NSURLRequest.CachePolicy.ReloadIgnoringCacheData
//
////        let paramString = "id="+self.ID+"&name="+(nameTF.text)+"&division="+self.divisionName.titleLabel?.text!+"&circle="+circleName.titleLabel?.text!!+"&zone="+zoneName.titleLabel?.text!+"&subdivision="+subDivTF.text+"&fax="+faxTF.text+"&officialMobile="+offiMobileTF.text!+"&officialNumber="+offiNoTF.text+"&personalEmail="+offiEmailTF.text+"&personalMobile="+pNoTF.text+"&designation="+desigTF.text+"&batch="+officer.Batch+"&blood="+officer.Blood
//        request.httpBody = paramString.dataUsingEncoding(NSUTF8StringEncoding)
//
//        let task = session.dataTaskWithRequest(request as URLRequest) {
//            ( data,  response,  error) in
//
//            guard let _:NSData = data, let _:NSURLResponse = response, error == nil else {
//                print("error")
//                return
//            }
//
//            let dataString = NSString(data: data!, encoding: NSUTF8StringEncoding)
//            print(dataString)
//
//        }
//
//        task.resume()
//
//    }
    func getRequest(url: URL)-> URLRequest{
        
        let params = ["id": self.ID,
                      "name": nameTF.text as String!,
                      "division": self.divisionName.titleLabel?.text! as String!,
                      "circle":circleName.titleLabel?.text! as String!,
                      "zone":zoneName.titleLabel?.text! as String!,
                      "subdivision":subDivTF.text as String!,
                      "fax":faxTF.text as String!,
                      "officialMobile":offiMobileTF.text as String!, "officialNumber":offiNoTF.text as String!,
                          "personalEmail": offiEmailTF.text as String!,
                          "personalMobile": pNoTF.text as String!,
                          "designation": desigTF.text as String!,
                          "batch": officer.Batch as String!,
        "blood": officer.Blood] as [String: Any]
        print(params)
        var req = URLRequest(url: url)
        
        do{
            req.httpBody = try JSONSerialization.data(withJSONObject: params, options: JSONSerialization.WritingOptions.prettyPrinted)
            req.httpMethod = "POST"
            req.addValue("application/json", forHTTPHeaderField: "Content-Type")
            req.addValue("application/json", forHTTPHeaderField: "Accept")
        }catch{
            
        }
        return req
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        getZone()
        getCircles()
        getDivisions()
        
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let ID = (UserDefaults.standard.object(forKey: "userId") as? String)!
        self.ID = ID
        
        setValueToLbl(officer: getOfficerByID(id: self.ID))
    }
    
    func setValueToLbl(officer: Officer){
        self.officer = officer
        var img: UIImage!
        
        let imgUrl = NSURL(string: officer.Image)!
        
        if let data = NSData(contentsOf: imgUrl as URL){
            img = UIImage(data: data as Data)
        }else{
            img = UIImage(named:"joker")
        }
        self.img.image = img
        nameTF.text = officer.Name
        offiEmailTF.text = officer.OfficialEmail
        faxTF.text = officer.Fax
        offiNoTF.text = officer.OffcialNumber
        offiMobileTF.text = officer.OfficialMobileNumber
        pNoTF.text = officer.PersonalEmail
        subCdrTF.text = officer.Sub_cadre
        desigTF.text = officer.Designation
        zoneName.setTitle(officer.Zone as String!, for: .normal)
        circleName.setTitle(officer.Circle as String!, for: .normal)
        divisionName.setTitle(officer.Division as String!, for: .normal)
        subDivTF.text = officer.Sub_division
        
    }
    
    func getOfficerByID(id: String)->Officer{
        
        var off: Officer! = nil
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                for officer in officer_array{
                    
                    if id == officer.userId{
                        off = officer
                    }
                }
            }
        }
        return off
    }
   
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView.tag == 0{
            return zones.count
        }else if pickerView.tag == 1{
            return circles.count
        }else if pickerView.tag == 2{
            return divisions.count
        }
        return 0
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView.tag == 0{
            return zones[row]
        }else if pickerView.tag == 1{
            return circles[row]
        }else if pickerView.tag == 2{
            return divisions[row]
        }
        return ""
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView.tag == 0{
            self.zoneName.setTitle(zones[row], for: .normal)
        }else if pickerView.tag == 1{
            self.circleName.setTitle(circles[row], for: .normal)
        }else if pickerView.tag == 2{
            self.divisionName.setTitle(divisions[row], for: .normal)
        }
        self.alert.dismiss(animated: true, completion: nil)
    }
    
    func getZone(){
        if let officers = UserDefaults.standard.object(forKey: "Zone") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Zone]{
                for zone in officer_array{
                    self.zones.append(zone.Zone_Name)
                }
            }
        }
    }
    
    func getCircles(){
        circles.removeAll()
        if let officers = UserDefaults.standard.object(forKey: "Circle") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Circle]{
                for circle in officer_array{
                    self.circles.append(circle.Circle_Name)
                    
                }
            }
        }
    }
    
    func getDivisions(){
        divisions.removeAll()
        if let officers = UserDefaults.standard.object(forKey: "Division") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Division]{
                for division in officer_array{
                        self.divisions.append(division.Division_Name)
                    
                }
            }
        }
    }
    
    func showPickerInActionSheet(title: String, tag: Int) -> UIAlertController{
        
        let title = title
        let message = "";
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertControllerStyle.actionSheet);
        alert.isModalInPopover = false;
        
        
        let pickerFrame: CGRect = CGRect(x: 10, y: 10, width: 270, height: 200);
        
        
        let mpicker: UIPickerView = UIPickerView(frame: pickerFrame);
        mpicker.tag = tag
        mpicker.delegate = self
        mpicker.dataSource = self
        
        
        //Add the picker to the alert controller
        alert.view.addSubview(mpicker);
        var height:NSLayoutConstraint = NSLayoutConstraint(item: alert.view, attribute: NSLayoutAttribute.height, relatedBy: NSLayoutRelation.equal, toItem: nil, attribute: NSLayoutAttribute.notAnAttribute, multiplier: 1, constant: self.view.frame.height * 0.30)
        
        alert.view.addConstraint(height)
        self.present(alert, animated: true, completion: nil);
        return alert
    }

}
