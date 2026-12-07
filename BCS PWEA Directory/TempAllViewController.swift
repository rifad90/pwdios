//
//  TempAllViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 26/02/2018.
//  Copyright © 2018 PWEA. All rights reserved.
//

import UIKit

class TempAllViewController: UIViewController , UITableViewDataSource, UITableViewDelegate {
    
    var officers = [Officer]()
    
    @IBAction func onBackPressed(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    
    
    @IBOutlet weak var tablebiew: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tablebiew.delegate = self
        tablebiew.dataSource = self
        getOfficers()
        
    }
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return self.officers.count;
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let ID  = self.officers[indexPath.row].userId
        
        UserDefaults.standard.set(ID, forKey: "ID")
        UserDefaults.standard.synchronize()
        
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "CustomCell")
            as? CustomCell{
            var img: UIImage!
            let officer = self.officers[indexPath.row]
//            print(officer.Name)
           
            let url = officer.ImageUrl as String
            if url != "" && url != nil && !url.contains("\n"){
                cell.mainImg.downloadImageFrom(link: url, contentMode: UIViewContentMode.scaleAspectFit)  //set your image from link array.
            }else{
                cell.mainImg.image = UIImage(named: "man")
            }
            cell.configureCell(name: officer.Name, zone: officer.Designation, circle: officer.Zone)
            return cell
        }else{
            return CustomCell()
        }
    }
    
    
    func getOfficers(){
        
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                for officer in officer_array{
                    if checkDate(date: officer.UpdateDate) && !self.officers.contains(officer){
                        print("date", officer.Name)
                        self.officers.append(officer)
                    }
                }
            }
        }
        
        self.officers.sort(by: { $0.UpdateDate > $1.UpdateDate })
        
    }
    
    func checkDate(date: String)->Bool{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd" //Your date format
        dateFormatter.timeZone = TimeZone(abbreviation: "GMT+0:00") //Current time zone
        let date = dateFormatter.date(from: date)  //according to date format your date string
        let today = Date() //dateFormatter.date(from: Date().description)
        let components = Calendar.current.dateComponents([.day, .weekOfYear], from: date!, to: today)
        let diff = components.weekOfYear ?? 0 // (Int((date?.timeIntervalSinceNow)!)*(-1))
//        print(date)
//        print(diff)
        if (diff) < 5{
//            print(date)
            return true
        }
        else{
            return false
        }
    }
}

