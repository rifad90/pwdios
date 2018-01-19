//
//  UserPhonebookViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 19/12/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class UserPhonebookViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UIPickerViewDataSource,UIPickerViewDelegate, UITextFieldDelegate{
    
    @IBAction func onBackPressed(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    
    
    @IBOutlet weak var tablebiew: UITableView!
    
    var alert : UIAlertController!
    
    var officers = [Officer]()
    var tmpOfficers = [Officer]()
    var zones = [String]()
    var circles = [String]()
    var divisions = [String]()
    var designations = [String]()
    var batches = [String]()
    var bloods = [String]()
    
    var designation:String! = ""
    var zone: String! = ""
    var circle: String! = ""
    var division: String! = ""
    var batch: String! = ""
    var bg: String! = ""
    @IBOutlet weak var designationBtn: UIButton!
    @IBAction func clickDesignation(_ sender: Any) {
        
        self.alert = showPickerInActionSheet(title: "Designations", tag: 1)
        
    }
    
    @IBOutlet weak var zoneBtn: UIButton!
    @IBAction func clickZone(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Zones", tag: 2)
    }
    
    @IBOutlet weak var circleBtn: UIButton!
    @IBAction func clickCircle(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Circles", tag: 3)
    }
    
    @IBOutlet weak var divisionBtn: UIButton!
    @IBAction func clickDivision(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Divisions", tag: 4)
    }
    
    @IBOutlet weak var batchBtn: UIButton!
    @IBAction func clickBatch(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Batches", tag: 5)
    }
    
    @IBOutlet weak var bgBtn: UIButton!
    @IBAction func clickBg(_ sender: Any) {
        self.alert = showPickerInActionSheet(title: "Blood groups", tag: 6)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        tablebiew.delegate = self
        tablebiew.dataSource = self
        
        
        getOfficers()
        getDesignations()
        getZone()
        getCircles()
        getDivisions()
        getBatches()
        getBgs()
        
        //reloadTableData()
    }
    
    
    
    func reloadTableData(){
        tmpOfficers.removeAll()
        for x in self.officers{
            if x.Designation == self.designation && x.Zone == self.zone && x.Circle == self.circle && (x.Division == self.division || x.Division == "" || self.division == ""){
                tmpOfficers.append(x)
            }
        }
        
        self.tablebiew.reloadData()
    }
    
    func getOfficers(){
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                self.officers = officer_array
                self.tmpOfficers = officer_array
            }
        }
    }
    
    func getBatches(){
        for officer in self.officers{
            if !batches.contains(officer.Batch){
                batches.append(officer.Batch)
            }
        }
    }
    
    func getBgs(){
        for officer in self.officers{
            if !bloods.contains(officer.Blood){
                bloods.append(officer.Blood)
            }
        }
    }
    
    func getDesignations(){
        for officer in self.officers{
            if !designations.contains(officer.Designation){
                designations.append(officer.Designation)
            }
        }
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
                    if circle.Circle_Zone == self.zone{
                        self.circles.append(circle.Circle_Name)
                    }
                }
            }
        }
    }
    
    func getDivisions(){
        divisions.removeAll()
        if let officers = UserDefaults.standard.object(forKey: "Division") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Division]{
                for division in officer_array{
                    if division.Division_Circle == self.circle{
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
        }
        
        return "";
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView.tag == 1{
            
            self.designation = designations[row]
            designationBtn.setTitle(self.designation, for: .normal)
            getZone()
            //                self.designationPicker.reloadComponent(1)
        }else if pickerView.tag == 2{
            self.zone = zones[row]
            zoneBtn.setTitle(self.zone, for: .normal)
            getCircles()
            //                self.zonePicker.reloadComponent(0)
        }else if pickerView.tag == 3{
            if circles.count > 0{
                self.circle = circles[row]
                circleBtn.setTitle(self.circle, for: .normal)
                getDivisions()
                //                self.zonePicker.reloadComponent(1)
            }else{
                self.circle = ""
                circleBtn.setTitle("Select zone", for: .normal)
            }
        }else if pickerView.tag == 4{
            if divisions.count > 0{
                self.division = divisions[row]
                divisionBtn.setTitle(self.division, for: .normal)
            }else{
                self.division = ""
                divisionBtn.setTitle("Select division", for: .normal)
            }
        }else if pickerView.tag == 5{
            if batches.count > 0{
                self.batch = batches[row]
                batchBtn.setTitle(self.batch, for: .normal)
            }else{
                self.batch = ""
                batchBtn.setTitle("Select Batch", for: .normal)
            }
        }else if pickerView.tag == 6{
            if bloods.count > 0{
                self.bg = bloods[row]
                bgBtn.setTitle(self.bg, for: .normal)
            }else{
                self.bg = ""
                bgBtn.setTitle("Select Blood Group", for: .normal)
            }
        }
        
        self.alert.dismiss(animated: true, completion: nil)
        reloadTableData()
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
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let ID  = self.officers[indexPath.row].userId
        
        UserDefaults.standard.set(ID, forKey: "ID")
        UserDefaults.standard.synchronize()
        
    }
    
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "CustomCell")
            as? CustomCell{
            var img: UIImage!
            let officer = tmpOfficers[indexPath.row]
            
            let imgUrl = NSURL(string: officer.Image)!
            
            if let data = NSData(contentsOf: imgUrl as URL){
                img = UIImage(data: data as Data)
            }else{
                img = UIImage(named:"joker")
            }
            cell.configureCell(image: img, name: officer.Name, zone: officer.Zone, circle: officer.Designation)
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

