//
//  OfficerDetailsViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 11/12/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class OfficerDetailsViewController: UIViewController {
    
    
    @IBOutlet weak var sponsor: UIImageView!
    @IBOutlet weak var sponsor1: UIImageView!
    
    @IBOutlet weak var emailBtn: UIButton!
    @IBOutlet weak var callOffiMob: UIButton!
    
    @IBOutlet weak var callPersonal: UIButton!
    @IBOutlet weak var batchLbl: UILabel!
    @IBOutlet weak var bloodLbl: UILabel!
    @IBOutlet weak var homeDistLbl: UILabel!
    
    var officer: Officer!
    @IBOutlet weak var callOfficial: UIButton!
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
    @IBOutlet weak var homedisView: UIView!
    
    @IBOutlet weak var batchViewer: UIView!
    @IBOutlet weak var bloodView: UIView!
    
    
    @IBAction func sendEmail(_ sender: UIButton) {
        sendEmail(address: officer.OfficialEmail)
    }
    
    @IBAction func callOffice(_ sender: Any) {
        if officer.OffcialNumber != nil && !officer.OffcialNumber.isEmpty{
            call(number: String(describing: String(officer.OffcialNumber)))
        }
    }
    
    @IBAction func callMobile(_ sender: Any) {
        if officer.OfficialMobileNumber != nil && !officer.OfficialMobileNumber.isEmpty{
            print("calling")
            call(number: String(describing: String(officer.OfficialMobileNumber)))
        }
    }
    
    @IBAction func callPersonal(_ sender: Any) {
        if officer.PersonalMobile != nil && !officer.PersonalMobile.isEmpty{
            call(number: String(describing: String(officer.PersonalMobile)))
        }
    }
    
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
//        var userId = (UserDefaults.standard.object(forKey: "userId") as? String)!
        let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        if !isLoggedIn{
            self.logoutBtn.isHidden = true
        }
        
        let edit = UserDefaults.standard.bool(forKey: "edit")
        if !edit{
            editBtn.isHidden = true
            
        }else{
            
            callOffiMob.isHidden = true
            callOfficial.isHidden = true
            callPersonal.isHidden = true
            emailBtn.isHidden = true
        }
        
        let type = UserDefaults.standard.string(forKey: "type")
        print("type ",type)
        if type == "viewer"{
            batchViewer.isHidden = true
            homedisView.isHidden = true
            bloodView.isHidden = true
        }
        
        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh.png", img: sponsor)
        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh1.png", img: sponsor1)
        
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
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        ID = (UserDefaults.standard.object(forKey: "ID") as? String)!
        if ID.isEmpty || ID == ""{
            print("id ",ID)
            ID = (UserDefaults.standard.object(forKey: "userId") as? String)!
            print("userid ",ID)

            officer = getOfficerByNumber(number: ID) as Officer
        }else{
            print("iuhi ",ID)

            officer = getOfficerByID(id: ID) as Officer
        }
        
        setValueToLbl(officer: officer!)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        UserDefaults.standard.set("", forKey: "ID")
        UserDefaults.standard.synchronize()
    }
    
    func setValueToLbl(officer: Officer){
        var img: UIImage!
        
        
        let url = officer.ImageUrl as String
        print("image sdfsdfs" , url)
        if url != "" && url != nil && !url.contains("\n"){
            self.img.downloadImageFrom(link: url, contentMode: UIViewContentMode.scaleAspectFit)  //set your image from link array.
            print("its insdfsd")
        }else{
            print("its else")

            self.img.image = UIImage(named: "man")
        }
        
        self.img.image = img
        nameLbl.text = officer.Name
        offemailLbl.text = officer.OfficialEmail
        faxLbl.text = officer.Fax
        print("official number",officer.OffcialNumber)
        OffnoLbl.text = officer.OffcialNumber
        offMobileLbl.text = officer.OfficialMobileNumber
        pNumLbl.text = officer.PersonalNumberOfficel
        subCdrLbl.text = officer.Sub_cadre
        designationLbl.text = officer.Designation
        zoneLbl.text = officer.Zone
        circleLbl.text = officer.Circle
        divisionLbl.text = officer.Division
        subDivisionLbl.text = officer.Sub_division
        batchLbl.text = officer.Batch
        bloodLbl.text = officer.Blood
        homeDistLbl.text = officer.HomeDistrict
        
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
    
    func getOfficerByNumber(number: String)->Officer{
        
        var off: Officer! = nil
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                for officer in officer_array{
                    if number == officer.OffcialNumber || number ==  officer.PersonalNumberOfficel || number == officer.PersonalMobile || number == officer.OfficialMobileNumber {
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
    
    func call(number: String){
        let num = String(number)
        print(num)
        if let url = URL(string: "tel://\(String(num))") {
//            if #available(iOS 10, *) {
                UIApplication.shared.open(url)
            
        }
    }
    
    func sendEmail(address: String){
        if let url = URL(string: "mailto:\(address)") {
            UIApplication.shared.open(url)
        }
    }

}
