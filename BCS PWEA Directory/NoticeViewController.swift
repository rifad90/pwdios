//
//  NoticeViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 12/09/2019.
//  Copyright © 2019 PWEA. All rights reserved.
//

import UIKit

class NoticeViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    
    var notices = [Notice]()
    var loadingalert :  UIAlertController!
    
    @IBOutlet weak var tableview: UITableView!
    @IBAction func backPressed(_ sender: Any) {
        
        dismiss(animated: true, completion: nil)
    }
    
    
    func loginAlert() {
        
        // create the alert
        let alert = UIAlertController(title: "Alert", message: "You are not logged in, please Login", preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        alert.addAction(UIAlertAction(title: "OK", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in
            //print("update")
            
            self.dismiss(animated: true, completion: nil)
            
        }))
//        alert.addAction(UIAlertAction(title: "Ok", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in }))
        
        
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        
        if(!isLoggedIn){
            print(isLoggedIn);
            loginAlert()
            return
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        
        
        // Do any additional setup after loading the view.
        tableview.delegate = self
        tableview.dataSource = self
        
        notices = [Notice]()
        let check = NetworkCheck()
        
        if check.isInternetAvailable(){
            getNotice()
        }else{
            showAlertButtonTapped()
        }
        
//        tableview.reloadData()
    }
    
    func showAlertButtonTapped() {
        
        // create the alert
        let alert = UIAlertController(title: "No Internet Connection", message: "Make sure your device is connected to the internet", preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        alert.addAction(UIAlertAction(title: "OK", style: UIAlertActionStyle.default, handler: nil))
        
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    
    func getNotice(){
        
        self.loadingalert = self.displaySignUpPendingAlert()
        let configuration = URLSessionConfiguration.ephemeral
        let session = URLSession(configuration: configuration)
        
        let notice_url = "http://bcspwea.com.bd/pwd/news_retrive_general.php"
//        let session = URLSession.shared
        
        let url = URL(string: (notice_url))
        session.dataTask(with: url!) {(data, response, error) in
            if let responseData = data {
                do{
                    let json = try JSONSerialization.jsonObject(with: responseData, options: JSONSerialization.ReadingOptions.allowFragments)
                    print("message ", json)
                    if let dict = json as? NSDictionary{
                        if let res = dict["results"] as? NSArray{
                            for off in res{
                                if let notice = off as? NSDictionary{
                                    
                                    print("hey hey ",notice.value(forKey: "title") as! String)
                                    self.notices.append(Notice(id: notice.value(forKey: "id") as! String, title: notice.value(forKey: "title") as! String, body: notice.value(forKey: "body") as! String, valid_date: notice.value(forKey: "valid_date") as! String, image: notice.value(forKey: "news_image") as! String))
                                }else{
                                    //print("Not officers")
                                }
                            }
                        }else{
                            print("Failed")
                        }
                    }
                }catch{
                    print("Could not serialize")
                }
            }
            DispatchQueue.main.async {
                if self.loadingalert != nil {
                    self.loadingalert.dismiss(animated: true, completion: nil)
                }
                self.reload()
            }
            }.resume()
    }
    
    func reload(){
        
        self.tableview.reloadData()
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let screenSize = UIScreen.main.bounds
        let screenWidth = screenSize.width
        let screenHeight = screenSize.height
        
//        let imageView: UIImageView!
        let alert = UIAlertController(title: notices[indexPath.row].title, message: notices[indexPath.row].body, preferredStyle: .alert)

        if notices[indexPath.row].image != ""{
        let imageView = UIImageView(frame: CGRect(x: 10, y: 40, width: 250, height: screenHeight-10))
        imageView.downloadImageFrom(link: "http://bcspwea.com.bd/pwd/img/news/"+notices[indexPath.row].image, contentMode: UIViewContentMode.scaleAspectFit)
        //        imageView.image = UIImage(named: "man")
        alert.view.addSubview(imageView)
        let height = NSLayoutConstraint(item: alert.view, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: screenHeight-10)
        let width = NSLayoutConstraint(item: alert.view, attribute: .width, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1, constant: screenWidth*0.75)
        alert.view.addConstraint(height)
            alert.view.addConstraint(width)
        }
        let ok = UIAlertAction(title: "OK", style: .default, handler: { action in
        })
        alert.addAction(ok)
        
        
        self.present(alert, animated: true)

    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

        return self.notices.count
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        print("row ", indexPath.row)
        if let cell = tableView.dequeueReusableCell(withIdentifier: "NoticeTableCell")
            as? NoticeTableCell{
            
            var img: UIImage!
            var title: String!
            var body: String!
            let notice = notices[indexPath.row]
            var url = notice.image as String
            
            
            
            if url != "" && url != nil{
                
                cell.mainImg.isHidden = false;
                cell.mainImg.frame.size.height = 60;
                url = "http://bcspwea.com.bd/pwd/img/news/" + url
                cell.mainImg.downloadImageFrom(link: url, contentMode: UIViewContentMode.scaleAspectFit)
            }else{
                cell.mainImg.frame.size.height = 0;
                cell.mainImg.isHidden = true;
            }
            if notice.title != nil{
                title = notice.title
            }
            if  notice.body != nil{
                body = notice.body
            }
            cell.configureCell(title: title, body: body)
            
            
            return cell
        }else{
            print("nothing")
            return NoticeTableCell()
        }
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    
    func displaySignUpPendingAlert() -> UIAlertController {
        //create an alert controller
        let pending = UIAlertController(title: "    ", message: "\n Please wait \n It may take few minutes.", preferredStyle: .alert)
        
        //create an activity indicator
        let indicator = UIActivityIndicatorView(frame: pending.view.bounds)
        indicator.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        indicator.color = UIColor.green
        
        let text = UILabel()
        text.text = "Loading, it may take few minutes!!"
        text.textColor = UIColor.green
        
        //add the activity indicator as a subview of the alert controller's view
        pending.view.addSubview(indicator)
        pending.view.addSubview(text)
        
        indicator.isUserInteractionEnabled = false // required otherwise if there buttons in the UIAlertController you will not be able to press them
        indicator.startAnimating()
        
        self.present(pending, animated: true, completion: nil)
        print("Loadin")
        return pending
    }

}
