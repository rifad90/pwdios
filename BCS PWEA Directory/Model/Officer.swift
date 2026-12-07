//
//  Officer.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 11/11/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import Foundation

class Officer: NSObject,NSCoding{

    public var userId: String! = ""
    public var SN: String! = ""
    public var Name: String! = ""
    public var Batch: String! = ""
    public var Designation: String! = ""
    public var Sub_cadre: String! = ""
    public var Zone: String! = ""
    public var Circle: String! = ""
    public var Division: String! = ""
    public var Sub_division: String! = ""
    public var DOB: String! = ""
    public var HomeDistrict: String! = ""
    public var Blood: String! = ""
    public var OfficialEmail: String! = ""
    public var PersonalEmail: String! = ""
    public var OffcialNumber: String! = ""
    public var Fax: String! = ""
    public var OfficialMobileNumber: String! = ""
    public var PersonalMobile: String! = ""
    public var Date: String! = ""
    public var Image: Data! = nil
    public var PersonalNumberOfficel: String! = ""
    public var Time: String! = ""
    public var UpdateDate:  String! = ""
    public var ImageUrl: String! = ""
    
    init(userId:String,SN:String,Name:String,Batch:String,Designation:String,Sub_cadre:String,Zone:String,Circle:String,Division:String,Sub_division:String,DOB:String,HomeDistrict:String,Blood:String,OfficialEmail:String,PersonalEmail:String,OffcialNumber:String,Fax:String,OfficialMobileNumber:String,PersonalMobile:String,Date:String,Image: Data,PersonalNumberOfficel:String,Time:String, UpdateDate: String, ImageUrl:String){
        
        self.userId = userId
        self.SN = SN
        self.Name = Name
        self.Division = Division
        self.Designation = Designation
        self.Batch = Batch
        self.Sub_cadre = Sub_cadre
        self.Sub_division = Sub_division
        self.Zone = Zone
        self.Circle = Circle
        self.DOB = DOB
        self.HomeDistrict = HomeDistrict
        self.Blood = Blood
        self.OfficialMobileNumber = OfficialMobileNumber
        self.OfficialEmail = OfficialEmail
        self.PersonalEmail = PersonalEmail
        self.PersonalMobile = PersonalMobile
        self.OffcialNumber = OffcialNumber
        self.PersonalNumberOfficel = PersonalNumberOfficel
        self.Fax = Fax
        self.Image = Image
        self.Time = Time
        self.Date = Date
        self.UpdateDate = UpdateDate
        self.ImageUrl = ImageUrl
    }
    
    func setImage(image: Data ){
//        aCoder.encode(self.Image, forKey: "Image")

    }
    
    override init() {
        
    }
    
    func encode(with aCoder: NSCoder) {
        aCoder.encode(self.userId, forKey: "userId")
        aCoder.encode(self.SN, forKey: "SN")
        aCoder.encode(self.Name, forKey: "Name")
        aCoder.encode(self.Blood, forKey: "Blood")
        aCoder.encode(self.Batch, forKey: "Batch")
        aCoder.encode(self.Division, forKey: "Division")
        aCoder.encode(self.Sub_division, forKey: "Sub_division")
        aCoder.encode(self.Sub_cadre, forKey: "Sub_cadre")
        aCoder.encode(self.Circle, forKey: "Circle")
        aCoder.encode(self.HomeDistrict, forKey: "HomeDistrict")
        aCoder.encode(self.Designation, forKey: "Designation")
        aCoder.encode(self.Zone, forKey: "Zone")
        aCoder.encode(self.DOB, forKey: "DOB")
        aCoder.encode(self.OfficialMobileNumber, forKey: "OfficialMobileNumber")
        aCoder.encode(self.PersonalNumberOfficel, forKey: "PersonalNumberOfficel")
        aCoder.encode(self.OfficialEmail, forKey: "OfficialEmail")
        aCoder.encode(self.PersonalEmail, forKey: "PersonalEmail")
        aCoder.encode(self.OffcialNumber, forKey: "OffcialNumber")
        aCoder.encode(self.PersonalMobile, forKey: "PersonalMobile")
        aCoder.encode(self.Time, forKey: "Time")
        aCoder.encode(self.Date, forKey: "Date")
        aCoder.encode(self.Image, forKey: "Image")
        aCoder.encode(self.Fax, forKey: "Fax")
        aCoder.encode(self.UpdateDate, forKey: "UpdateDate")
        aCoder.encode(self.ImageUrl, forKey: "ImageUrl")
        
    }
    
    required convenience init?(coder aDecoder: NSCoder) {
        self.init()
        self.userId = aDecoder.decodeObject(forKey: "userId") as? String
        self.SN = aDecoder.decodeObject(forKey: "SN") as? String
        self.Name = aDecoder.decodeObject(forKey: "Name") as? String
        self.Batch = aDecoder.decodeObject(forKey: "Batch") as? String
        self.Designation = aDecoder.decodeObject(forKey: "Designation") as? String
        self.Blood = aDecoder.decodeObject(forKey: "Blood") as? String
        self.Sub_cadre = aDecoder.decodeObject(forKey: "Sub_cadre") as? String
        self.Zone = aDecoder.decodeObject(forKey: "Zone") as? String
        self.Circle = aDecoder.decodeObject(forKey: "Circle") as? String
        self.Division = aDecoder.decodeObject(forKey: "Division") as? String
        self.Sub_division = aDecoder.decodeObject(forKey: "Sub_division") as? String
        self.DOB = aDecoder.decodeObject(forKey: "DOB") as? String
        self.HomeDistrict = aDecoder.decodeObject(forKey: "HomeDistrict") as? String
        self.OffcialNumber = aDecoder.decodeObject(forKey: "OffcialNumber") as? String
        self.OfficialEmail = aDecoder.decodeObject(forKey: "OfficialEmail") as? String
        self.PersonalEmail = aDecoder.decodeObject(forKey: "PersonalEmail") as? String
        self.PersonalMobile = aDecoder.decodeObject(forKey: "PersonalMobile") as? String
        self.PersonalNumberOfficel = aDecoder.decodeObject(forKey: "PersonalNumberOfficel") as? String
        self.Date = aDecoder.decodeObject(forKey: "Date") as? String
        self.Image = aDecoder.decodeObject(forKey: "Image") as? Data
        self.Time = aDecoder.decodeObject(forKey: "Time") as? String
        self.Fax = aDecoder.decodeObject(forKey: "Fax") as? String
        self.OfficialMobileNumber = aDecoder.decodeObject(forKey: "OfficialMobileNumber") as? String
        self.UpdateDate = aDecoder.decodeObject(forKey: "UpdateDate") as? String
        self.ImageUrl = aDecoder.decodeObject(forKey: "ImageUrl") as? String

    }
    
}
