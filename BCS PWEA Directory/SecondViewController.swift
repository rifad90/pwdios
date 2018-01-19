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
    
    @IBOutlet weak var messageLabel: UILabel!
    
    @IBOutlet weak var numberTF: UITextField!
    @IBOutlet weak var btn: UIButton!
    @IBAction func btnClicked(_ sender: Any) {
        
        if String(self.rnd) == numberTF.text!{
            UserDefaults.standard.set(getID(), forKey: "userId")
            UserDefaults.standard.synchronize()
            UserDefaults.standard.set(true, forKey: "isLoggedIn")
            UserDefaults.standard.synchronize()
            self.performSegue(withIdentifier: "loginSucess", sender: self)
            
            numberTF.isHidden = true
            btn.isHidden = true
            messageLabel.isHidden = true
            signInBtn.isHidden = true
        }
    }
    
    @IBOutlet weak var signInBtn: UIButton!
    @IBAction func clickSign(_ sender: Any) {
        
        self.num = numberTF.text!
        if num != ""{
            signInBtn.isHidden = true
            btn.isHidden = false
            sendSMS(number: num)
        }
    }
    
    
    func sendSMS(number: String){
        self.rnd = Int(drand48() * 100000)
        numberTF.text = String(self.rnd)
        numberTF.placeholder = "*****"
        let session = URLSession.shared
//        let url = URL(string: (getsmsurl(msg: String(self.rnd), number: number)))!
//        session.dataTask(with: url) {(data, response, error) in }.resume()
    }
    
    func getID()->String{
        if let officers = UserDefaults.standard.object(forKey: "Officer") as? Data{
            if let officer_array = NSKeyedUnarchiver.unarchiveObject(with: officers) as? [Officer]{
                for officer in officer_array{
                    if officer.PersonalMobile == self.num{
                        return officer.userId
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
            self.performSegue(withIdentifier: "loginSucess", sender: self)
            
            numberTF.isHidden = true
            btn.isHidden = true
            messageLabel.isHidden = true
            signInBtn.isHidden = true
        }else{
            numberTF.isHidden = false
            btn.isHidden = false
            messageLabel.isHidden = false
            btn.isHidden = true
            numberTF.text = ""
        }
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        UserDefaults.standard.set(true, forKey: "edit")
        UserDefaults.standard.synchronize()
        
        var isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        let hide =  UserDefaults.standard.bool(forKey: "hide")
        if hide {
            tabBarController?.selectedIndex = 0
            UserDefaults.standard.set(false, forKey: "hide")
            UserDefaults.standard.synchronize()
        }else if isLoggedIn{
            self.performSegue(withIdentifier: "loginSucess", sender: self)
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
        
        
    }

    override func viewDidDisappear(_ animated: Bool) {
        flag = false
    }
    
    func getsmsurl(msg: String,number: String)->String{
        return "api.equalinformatix.com/api/sendsms/plain?user=tawsif&password=synchronise$1000&sender=Friend&SMSText=messagetext&GSM="+number
    }

}

