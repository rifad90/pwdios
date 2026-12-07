//
//  TempAllViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 26/02/2018.
//  Copyright © 2018 PWEA. All rights reserved.
//

import UIKit

class TempAllViewController: UIViewController , UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var sponsor: UIImageView!
    @IBOutlet weak var sponsor1: UIImageView!
    
    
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

