//
//  OfficerDetailsViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 11/12/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class OfficerDetailsViewController: UIViewController {
    
    var ID = ""
    @IBOutlet weak var nameLbl: UILabel!
    @IBOutlet weak var offemailLbl: UILabel!
    @IBOutlet weak var faxLbl: UILabel!
    @IBOutlet weak var OffnoLbl: UILabel!
    @IBOutlet weak var offMobileLbl: UILabel!
    @IBOutlet weak var pNumLbl: UILabel!
    @IBOutlet weak var subCdrLbl: UILabel!
    @IBOutlet weak var designationLbl: UILabel!
    @IBOutlet weak var zoneLbl: UILabel!
    @IBOutlet weak var circleLbl: UILabel!
    @IBOutlet weak var divisionLbl: UILabel!
    @IBOutlet weak var subDivisionLbl: UILabel!
    @IBOutlet weak var img: UIImageView!
    
    @IBOutlet weak var saveBtn: UIButton!
    @IBAction func save(_ sender: Any) {
    }
    
    @IBOutlet weak var cancelBtn: UIButton!
    @IBAction func cancel(_ sender: Any) {
        
    }
    
    @IBOutlet weak var editBtn: UIButton!
    
    @IBAction func edit(_ sender: Any) {
//        editBtn.isHidden = true
    }
    
    @IBAction func logout(_ sender: Any) {
        UserDefaults.standard.set(false, forKey: "isLoggedIn")
        UserDefaults.standard.synchronize()
        logoutBtn.isHidden = true
        dismiss(animated: true, completion: nil)
    }
    @IBOutlet weak var logoutBtn: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        ID = (UserDefaults.standard.object(forKey: "ID") as? String)!
        var userId = (UserDefaults.standard.object(forKey: "userId") as? String)!
        let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        if !isLoggedIn{
            self.logoutBtn.isHidden = true
        }
        
        let edit = UserDefaults.standard.bool(forKey: "edit")
        if !edit{
            editBtn.isHidden = true
            
        }
        UserDefaults.standard.set(false, forKey: "edit")
        UserDefaults.standard.synchronize()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        ID = (UserDefaults.standard.object(forKey: "ID") as? String)!
        if ID.isEmpty{
            ID = (UserDefaults.standard.object(forKey: "userId") as? String)!
        }
        let officer = getOfficerByID(id: ID) as Officer!
        setValueToLbl(officer: officer!)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        UserDefaults.standard.set("", forKey: "ID")
        UserDefaults.standard.synchronize()
    }
    
    func setValueToLbl(officer: Officer){
        var img: UIImage!
        
        let imgUrl = NSURL(string: officer.Image)!
        
        if let data = NSData(contentsOf: imgUrl as URL){
            img = UIImage(data: data as Data)
        }else{
            img = UIImage(named:"joker")
        }
        self.img.image = img
        nameLbl.text = officer.Name
        offemailLbl.text = officer.OfficialEmail
        faxLbl.text = officer.Fax
        OffnoLbl.text = officer.OffcialNumber
        offMobileLbl.text = officer.OfficialMobileNumber
        pNumLbl.text = officer.PersonalEmail
        subCdrLbl.text = officer.Sub_cadre
        designationLbl.text = officer.Designation
        zoneLbl.text = officer.Zone
        circleLbl.text = officer.Circle
        divisionLbl.text = officer.Division
        subDivisionLbl.text = officer.Sub_division
        
    }
    
    func getOfficerByID(id: String)->Officer{
        
        print("next"+id)
        
        var off: Officer! = nil
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                for officer in officer_array{
//                    print(officer.userId)
                    if id == officer.userId{
                        off = officer
                    }
                }
            }
        }
        return off
    }

    @IBAction func backPressed(_ sender: Any) {
        if !UserDefaults.standard.bool(forKey: "hide"){
            UserDefaults.standard.set(true, forKey: "hide")
            UserDefaults.standard.synchronize()
        }
        
        dismiss(animated: true, completion: nil)
    }
    

}
