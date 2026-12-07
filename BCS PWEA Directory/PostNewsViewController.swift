//
//  PostNewsViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 18/10/2019.
//  Copyright © 2019 PWEA. All rights reserved.
//

import UIKit

class PostNewsViewController: UIViewController,UINavigationControllerDelegate,  UIImagePickerControllerDelegate {
    
    
    @IBOutlet weak var titleField: UITextField!
    @IBOutlet weak var newField: UITextView!
    @IBOutlet weak var dateField: UITextField!
    var loadingalert :  UIAlertController!
    @IBOutlet weak var imageview: UIImageView!
    @IBAction func uploadNews(_ sender: Any) {
        
        let check = NetworkCheck()
        if check.isInternetAvailable(){
            loadingalert = displaySignUpPendingAlert()
            imageUploadRequest()
        }
    }
    
    
    
    var imagePicker = UIImagePickerController()
    @IBAction func pickImage(_ sender: Any) {
        if UIImagePickerController.isSourceTypeAvailable(.savedPhotosAlbum){
            print("Button capture")
            
            imagePicker.delegate = self
            imagePicker.sourceType = .savedPhotosAlbum
            imagePicker.allowsEditing = false
            
            present(imagePicker, animated: true, completion: nil)
        }
    }
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [String : Any]) {
        if let image = info[UIImagePickerControllerOriginalImage] as? UIImage {
            imageview.isHidden = false;
            imageview.image = image
        }
        
        picker.dismiss(animated: true, completion: nil);
    }
    
    //Uidate picker
    let datePicker = UIDatePicker()
    
    @IBAction func pickDate(_ sender: Any) {
        
        //        UIDatePicker.addTarget(self, action: #selector(dateChanged(_:)), for: .valueChanged)
        showDatePicker()
        
    }
    
    func dateChanged(_ sender: UIDatePicker) {
        let components = Calendar.current.dateComponents([.year, .month, .day], from: sender.date)
        if let day = components.day, let month = components.month, let year = components.year {
            dateField.text = "\(day) \(month) \(year)"
            print("\(day) \(month) \(year)")
        }
    }
    
    func showDatePicker(){
        //Formate Date
        datePicker.datePickerMode = .date
        
        //ToolBar
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        
        //done button & cancel button
        let doneButton = UIBarButtonItem(title: "Done", style: UIBarButtonItemStyle.bordered, target: self, action: #selector(self.donedatePicker))
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonSystemItem.flexibleSpace, target: nil, action: nil)
        let cancelButton = UIBarButtonItem(title: "Cancel", style: UIBarButtonItemStyle.bordered, target: self, action: #selector(self.cancelDatePicker))
        toolbar.setItems([doneButton,spaceButton,cancelButton], animated: false)
        
        // add toolbar to textField
        dateField.inputAccessoryView = toolbar
        // add datepicker to textField
        dateField.inputView = datePicker
        
    }
    
    @objc func donedatePicker(){
        //For date formate
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        dateField.text = formatter.string(from: datePicker.date)
        //dismiss date picker dialog
        self.view.endEditing(true)
    }
    
    @objc func cancelDatePicker(){
        //cancel button dismiss datepicker dialog
        self.view.endEditing(true)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        if(!isAdmin()){
           adminAlert()
        }
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        imageview.isHidden = true
        showDatePicker()
        // Do any additional setup after loading the view.
        
        let tap = UITapGestureRecognizer(target: self.view, action: #selector(UIView.endEditing))
        view.addGestureRecognizer(tap)
    }
    
    func textFieldShouldReturn(_ textField: UITextField)-> Bool{
        textField.resignFirstResponder()
        
        return true
    }
    
    @IBAction func onBackPressed(_ sender: Any) {
        
        UserDefaults.standard.set(true, forKey: "edit")
        UserDefaults.standard.synchronize()
        
        UserDefaults.standard.set(true, forKey: "goHome")
        UserDefaults.standard.synchronize()
        dismiss(animated: true, completion: nil)
    }
    
    
    func imageUploadRequest() {
        
        let myUrl = NSURL(string: "http://www.bcspwea.com.bd/pwd/news_insert_ios.php");
        
        let request = NSMutableURLRequest(url:myUrl as! URL);
        request.httpMethod = "POST"
        
        let param = ["title": titleField.text!, "body": newField.text!, "validdate":dateField.text!]
        
        let boundary = generateBoundaryString()


        var imageData : NSData?;
        if imageview.image != nil {
                    request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
            imageData = UIImageJPEGRepresentation(imageview.image!, 1)! as NSData
            request.httpBody = createBodyWithParameters(parameters: param as? [String : String], filePathKey: "file", imageDataKey: imageData! as NSData, boundary: boundary) as Data
            
        }else{
            request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            request.httpBody = param.percentEncoded()

//            request.httpBody = createBodyWithParameters(parameters: param as? [String : String], filePathKey: "file", imageDataKey: nil, boundary: boundary) as Data
        }
        //myActivityIndicator.startAnimating();
        
        print(String(data: request.httpBody!, encoding: .utf8))
        let task =  URLSession.shared.dataTask(with: request as URLRequest,
                                               completionHandler: {
                                                (data, response, error) -> Void in
                                                if let data = data {
                                                    let responseString = String(data: data, encoding: .utf8)
                                                    print("responseString = \(responseString)")
                                                    print("Error ",response)
                                                    if self.loadingalert != nil{
                                                        self.loadingalert.dismiss(animated: true, completion: nil)
                                                        self.dismiss(animated: true, completion: nil)
                                                    }
                                                }
        })
        task.resume()
        
        
    }
    
    
    func createBodyWithParameters(parameters: [String: String]?, filePathKey: String?, imageDataKey: NSData?, boundary: String) -> NSData {
        let body = NSMutableData();
        
        if parameters != nil {
            
            let mimetype = "application/x-www-form-urlencoded"
            for (key, value) in parameters! {
                print(key, value)
                body.appendString(string: "--\(boundary)\r\n")
                body.appendString(string: "Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n")
               // body.appendString(string: "Content-Type: \(mimetype)\r\n\r\n")
                body.appendString(string: "\(value)\r\n")
            }

        }
        
        if imageDataKey != nil{
        let filename = "user-profile.jpg"
        
        let mimetype = "image/jpg"
        
        body.appendString(string: "--\(boundary)\r\n")
        body.appendString(string: "Content-Disposition: form-data; name=\"\(filePathKey!)\"; filename=\"\(filename)\"\r\n")
        body.appendString(string: "Content-Type: \(mimetype)\r\n\r\n")
        body.append(imageDataKey as! Data)
        body.appendString(string: "\r\n")
        
        body.appendString(string: "--\(boundary)--\r\n")
        }
        return body
    }
    
    func generateBoundaryString() -> String {
        return "Boundary-\(NSUUID().uuidString)"
    }
    
    
    func displaySignUpPendingAlert() -> UIAlertController {
        //create an alert controller
        let pending = UIAlertController(title: "    ", message: "\n Please wait \n It may take few moments.", preferredStyle: .alert)
        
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
        
        return pending
    }
    
    func isAdmin() -> Bool{

        let userId = UserDefaults.standard.string(forKey: "userId")
        
        if(!UserDefaults.standard.bool(forKey: "isLoggedIn")){
            return false;
        }
        
        var number = UserDefaults.standard.string(forKey: "number1")
        if(userId != number){
            return true;
        }
        number = UserDefaults.standard.string(forKey: "number2")
        if(userId != number){
            return true;
        }
        number = UserDefaults.standard.string(forKey: "number3")
        if(userId != number){
            return true;
        }
        number = UserDefaults.standard.string(forKey: "number4")
        if(userId != number){
            return true;
        }
        
        return false;
    }
    
    func adminAlert() {
        
        // create the alert
        let alert = UIAlertController(title: "Alert", message: "You are not an Admin to anounce, please Login as an Admin", preferredStyle: UIAlertControllerStyle.alert)
        
        // add an action (button)
        alert.addAction(UIAlertAction(title: "OK", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in
            //print("update")
            
            self.dismiss(animated: true, completion: nil)
            
        }))
        //        alert.addAction(UIAlertAction(title: "Ok", style: UIAlertActionStyle.default, handler: {(alert: UIAlertAction!) in }))
        
        
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    
    
}// extension for impage uploading

extension NSMutableData {
    
    func appendString(string: String) {
        let data = string.data(using: String.Encoding.utf8, allowLossyConversion: true)
        append(data!)
    }
}
extension Dictionary {
    func percentEncoded() -> Data? {
        return map { key, value in
            let escapedKey = "\(key)".addingPercentEncoding(withAllowedCharacters: .urlQueryValueAllowed) ?? ""
            let escapedValue = "\(value)".addingPercentEncoding(withAllowedCharacters: .urlQueryValueAllowed) ?? ""
            return escapedKey + "=" + escapedValue
            }
            .joined(separator: "&")
            .data(using: .utf8)
    }
}

extension CharacterSet {
    static let urlQueryValueAllowed: CharacterSet = {
        let generalDelimitersToEncode = ":#[]@" // does not include "?" or "/" due to RFC 3986 - Section 3.4
        let subDelimitersToEncode = "!$&'()*+,;="
        
        var allowed = CharacterSet.urlQueryAllowed
        allowed.remove(charactersIn: "\(generalDelimitersToEncode)\(subDelimitersToEncode)")
        return allowed
    }()
}

/*
 // MARK: - Navigation
 
 // In a storyboard-based application, you will often want to do a little preparation before navigation
 override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
 // Get the new view controller using segue.destination.
 // Pass the selected object to the new view controller.
 }
 */


