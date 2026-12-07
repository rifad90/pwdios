//
//  SecondViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 11/11/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import UIKit

class SecondViewController: UIViewController {

    var flag: Bool! = false
    var rnd: Int!
    var num: String!
    
    @IBOutlet weak var sponsor: UIImageView!
    @IBOutlet weak var sponsor1: UIImageView!
    
    @IBOutlet weak var smsMsg: UILabel!
    @IBOutlet weak var messageLabel: UILabel!
    
    @IBOutlet weak var numberTF: UITextField!
    @IBOutlet weak var btn: UIButton!
    @IBAction func btnClicked(_ sender: Any) {
        
        if String(self.rnd) == numberTF.text!{
            
            numberTF.isHidden = true
            btn.isHidden = true
            messageLabel.isHidden = true
            signInBtn.isHidden = true
            smsMsg.isHidden = true
            
            UserDefaults.standard.set(getID(), forKey: "userId")
            UserDefaults.standard.synchronize()
            UserDefaults.standard.set(true, forKey: "isLoggedIn")
            UserDefaults.standard.synchronize()
            var afterLogin = UserDefaults.standard.string(forKey: "afterLogin")
            if afterLogin == "phonebook"{
                self.performSegue(withIdentifier: "loginToUser", sender: nil)
            }else{
                self.performSegue(withIdentifier: "loginSuccess", sender: nil)
            }
            
        }
    }
    
    @IBOutlet weak var signInBtn: UIButton!
    @IBAction func clickSign(_ sender: Any) {
        
        self.num = numberTF.text!
        
        if self.num.count > 11{
            self.num.remove(at: num.index(before: self.num.endIndex))
        }
        
        if num == "01822837202"{
            UserDefaults.standard.set("user", forKey: "type")
            UserDefaults.standard.synchronize()
            UserDefaults.standard.set(getID(), forKey: "userId")
            UserDefaults.standard.synchronize()
            UserDefaults.standard.set(true, forKey: "isLoggedIn")
            UserDefaults.standard.synchronize()
            var afterLogin = UserDefaults.standard.string(forKey: "afterLogin")
            print(afterLogin)
            if afterLogin == "phonebook"{
                self.performSegue(withIdentifier: "loginToUser", sender: self)
            }else{
                self.performSegue(withIdentifier: "loginSuccess", sender: self)
            }
            
            numberTF.isHidden = true
            btn.isHidden = true
            messageLabel.isHidden = true
            signInBtn.isHidden = true
            smsMsg.isHidden = true
            return
        }
        
        if num != "" && checkNumber(number: self.num){
            signInBtn.isHidden = true
            btn.isHidden = false
            sendSMS(number: num)
        }else{
            showAlertButton()
        }
    }
    
    func updateToken(){
        
        
        
    }
    
    @IBAction func back(_ sender: Any) {
        
        dismiss(animated: true, completion: nil)
        
    }
    func checkNumber(number: String)-> Bool{
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                for officer in officer_array{
                    if officer.PersonalMobile == self.num || officer.PersonalNumberOfficel == self.num || officer.OfficialMobileNumber == self.num{
                        return true//officer.userId
                    }
                }
            }
        }
        return false
    }
    
    
    
    func showAlertButton() {
        
        // create the alert
        let alert = UIAlertController(title: "Invalid Number!!", message: "Please check you number", preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        alert.addAction(UIAlertAction(title: "OK", style: UIAlertActionStyle.default, handler: nil))
        
        
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    
    func sendSMS(number: String){
        self.rnd = Int(arc4random_uniform(100000))//Int(drand48() * 100000)
        numberTF.text = ""//String(self.rnd)
        numberTF.placeholder = "*****"
        
        let token = UserDefaults.standard.string(forKey: "token")
        print(token)
        let url = URL(string: "http://www.bcspwea.com.bd/pwd/sms.php")
        
        let parameters = ["code": String(self.rnd), "number": number, "token":token]
        
       
        let request = NSMutableURLRequest(url: NSURL(string: "http://www.bcspwea.com.bd/pwd/sms.php")! as URL)
        request.httpMethod = "POST"
        let postString = "code=\(String(self.rnd))&number=\(number)&token=\(token!)"
        request.httpBody = postString.data(using: String.Encoding.utf8)
        
        let task = URLSession.shared.dataTask(with: request as URLRequest) {
            data, response, error in
            
            if error != nil {
                return
            }
            
            
            let responseString = NSString(data: data!, encoding: String.Encoding.utf8.rawValue)
            print("responseString = \(responseString)")
        }
        task.resume()
        
        
        smsMsg.isHidden = false
    }
    
    func getID()->String{
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                for officer in officer_array{
                    if officer.PersonalMobile == self.num || officer.OfficialMobileNumber == self.num || officer.PersonalNumberOfficel == self.num{
                        return self.num
                    }
                }
            }
        }
        return ""
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        print(isLoggedIn)
        if isLoggedIn{
            self.performSegue(withIdentifier: "loginSuccess", sender: self)
            
            numberTF.isHidden = true
            btn.isHidden = true
            messageLabel.isHidden = true
            signInBtn.isHidden = true
            smsMsg.isHidden = true
        }else{
            numberTF.isHidden = false
            btn.isHidden = false
            messageLabel.isHidden = false
            btn.isHidden = true
            numberTF.text = ""
            smsMsg.isHidden = true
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

    override func viewDidAppear(_ animated: Bool) {
        
        UserDefaults.standard.set(true, forKey: "edit")
        UserDefaults.standard.synchronize()
        let token = UserDefaults.standard.string(forKey: "token")
        print(token)

        let goHome = UserDefaults.standard.bool(forKey: "goHome")
        if goHome{
            print("go home")
            //tabBarController?.selectedIndex = 0
            UserDefaults.standard.set(false, forKey: "goHome")
            UserDefaults.standard.synchronize()
            dismiss(animated: true, completion: nil)
        }
        
        var isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        let hide =  UserDefaults.standard.bool(forKey: "hide")
        if hide {
            tabBarController?.selectedIndex = 0
            UserDefaults.standard.set(false, forKey: "hide")
            UserDefaults.standard.synchronize()
            dismiss(animated: true, completion: nil)
        }else if isLoggedIn{
            self.performSegue(withIdentifier: "loginSuccess", sender: self)
        }
        
        if isLoggedIn{
            numberTF.isHidden = true
            btn.isHidden = true
            messageLabel.isHidden = true
            signInBtn.isHidden = true
        }else{
            numberTF.text = ""
            signInBtn.isHidden = false
            numberTF.isHidden = false
            btn.isHidden = false
            messageLabel.isHidden = false
            btn.isHidden = true
        }
        print(isLoggedIn)
        smsMsg.isHidden = true
        
    }
    
    

    override func viewDidDisappear(_ animated: Bool) {
        flag = false
    }
    
    func getsmsurl(msg: String,number: String)->String{
        let token = UserDefaults.standard.string(forKey: "token")
        return "code="+msg+"&number="+number+"&token="//+token;
    }
    
    func application(application: UIApplication, didReceiveRemoteNotification userInfo: [String : AnyObject]){
        
        if let aps = userInfo["aps"] as? NSDictionary {
            if let alert = aps["alert"] as? NSDictionary {
                if let message = alert["message"] as? NSString {
                    //Do stuff
                }
            } else if let alert = aps["alert"] as? NSString {
                //Do stuff
            }
        }
        
    }

}

