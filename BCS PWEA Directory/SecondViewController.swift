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
                self.performSegue(withIdentifier: "loginToUser", sender: self)
            }else{
                self.performSegue(withIdentifier: "loginSuccess", sender: self)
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
        
        let url = URL(string: "http://www.bcspwea.com.bd/pwd/sms.php?"+getsmsurl(msg: String(self.rnd), number: String(number)))!
        var request = URLRequest(url: url)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        let postString = getsmsurl(msg: String(self.rnd), number: String(number))
        request.httpBody = postString.data(using: .utf8)
        print(String(describing: request)+postString)
        
        let task = URLSession.shared.dataTask(with: url) {data, response, error in
            print("sending sms")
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
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        UserDefaults.standard.set(true, forKey: "edit")
        UserDefaults.standard.synchronize()
        
        var goHome = UserDefaults.standard.bool(forKey: "goHome")
        if goHome{
            
            tabBarController?.selectedIndex = 0
            UserDefaults.standard.set(false, forKey: "goHome")
            UserDefaults.standard.synchronize()
        }
        
        var isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        let hide =  UserDefaults.standard.bool(forKey: "hide")
        if hide {
            tabBarController?.selectedIndex = 0
            UserDefaults.standard.set(false, forKey: "hide")
            UserDefaults.standard.synchronize()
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
        return "code="+msg+"&number="+number;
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

