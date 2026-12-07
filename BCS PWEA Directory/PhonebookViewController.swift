//
//  PhonebookViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 13/11/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class PhonebookViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UIPickerViewDataSource,UIPickerViewDelegate, UITextFieldDelegate{
    
//    let dropDown : DropDown!
    
//    @IBOutlet weak var desigDropDown: DropDown!
    
    @IBOutlet weak var criteriaText: UITextField!
    
    @IBOutlet weak var sponsor: UIImageView!
    @IBOutlet weak var sponsor1: UIImageView!
    
    
    @IBOutlet weak var searchCriteria: UIButton!
    @IBAction func onBackPressed(_ sender: Any) {
        let imageData = NSKeyedArchiver.archivedData(withRootObject: self.images)
        
        UserDefaults.standard.set(imageData, forKey: "images")
        UserDefaults.standard.synchronize()
        
        UserDefaults.standard.set(true, forKey: "edit")
        UserDefaults.standard.synchronize()
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func searchByCriteria(_ sender: Any) {
        
        
        self.alert = showPickerInActionSheet(title: "Criteria", tag: 99,btn: searchCriteria,value: selectedCriteria)
        
        
    }
    
    @IBAction func showAll(_ sender: Any) {
        self.tmpOfficers = self.officers
        notFound.isHidden = true
        self.tablebiew.reloadData()
    }
    @IBOutlet weak var notFound: UILabel!
    
    @IBOutlet weak var tablebiew: UITableView!
    
    var alert : UIAlertController!
    
    var officers = [Officer]()
    var tmpOfficers = [Officer]()
    var zones = [String]()
    var circles = [String]()
    var divisions = [String]()
    var designations = [String]()
    var criteria = ["Select Criteria", "Officer's Name", "Zone", "Circle", "Division"]
    var images = [Data]()
    
    var designation:String! = ""
    var zone: String! = ""
    var circle: String! = ""
    var division: String! = ""
    var selectedCriteria: String! = "Select Criteria"
    
    @IBOutlet weak var designationBtn: UIButton!
    @IBAction func clickDesignation(_ sender: Any) {
        
        self.alert = showPickerInActionSheet(title: "Designations", tag: 1,btn: designationBtn,value: designation)
        
    }
    
    @IBOutlet weak var zoneBtn: UIButton!
    @IBAction func clickZone(_ sender: Any) {
         self.alert = showPickerInActionSheet(title: "Zones", tag: 2,btn: zoneBtn,value: zone)
    }
    
    @IBOutlet weak var circleBtn: UIButton!
    @IBAction func clickCircle(_ sender: Any) {
         self.alert = showPickerInActionSheet(title: "Circles", tag: 3, btn: circleBtn,value: circle)
    }
    
    @IBOutlet weak var divisionBtn: UIButton!
    @IBAction func clickDivision(_ sender: Any) {
         self.alert = showPickerInActionSheet(title: "Divisions", tag: 4,btn: divisionBtn,value: division)
    }
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        notFound.text = "Search information"
        
//        dropDown.anchorView = desigDropDown // UIView or UIBarButtonItem

        
        tablebiew.delegate = self
        tablebiew.dataSource = self
        
        zoneBtn.layer.borderWidth = 1
        zoneBtn.layer.borderColor = UIColor.gray.cgColor
        designationBtn.layer.borderWidth = 1
        designationBtn.layer.borderColor = UIColor.gray.cgColor
        circleBtn.layer.borderWidth = 1
        circleBtn.layer.borderColor = UIColor.gray.cgColor
        divisionBtn.layer.borderWidth = 1
        divisionBtn.layer.borderColor = UIColor.gray.cgColor
      
        getOfficers()
        getDesignations()
        getZone()
        getCircles()
        getDivisions()
        
        UserDefaults.standard.set("viewer", forKey: "type")
        UserDefaults.standard.synchronize()
        UserDefaults.standard.set(false, forKey: "edit")
        UserDefaults.standard.synchronize()
        
        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh.png", img: sponsor)
        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh1.png", img: sponsor1)
        
        let myColor = UIColor.black
        criteriaText.layer.borderColor = myColor.cgColor
        
        criteriaText.layer.borderWidth = 1.0
        
        //reloadTableData()
    }
    
    func searchandReload(value: String, position: Int){
        tmpOfficers = [Officer]()
        for x in self.officers{
            if position == 1{
                if x.Name.lowercased().contains(value.lowercased()){
                    print(value ," ",position)
                    tmpOfficers.append(x)
                }
            }else if position == 2{
                if x.Zone.lowercased().contains(value.lowercased()){
                    tmpOfficers.append(x)
                }
            }else if position == 3{
                if x.Circle.lowercased().contains(value){
                    tmpOfficers.append(x)
                }
            }else if position == 4{
                if x.Division.lowercased().contains(value){
                    tmpOfficers.append(x)
                }
            }
        }
        
        if tmpOfficers.count == 0{
            notFound.text = "No data found"
            notFound.isHidden = false
        }else{
            notFound.isHidden = true
        }
        self.tablebiew.reloadData()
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
    
    func reloadTableData(){
        
        tmpOfficers = [Officer]()
        for x in self.officers{
            
            if x.Name != "" && x.Zone != ""{
            
            if self.division == "" && self.circle == "" && self.zone == ""{
                if x.Designation == self.designation{
                    tmpOfficers.append(x)
                }
            }else if self.division == "" && self.circle == "" && self.designation == ""{
                if x.Zone == self.zone{
                    tmpOfficers.append(x)
                }
            }else if self.division == "" && self.designation == "" {
                if x.Circle == self.circle && x.Zone == self.zone{
                    tmpOfficers.append(x)
                }
            }else if self.division == "" && self.circle == "" {
                if x.Designation == self.designation && x.Zone == self.zone{
                    tmpOfficers.append(x)
                }
            }else if self.division == "" {
                if x.Designation == self.designation && x.Zone == self.zone && self.circle == x.Circle {
                    tmpOfficers.append(x)
                }
            }else if self.designation == ""{
                if x.Division == self.division && x.Zone == self.zone && self.circle == x.Circle {
                    tmpOfficers.append(x)
                }
            }else{
                if x.Division == self.division && x.Zone == self.zone && self.circle == x.Circle && x.Designation == self.designation{
                    tmpOfficers.append(x)
                }
            }
            }
        }
        if tmpOfficers.count == 0{
            notFound.text = "No data found"
            notFound.isHidden = false
        }else{
            notFound.isHidden = true
        }
        self.tablebiew.reloadData()
    }
    
    func getOfficers(){
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                self.officers = officer_array
//                self.tmpOfficers = officer_array
            }
        }
        
        if let images = UserDefaults.standard.object(forKey: "images") as? Data{
            if let image_array = NSKeyedUnarchiver.unarchiveObject(with: images) as? [Data]{
                self.images = image_array
                print("images found")
                //                self.tmpOfficers = officer_array
            }
        }

        
    }
    
    func getDesignations(){
        designations = ["Select Designation","Chief Engineer", "Additional Chief Engineer", "Superintending Engineer", "Executive Engineer", "Sub-Divisional Engineer", "Assistant Engineer"]
        
    }
    
    func getZone(){
        zones.append("Select Zone")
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
        circles.append("Select Circle")
        if let officers = UserDefaults.standard.object(forKey: "Circle") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Circle]{
                for circle in officer_array{
                    if circle.Circle_Zone == self.zone{
                        if !self.circles.contains(circle.Circle_Name){
                            self.circles.append(circle.Circle_Name)
                        }
                    }
                }
            }
        }
    }
    
    func getDivisions(){
        divisions.removeAll()
        divisions.append("Select Division")
        if let officers = UserDefaults.standard.object(forKey: "Division") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Division]{
                for division in officer_array{
                    if division.Division_Circle == self.circle && !divisions.contains(division.Division_Name){
                        //print(division.Division_Name)
                        self.divisions.append(division.Division_Name)
                    }
                }
            }
        }
    }
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView.tag == 1{
            return self.designations.count
        }else if pickerView.tag == 2{
            return self.zones.count
            
        }else if(pickerView.tag == 3){
            return self.circles.count
        }else if(pickerView.tag == 4){
            return self.divisions.count
        }else if(pickerView.tag == 99){
            return self.criteria.count
        }
        return 0
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView.tag == 1{
                self.designation = designations[row]
                return self.designation
            }else if pickerView.tag == 2{
                self.zone = zones[row]
                return self.zone
            }else if(pickerView.tag == 3){
                self.circle = circles[row]
                return self.circle
            }else if(pickerView.tag == 4){
                self.division = divisions[row]
                return self.division
        }else if(pickerView.tag == 99){
            self.selectedCriteria = criteria[row]
            return self.selectedCriteria
        }
        return ""
        
    }
    
    
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView.tag == 1{
            
            self.designation = designations[row]
            designationBtn.setTitle(self.designation, for: .normal)
            getZone()
            if row == 0{
                self.designation = ""
            }
        }else if pickerView.tag == 2{
            self.zone = zones[row]
            zoneBtn.setTitle(self.zone, for: .normal)
            circleBtn.setTitle(circles[0], for: .normal)
            
            self.division = ""
            divisionBtn.setTitle("Select division", for: .normal)
            self.circle = ""
            circleBtn.setTitle("Select Circle", for: .normal)
            getCircles()
            getDivisions()
            if row == 0{
                self.zone = ""
            }
        }else if pickerView.tag == 3{
            if circles.count > 0{
                self.circle = circles[row]
                circleBtn.setTitle(self.circle, for: .normal)
                divisionBtn.setTitle(divisions[0], for: .normal)
                getDivisions()
                if row == 0{
                    self.circle = ""
                }
            }else{
                self.circle = ""
                circleBtn.setTitle("Select Circle", for: .normal)
            }
        }else if pickerView.tag == 4{
            if divisions.count > 0{
                self.division = divisions[row]
                divisionBtn.setTitle(self.division, for: .normal)
            }else{
                self.division = ""
                divisionBtn.setTitle("Select division", for: .normal)
            }
            if row == 0{
                self.division = ""
            }
        }else if pickerView.tag == 99{
            if criteria.count > 0{
                self.selectedCriteria = criteria[row]
                searchCriteria.setTitle(self.selectedCriteria, for: .normal)
            }else{
                self.selectedCriteria = ""
                searchCriteria.setTitle("Select Criteria", for: .normal)
            }
            if row == 0{
                self.selectedCriteria = ""
            }
        }
        
    }
     
    
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        var pickerLabel: UILabel? = (view as? UILabel)
        if pickerLabel == nil {
            pickerLabel = UILabel()
            pickerLabel?.font = UIFont(name: "Arial", size: 15)
            pickerLabel?.textAlignment = .left
        }
        if pickerView.tag == 1{
            pickerLabel?.text = designations[row]
        }else if pickerView.tag == 2{
            pickerLabel?.text = zones[row]
        }else if(pickerView.tag == 3){
            pickerLabel?.text = circles[row]
        }else if(pickerView.tag == 4){
            pickerLabel?.text = divisions[row]
        }else if(pickerView.tag == 99){
            pickerLabel?.text = criteria[row]
        }
        
        
        pickerLabel?.textColor = UIColor.blue
        
        return pickerLabel!
    }
    
    
    
    func showPickerInActionSheet(title: String, tag: Int, btn: UIButton,value: String) -> UIAlertController{
        
        let title = title
        let message = "";
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertControllerStyle.alert);
        alert.isModalInPopover = false
        var tmpvalue = btn.titleLabel?.text
        var valueText = value
        let pickerFrame: CGRect = CGRect(x: 10, y: 10, width: 270, height: 180);
        
        
        let mpicker: UIPickerView = UIPickerView(frame: pickerFrame);
        mpicker.tag = tag
        
        mpicker.delegate = self
        mpicker.dataSource = self
        if(tag == 1){
            if designations.contains(self.designation){
                mpicker.selectRow(designations.index(of: self.designation)!, inComponent: 0, animated: true)
            }else{
                mpicker.selectRow(0, inComponent: 0, animated: true)
            }
        }else if (tag == 2){
            if zones.contains(self.zone){
                mpicker.selectRow(zones.index(of: self.zone)!, inComponent: 0, animated: true)
            }else{
                mpicker.selectRow(0, inComponent: 0, animated: true)
            }
        }else if(tag == 3){
            if(circles.count > 0 ){
                if circles.contains(self.circle){
                    mpicker.selectRow(circles.index(of: self.circle)!, inComponent: 0, animated: true)
                }else{
                    mpicker.selectRow(0, inComponent: 0, animated: true)
                }
            }
        }else if (tag == 4){
            if(divisions.count > 0){
                if divisions.contains(self.division){
                    mpicker.selectRow(divisions.index(of: self.division)!, inComponent: 0, animated: true)
                }else{
                    mpicker.selectRow(0, inComponent: 0, animated: true)
                }
            }
        }else if (tag == 99){
            if(criteria.count > 0){
                if criteria.contains(self.selectedCriteria){
                    mpicker.selectRow(criteria.index(of: self.selectedCriteria)!, inComponent: 0, animated: true)
                }else{
                    mpicker.selectRow(0, inComponent: 0, animated: true)
                }
            }
        }
        alert.addAction(UIAlertAction(title: "Select", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in
            if tag == 99{
                self.searchandReload(value: self.criteriaText.text ?? "", position: self.criteria.index(of: self.selectedCriteria) ?? 0)
            }else{
                self.reloadTableData()
            }
        }))
        alert.addAction(UIAlertAction(title: "Close", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in
            btn.setTitle(tmpvalue, for: .normal)
            
            if tag == 1{
                self.designation = valueText
            }else if tag == 2{
                self.zone = valueText
            }else if tag == 3{
                self.circle = valueText
            }else if tag == 4{
                self.division = valueText
            }else if tag == 99{
                self.selectedCriteria = valueText
            }
            
            self.alert.dismiss(animated: true, completion: nil)
        }))
        //Add the picker to the alert controller
        alert.view.addSubview(mpicker);
        let height:NSLayoutConstraint = NSLayoutConstraint(item: alert.view, attribute: NSLayoutAttribute.height, relatedBy: NSLayoutRelation.equal, toItem: nil, attribute: NSLayoutAttribute.notAnAttribute, multiplier: 1, constant: self.view.frame.height * 0.40)
        
        alert.view.addConstraint(height)
        self.present(alert, animated: true) {
            alert.view.superview?.isUserInteractionEnabled = true
            alert.view.superview?.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.alertControllerBackgroundTapped)))
        }
        return alert
    }
    
    @objc func alertControllerBackgroundTapped()
    {
        self.dismiss(animated: true, completion: nil)
    }
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let ID  = self.tmpOfficers[indexPath.row].userId
        
        UserDefaults.standard.set(ID, forKey: "ID")
        UserDefaults.standard.synchronize()
        
    }
    
    

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "CustomCell")
            as? CustomCell{
            
            var img: UIImage!
            let officer = tmpOfficers[indexPath.row]
            let url = officer.ImageUrl as String

//            print(url)
//            let image = self.images[indexPath.row]
//            if !image.isEmpty{
//                    img = UIImage(data: image as Data)
//                print("in")
//            }else if url != ""{
//                
//                if url.contains("h") && !url.contains("\n"){
//                    print("url" ,url,"end")
//                    do{
//                        if  let imgUrl = try NSURL(string: url)! as? URL {
//                            
//                                let imData = try NSData(contentsOf: imgUrl as URL)! as Data
//                            print("in 2")
//
//                            images.insert(imData, at: indexPath.row)
//                            let imageData = UIImagePNGRepresentation(UIImage(data: imData as Data )!)
//                            img = UIImage(data: imageData!)
//                        }
//                    }catch{
//                        print("error")
//                    }
//                }else{
//                    img = UIImage(named:"man")
//                }
//            }else{
//                img = UIImage(named:"man")
//            }
            var val: String!
            if !officer.Circle.isEmpty{
                val = officer.Circle
            }else{
                val = officer.Zone
            }
            if url != "" && url != nil && !url.contains("\n"){
                cell.mainImg.downloadImageFrom(link: url, contentMode: UIViewContentMode.scaleAspectFit)  //set your image from link array.
            }else{
                cell.mainImg.image = UIImage(named: "man")
            }
            cell.configureCell( name: officer.Name, zone: val, circle: officer.Designation)
            return cell
        }else{
            return CustomCell()
        }
    }
 
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.tmpOfficers.count
    }

}
