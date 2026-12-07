//
//  UserPhonebookViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 19/12/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class UserPhonebookViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UIPickerViewDataSource,UIPickerViewDelegate, UITextFieldDelegate{
    
    @IBOutlet weak var sponsor: UIImageView!
    @IBOutlet weak var sponsor1: UIImageView!
    
    
    @IBAction func showAll(_ sender: Any) {
        self.tmpOfficers = self.officers
        notFound.isHidden = true
        self.tablebiew.reloadData()
    }
    @IBOutlet weak var notFound: UILabel!
    
    
    @IBOutlet weak var criteriaText: UITextField!
    
    @IBOutlet weak var searchCriteria: UIButton!
    
    @IBAction func searchByCriteria(_ sender: Any) {
        
        
        self.alert = showPickerInActionSheet(title: "Criteria", tag: 99,btn: searchCriteria,value: selectedCriteria)
        
        
    }
    
    @IBAction func onBackPressed(_ sender: Any) {
        
        UserDefaults.standard.set(true, forKey: "edit")
        UserDefaults.standard.synchronize()
        
        UserDefaults.standard.set(true, forKey: "goHome")
        UserDefaults.standard.synchronize()
        dismiss(animated: true, completion: nil)
    }
    
    @IBOutlet weak var recentBtn: UIButton!
    
    @IBOutlet weak var tablebiew: UITableView!
    
    var alert : UIAlertController!
    
    var officers = [Officer]()
    var tmpOfficers = [Officer]()
    var zones = [String]()
    var circles = [String]()
    var divisions = [String]()
    var designations = [String]()
    var criteria = ["Select Criteria", "Officer's Name", "Zone", "Circle", "Division"]
//    var batches = [String]()
    var bloods = [String]()
    
    var designation:String! = ""
    var zone: String! = ""
    var circle: String! = ""
    var division: String! = ""
    var batch: String! = ""
    var bg: String! = ""
    var selectedCriteria: String! = "Select Criteria"
    @IBOutlet weak var designationBtn: UIButton!
    
    var batches = ["Select Batch", "1977","1978","1982","BCS-84","BCS-85","15","17","18","21","22","24","27","28","30","31","32","33","34","35","Cadre_in","Dir-Rec"]
    
    @IBAction func clickDesignation(_ sender: Any) {
        
        self.alert = showPickerInActionSheet(title: "Designations", tag: 1,btn: designationBtn,value:  self.designation)
        
    }
    
    @IBOutlet weak var zoneBtn: UIButton!
    @IBAction func clickZone(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Zones", tag: 2,btn: zoneBtn,value: zone)
    }
    
    @IBOutlet weak var circleBtn: UIButton!
    @IBAction func clickCircle(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Circles", tag: 3,btn: circleBtn,value: circle)
    }
    
    @IBOutlet weak var divisionBtn: UIButton!
    @IBAction func clickDivision(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Divisions", tag: 4,btn: divisionBtn, value: division)
    }
    
    @IBOutlet weak var batchBtn: UIButton!
    @IBAction func clickBatch(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Batches", tag: 5,btn: batchBtn,value: batch)
    }
    
    @IBOutlet weak var bgBtn: UIButton!
    @IBAction func clickBg(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Blood groups", tag: 6,btn: bgBtn, value: bg)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        recentBtn.layer.borderWidth = 1
        recentBtn.layer.borderColor = UIColor.white.cgColor
        recentBtn.layer.cornerRadius = 3
        
        zoneBtn.layer.borderWidth = 1
        zoneBtn.layer.borderColor = UIColor.gray.cgColor
        designationBtn.layer.borderWidth = 1
        designationBtn.layer.borderColor = UIColor.gray.cgColor
        circleBtn.layer.borderWidth = 1
        circleBtn.layer.borderColor = UIColor.gray.cgColor
        divisionBtn.layer.borderWidth = 1
        divisionBtn.layer.borderColor = UIColor.gray.cgColor
        batchBtn.layer.borderWidth = 1
        batchBtn.layer.borderColor = UIColor.gray.cgColor
        bgBtn.layer.borderWidth = 1
        bgBtn.layer.borderColor = UIColor.gray.cgColor
        
        notFound.text = "Search information"
        
        tablebiew.delegate = self
        tablebiew.dataSource = self
        
        getOfficers()
        getDesignations()
        getZone()
        getCircles()
        getDivisions()
        getBatches()
        getBgs()
        
        UserDefaults.standard.set("user", forKey: "type")
        UserDefaults.standard.synchronize()
        
        UserDefaults.standard.set(false, forKey: "edit")
        UserDefaults.standard.synchronize()
        //reloadTableData()
        
        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh.png", img: sponsor)
        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh1.png", img: sponsor1)
        
        let myColor = UIColor.black
        criteriaText.layer.borderColor = myColor.cgColor
        criteriaText.layer.borderWidth = 1.0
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
    
    
    func reloadTableData(){
        tmpOfficers = [Officer]()
        
        for x in self.officers{
//            if x.Designation == self.designation && x.Zone == self.zone && x.Circle == self.circle && (x.Division == self.division || x.Division == "" || self.division == ""){
//                tmpOfficers.append(x)
//            }
            
            if self.designation == "" && self.division == "" && self.circle == "" && self.zone == "" && self.bg == ""{
                if x.Batch == self.batch{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.designation == "" && self.division == "" && self.circle == "" && self.zone == "" && self.batch == ""{
                if x.Blood == self.bg{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.designation == "" && self.division == "" && self.circle == "" && self.zone == ""{
                if x.Blood == self.bg && x.Batch == self.batch{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.division == "" && self.circle == "" && self.zone == "" && self.bg == "" && self.batch == ""{
                if x.Designation == self.designation{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.division == "" && self.circle == "" && self.designation == "" && self.bg == "" && self.batch == ""{
                if x.Zone == self.zone{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.division == "" && self.circle == "" && self.designation == "" && self.batch == ""{
                if x.Zone == self.zone && x.Blood == self.bg{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.division == "" && self.circle == "" && self.designation == "" && self.bg == ""{
                if x.Zone == self.zone && x.Batch == self.batch{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.division == "" && self.designation == "" && self.batch == ""{
                if x.Zone == self.zone && x.Blood == self.bg && self.circle == x.Circle{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.division == ""  && self.designation == "" && self.bg == ""{
                if x.Zone == self.zone && x.Batch == self.batch && self.circle == x.Circle{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.designation == "" && self.batch == ""{
                if x.Zone == self.zone && x.Blood == self.bg && self.circle == x.Circle && self.division == x.Division{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.designation == "" && self.bg == ""{
                if x.Zone == self.zone && x.Batch == self.batch && self.circle == x.Circle && self.division == x.Division{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.designation == "" {
                if x.Zone == self.zone && self.batch == x.Batch && x.Blood == self.bg && self.circle == x.Circle && self.division == x.Division{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.designation == ""{
                if x.Zone == self.zone && self.bg == x.Blood && x.Batch == self.batch && self.circle == x.Circle && self.division == x.Division{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.designation == "" && self.division == ""{
                if x.Zone == self.zone && self.batch == x.Batch && x.Blood == self.bg && self.circle == x.Circle {
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.designation == "" && self.division == ""{
                if x.Zone == self.zone && self.bg == x.Blood && x.Batch == self.batch && self.circle == x.Circle{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.division == "" && self.circle == "" && self.designation == "" {
                if x.Zone == self.zone && x.Blood == self.bg && self.batch == x.Batch{
                    tmpOfficers.append(x)
                }
            }
            if self.division == "" && self.circle == "" && self.bg == "" && self.batch == "" {
                if x.Designation == self.designation && x.Zone == self.zone{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.division == "" && self.designation == "" && self.bg == "" && self.batch == "" {
                if x.Circle == self.circle && x.Zone == self.zone{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.division == "" && self.bg == "" && self.batch == ""{
                if x.Designation == self.designation && x.Zone == self.zone && self.circle == x.Circle {
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.designation == "" && self.bg == "" && self.batch == ""{
                if x.Division == self.division && x.Zone == self.zone && self.circle == x.Circle {
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.bg == "" && self.batch == ""{
                if x.Designation == self.designation && x.Zone == self.zone && self.circle == x.Circle && self.division == x.Division{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.bg == ""{
                if x.Designation == self.designation && x.Zone == self.zone && self.circle == x.Circle && self.division == x.Division && self.batch == x.Batch{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                }
            }
            if self.batch == ""{
                if x.Designation == self.designation && x.Zone == self.zone && self.circle == x.Circle && self.division == x.Division && self.bg == x.Blood{
                    if !tmpOfficers.contains(x){
                        tmpOfficers.append(x)
                    }
                    
                }
            }else {
                if x.Designation == self.designation && x.Zone == self.zone && self.circle == x.Circle && self.division == x.Division && self.bg == x.Blood && self.batch == x.Batch{
                    if !tmpOfficers.contains(x){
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
    }
    
    func getBatches(){
//        batches.append(" Select Batch")

        for officer in self.officers{
            if !batches.contains(officer.Batch){
                if officer.Batch != "1981" && officer.Batch != "Staff" && officer.Batch != "Guest" && !batches.contains(officer.Batch) && !officer.Batch.isEmpty && officer.Batch != ""{
                    batches.append(officer.Batch)
                }
            }
        }
//        batches.sort()

    }
    
    func getBgs(){
        bloods = ["Select Blood Group", "A+","A-","AB+","AB-","B+","B-","O+","O-"]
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
        circleBtn.setTitle("Select Circle", for: .normal)
        circles.removeAll()
        circles.append("Select Circle")
        if let officers = UserDefaults.standard.object(forKey: "Circle") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Circle]{
                for circle in officer_array{
                    if circle.Circle_Zone == self.zone && !circles.contains(circle.Circle_Name){
                        self.circles.append(circle.Circle_Name)
                    }
                }
            }
        }
    }
    
    func getDivisions(){
        divisionBtn.setTitle("Select Division", for: .normal)
        divisions.removeAll()
        divisions.append("Select Division")
        if let officers = UserDefaults.standard.object(forKey: "Division") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Division]{
                for division in officer_array{
                    if division.Division_Circle == self.circle && !divisions.contains(division.Division_Name){
                        print(division.Division_Name)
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
            
        }else if(pickerView.tag == 5){
            return self.batches.count
            
        }else if(pickerView.tag == 6){
            return self.bloods.count
            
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
        }else if(pickerView.tag == 5){
            self.batch = batches[row]
            return self.batch
        }else if(pickerView.tag == 6){
            self.bg = bloods[row]
            return self.bg
        }else if(pickerView.tag == 99){
            self.selectedCriteria = criteria[row]
            return self.selectedCriteria
        }
        
        return "";
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        
        self.tmpOfficers = self.officers
        if pickerView.tag == 1{
            
            self.designation = designations[row]
            designationBtn.setTitle(self.designation, for: .normal)
            getZone()
            //                self.designationPicker.reloadComponent(1)
            if row == 0{
                self.designation = ""
            }
        }else if pickerView.tag == 2{
            
            self.zone = zones[row]
            zoneBtn.setTitle(self.zone, for: .normal)
            self.division = ""
            divisionBtn.setTitle("Select division", for: .normal)
            self.circle = ""
            circleBtn.setTitle("Select Circle", for: .normal)
            getCircles()
            getDivisions()
            //                self.zonePicker.reloadComponent(0)
            if row == 0{
                self.zone = ""
            }
        }else if pickerView.tag == 3{
            
            if circles.count > 0{
                self.circle = circles[row]
                circleBtn.setTitle(self.circle, for: .normal)
                self.division = ""
                divisionBtn.setTitle("Select division", for: .normal)
                getDivisions()
                //                self.zonePicker.reloadComponent(1)
            }else{
                self.circle = ""
                circleBtn.setTitle("Select Circle", for: .normal)
            }
            if row == 0{
                self.circle = ""
                self.division = ""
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
        }else if pickerView.tag == 5{
            
            if batches.count > 0{
                self.batch = batches[row]
                batchBtn.setTitle(self.batch, for: .normal)
            }else{
                self.batch = ""
                batchBtn.setTitle("Select Batch", for: .normal)
            }
            if row == 0{
                self.batch = ""
            }
        }else if pickerView.tag == 6{
            
            if bloods.count > 0{
                self.bg = bloods[row]
                bgBtn.setTitle(self.bg, for: .normal)
            }else{
                self.bg = ""
                bgBtn.setTitle("Select Blood Group", for: .normal)
            }
            if row == 0{
                self.bg = ""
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
        }else if(pickerView.tag == 5){
            pickerLabel?.text = batches[row]
        }else if(pickerView.tag == 6){
            pickerLabel?.text = bloods[row]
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
        alert.isModalInPopover = false;
        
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
        }else if (tag == 5){
            if(batches.count > 0){
                if batches.contains(self.batch){
                    mpicker.selectRow(batches.index(of: self.batch)!, inComponent: 0, animated: true)
                }else{
                    mpicker.selectRow(0, inComponent: 0, animated: true)
                }
            }
        }else if (tag == 6){
            if(bloods.count > 0){
                if bloods.contains(self.bg){
                    mpicker.selectRow(bloods.index(of: self.bg)!, inComponent: 0, animated: true)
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
            }else if tag == 5{
                self.batch = valueText
            }else if tag == 6{
                self.bg = valueText
            }else if tag == 99{
                self.selectedCriteria = valueText
            }
            self.alert.dismiss(animated: true, completion: nil)
        }))
        
        //Add the picker to the alert controller
        alert.view.addSubview(mpicker);
        let height:NSLayoutConstraint = NSLayoutConstraint(item: alert.view, attribute: NSLayoutAttribute.height, relatedBy: NSLayoutRelation.equal, toItem: nil, attribute: NSLayoutAttribute.notAnAttribute, multiplier: 1, constant: self.view.frame.height * 0.40)
        
        alert.view.addConstraint(height)
        self.present(alert, animated: true, completion: nil);
        return alert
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
           
            var val: String!
            if !officer.Division.isEmpty{
                val = officer.Division
            }else if !officer.Circle.isEmpty{
                val = officer.Circle
            }else{
                val = officer.Zone
            }
            let url = officer.ImageUrl as String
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

