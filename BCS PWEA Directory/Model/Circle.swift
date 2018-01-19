//
//  Circle.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 12/11/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import Foundation
class Circle: NSObject,NSCoding{
    var Id:String!
    var Circle_Name:String!
    var Circle_Zone: String!
    
    init(Id:String,Circle_Name:String, Circle_Zone:String) {
        self.Id = Id
        self.Circle_Name = Circle_Name
        self.Circle_Zone = Circle_Zone
    }
    
    override init() {
        
    }
    
    func encode(with aCoder: NSCoder) {
        aCoder.encode(self.Id, forKey: "Id")
        aCoder.encode(self.Circle_Name, forKey: "Circle_Name")
        aCoder.encode(self.Circle_Zone, forKey: "Circle_Zone")
    }
    
    required convenience init?(coder aDecoder: NSCoder) {
        self.init()
        self.Id = aDecoder.decodeObject(forKey: "Id") as? String
        self.Circle_Name = aDecoder.decodeObject(forKey: "Circle_Name") as? String
        self.Circle_Zone = aDecoder.decodeObject(forKey: "Circle_Zone") as? String
    }
}
