//
//  UpdateOfficerViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 12/12/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class UpdateOfficerViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate {
//    @IBOutlet weak var progView: UIView!
    
    var alert : UIAlertController!
    public var activitiyViewController: ActivityViewController!
    var loading :  UIAlertController!
    var rnd: Int!

    @IBOutlet weak var nameTF: UITextField!
    @IBOutlet weak var offiEmailTF: UITextField!
    @IBOutlet weak var offiNoTF: UITextField!
    @IBOutlet weak var offiMobileTF: UITextField!
    @IBOutlet weak var pNoTF: UITextField!
    @IBOutlet weak var desigTF: UITextField!
    @IBOutlet weak var subDivTF: UITextField!
    @IBOutlet weak var zoneName: UIButton!
    @IBOutlet weak var circleName: UIButton!
    @IBOutlet weak var divisionName: UIButton!
    @IBOutlet weak var bgBtn: UIButton!
    @IBOutlet weak var batchBtn: UIButton!
    
    @IBAction func selectBg(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Blood Groups",tag: 3)
    }
    
    @IBAction func selectBatch(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Batches",tag: 4)
    }
    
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
    var bgs = ["A+", "A-", "AB+", "AB-", "B+", "B-", "O+", "O-"]
    var batches = ["Select Batch","Ex-Cadre", "Dir-Rec", "15", "16", "17", "18", "21", "22", "24", "27", "28", "30", "31", "32", "33", "1981", "1982", "1983", "BCS-84", "BCS-85"]
    var ID: String!
    var officer: Officer!
    var division: String! = ""
    var circle: String! = ""
    var zone: String! = ""
    var bg: String! = ""
    var batch:String! = ""
    
    @IBAction func cancel(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func update(_ sender: Any) {
        print("update ")
        let session = URLSession.shared
        
        
//        progView.isHidden = false
        data_request()
    }
    
    
    func data_request()
    {
        loading = displaySignUpPendingAlert()
        let url = URL(string: "http://bcspwea.com.bd/pwd/officer_update.php?")!
        var request = URLRequest(url: url)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        let postString = getLinks()
        request.httpBody = postString.data(using: .utf8)
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            print("here")
            if let responseData = data {
                do{
                    print("here 1")
                    self.finish()
                    let json = try JSONSerialization.jsonObject(with: responseData, options: JSONSerialization.ReadingOptions.allowFragments)
                    print(json)
                    if let dict = json as? NSDictionary{
                        if let res = dict["success"] as? Int{
                            print("result" ,res)
                            
                            if res == 1{
//                                self.progView.isHidden = true
//                                self.messageAlert()
                                self.hidePage()
                            }
                        }
                    }
                }catch{
                    print("Could not serialize")
                }
            }
            
            
        }
        task.resume()
        
    
    }
    
    func finish(){
        self.loading.dismiss(animated: false, completion: nil)
        
    }
    
    func sendSMS(number: String){
        self.rnd = Int(arc4random_uniform(100000))// random(digits: 5)//Int(drand48() * 100000)
        print(self.rnd)
        
        let url = URL(string: "http://www.bcspwea.com.bd/pwd/sms.php?"+getsmsurl(msg: String(self.rnd), number: String(number)))!
        var request = URLRequest(url: url)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "GET"
        let postString = getsmsurl(msg: String(rnd), number: String(number))
        request.httpBody = postString.data(using: .utf8)

        URLSession.shared.dataTask(with: url) {(data, response, error) in }.resume()
        smspinAlert(pin: String(rnd),msg: "Put the pin sent to your number")
    }
    
    func getsmsurl(msg: String,number: String)->String{
        return "code="+msg+"&number="+number;
    }
    
 
    
    func smspinAlert(pin: String,msg: String){
        
        
        // create the alert
        let alert = UIAlertController(title: "PIN", message: msg, preferredStyle: UIAlertControllerStyle.alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in self.hidePage()}))
        let action = UIAlertAction(title: "OK", style: .default) { (alertAction) in
            let textField = alert.textFields![0] as UITextField
            if textField.text != pin{
                self.smspinAlert(pin: pin, msg: "Wrong pic number!!")
            }
        }
        
        alert.addTextField { (textField) in
            textField.placeholder = "*****"
        }
        alert.addAction(action)
        // add an action (button)
        
        // show the alert
        present(alert, animated: true, completion: nil)
    }
    
    func mobileNumberAlert(msg: String){
        
        
        // create the alert
        let alert = UIAlertController(title: "Mobile Number", message: msg, preferredStyle: UIAlertControllerStyle.alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in self.hidePage()}))
        let action = UIAlertAction(title: "OK", style: .default) { (alertAction) in
            let textField = alert.textFields![0] as UITextField
//            textField.keyboardType = keyCommands.phone
            if textField.text != nil{
                if self.isValid(number: textField.text!){
                    self.sendSMS(number: textField.text! as String)
                }else{
                    self.mobileNumberAlert(msg: "Invalid Number!!")
                }
            }
        }
        
        alert.addTextField { (textField) in
            textField.placeholder = "01*********"
        }
        alert.addAction(action)
        // add an action (button)
        
        // show the alert
        present(alert, animated: true, completion: nil)
    }
    
    func messageAlert() {
        
        // create the alert
        let alert = UIAlertController(title: "Successful!!", message: "Resuest sent, please wait.", preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        alert.addAction(UIAlertAction(title: "OK", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in self.hidePage()}))
        
        
        // show the alert
        present(alert, animated: true, completion: nil)
    }
    
    func displaySignUpPendingAlert() -> UIAlertController {
        //create an alert controller
        let pending = UIAlertController(title: "    ", message: "\n Please wait", preferredStyle: .alert)
        
        //create an activity indicator
        let indicator = UIActivityIndicatorView(frame: pending.view.bounds)
        indicator.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        indicator.color = UIColor.green
        
        let text = UILabel()
        text.text = "Sending update request..."
        text.textColor = UIColor.green
        
        //add the activity indicator as a subview of the alert controller's view
        pending.view.addSubview(indicator)
        pending.view.addSubview(text)
        
        indicator.isUserInteractionEnabled = false // required otherwise if there buttons in the UIAlertController you will not be able to press them
        indicator.startAnimating()
        
        present(pending, animated: true, completion: nil)
        
        return pending
    }
    
    func hideAlert(){
        self.loading.dismiss(animated: true, completion: nil)
    }
    
    func hidePage(){
        self.dismiss(animated: true, completion: nil)
    }
    
    func getLinks()->String{
        var links = "id="+self.ID! as String
        links+="&name="+nameTF.text!
        links+="&division="+division!
        links+="&circle="+circle!
        links+="&zone="+zone!
        links+="&subdivision="+subDivTF.text!
        links+="&officialMobile="+offiMobileTF.text!
        links+="&officialNumber="+offiNoTF.text!
        links+="&personalEmail="+offiEmailTF.text!
        links+="&personalMobile="+pNoTF.text!
        links+="&designation="+desigTF.text!
//        print(links)
        return links
    }
    
    func getRequest(url: URL)-> URLRequest{
        
        var links = "id="+self.ID!
        links+="&name="+nameTF.text!
        links+="&division="+(self.divisionName.titleLabel?.text!)!
        links+="&circle="+(circleName.titleLabel?.text!)!
        links+="&zone="+(zoneName.titleLabel?.text!)!
        links+="&subdivision="+subDivTF.text!
        links+="&officialMobile="+offiMobileTF.text!
        links+="&officialNumber="+offiNoTF.text!
        links+="&personalEmail="+offiEmailTF.text!
        links+="&personalMobile="+pNoTF.text!
        links+="&designation="+desigTF.text!
        links+="&batch="+officer.Batch
        links+="&blood="+officer.Blood
        
        
        var req = URLRequest(url: (url))
        
        return req
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

       
//        progView.isHidden = true
        
        
        getZone()
        
        zoneName.setTitle("", for: .normal)
        circleName.setTitle("", for: .normal)
        divisionName.setTitle("", for: .normal)
        
    }

    override func viewDidAppear(_ animated: Bool) {
        
        mobileNumberAlert(msg: "Enter your desired number.")
        
    }
    
    func isValid(number: String)->Bool{
        
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                for officer in officer_array{
                    if (officer.PersonalMobile != nil){
                        if number == officer.PersonalMobile{
                            return true
                        }
                    }
                    if officer.PersonalNumberOfficel != nil{
                        if number == officer.PersonalNumberOfficel{
                             return true
                        }
                    }
                    if  officer.OfficialMobileNumber != nil{
                        if number == officer.OfficialMobileNumber{
                             return true
                        }
                    }
                    if officer.OffcialNumber != nil {
                        if  number == officer.OffcialNumber {
                            return true
                        }
                    }
                }
            }
        }
        return false
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let ID = (UserDefaults.standard.object(forKey: "userId") as? String)!
        self.ID = ID
        
        setValueToLbl(officer: getOfficerByNumber(number: self.ID))
    }
    
    func setValueToLbl(officer: Officer){
        print(officer.Name)
        self.officer = officer
        var img: UIImage!
        
        let url = officer.ImageUrl as String
        print("image " , url)
        if url != "" && url != nil && !url.contains("\n"){
            self.img.downloadImageFrom(link: url, contentMode: UIViewContentMode.scaleAspectFit)  //set your image from link array.
        }else{
            self.img.image = UIImage(named: "man")
        }
        self.img.image = img
        nameTF.text = officer.Name
        offiEmailTF.text = officer.PersonalEmail
        offiNoTF.text = officer.OffcialNumber
        offiMobileTF.text = officer.OfficialMobileNumber
        pNoTF.text = officer.PersonalMobile
        desigTF.text = officer.Designation
        zoneName.setTitle(officer.Zone as String!, for: .normal)
        circleName.setTitle(officer.Circle as String!, for: .normal)
        divisionName.setTitle(officer.Division as String!, for: .normal)
        subDivTF.text = officer.Sub_division
        
        if officer.Zone.isEmpty{
            zoneName.setTitle("Select Zone", for: .normal)
        }
        if officer.Circle.isEmpty{
            circleName.setTitle("Select Circle", for: .normal)
        }
        if officer.Division.isEmpty{
            divisionName.setTitle("Select Division", for: .normal)
        }
        
        
    }
    
    func getOfficerByNumber(number: String)->Officer{
        
        var off: Officer! = nil
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                for officer in officer_array{
                    
                    if number == officer.OfficialMobileNumber || number == officer.PersonalNumberOfficel || number == officer.PersonalMobile || number == officer.OffcialNumber{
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
        }else if pickerView.tag == 3{
            return bgs.count
        }else if pickerView.tag == 4{
            return batches.count
        }
        return 0
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView.tag == 0{
            getCircles(zone: zones[row])
            return zones[row]
        }else if pickerView.tag == 1{
            getDivisions(circle: circles[row])
            return circles[row]
        }else if pickerView.tag == 2{
            return divisions[row]
        }else if pickerView.tag == 3{
            return bgs[row]
        }else if pickerView.tag == 4{
            return batches[row]
        }
        return ""
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView.tag == 0{
            zone = zones[row]
            self.zoneName.setTitle(zones[row], for: .normal)
        }else if pickerView.tag == 1{
            if circles.count > 0{
                circle = circles[row]
                self.circleName.setTitle(circles[row], for: .normal)
            }
        }else if pickerView.tag == 2{
            if divisions.count > 0 {
                division = self.divisions[row]
            self.divisionName.setTitle(divisions[row], for: .normal)
            }
        }else if pickerView.tag == 3{
            bg = bgs[row]
            self.bgBtn.setTitle(bgs[row], for: .normal)
        }else if pickerView.tag == 4{
            batch = batches[row]
            self.batchBtn.setTitle(batches[row], for: .normal)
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
    
    func getCircles(zone: String){
        circles.removeAll()
        if let officers = UserDefaults.standard.object(forKey: "Circle") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Circle]{
                for circle in officer_array{
                    if circle.Circle_Zone == zone{
                        self.circles.append(circle.Circle_Name)
                    }
                }
            }
        }
    }
    
    func getDivisions(circle: String){
        divisions.removeAll()
        if let officers = UserDefaults.standard.object(forKey: "Division") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Division]{
                for division in officer_array{
                    if division.Division_Circle == circle{
                        self.divisions.append(division.Division_Name)
                    }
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
