//
//  AllOfficerViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 25/02/2018.
//  Copyright © 2018 PWEA. All rights reserved.
//

import UIKit

class AllOfficerViewController: UIViewController,  UITableViewDataSource, UITableViewDelegate {
    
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
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "CustomCell")
            as? CustomCell{
            var img: UIImage!
            let officer = self.officers[indexPath.row]
            
            
            let url = officer.ImageUrl as String
            if url != "" && url != nil && !url.contains("\n"){
                cell.mainImg.downloadImageFrom(link: url, contentMode: UIViewContentMode.scaleAspectFit)  //set your image from link array.
            }else{
                cell.mainImg.image = UIImage(named: "man")
            }
            cell.configureCell(name: officer.Name, zone: officer.Zone, circle: officer.Designation)
            return cell
        }else{
            return CustomCell()
        }
    }
    

    func getOfficers(){
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                self.officers = officer_array
                
            }
        }
        print("size ", officers.count)
    }
}
