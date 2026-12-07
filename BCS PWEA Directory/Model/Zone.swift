//
//  Zone.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 11/11/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import Foundation

class Zone: NSObject,NSCoding{
    
    
    public var Id: String!
    public var Zone_Name: String!
    
    init(Id: String, Zone_Name: String) {
        self.Id = Id
        self.Zone_Name = Zone_Name
    }
    
    override init() {
        
    }
    
    func encode(with aCoder: NSCoder) {
        aCoder.encode(self.Id, forKey: "Id")
        aCoder.encode(self.Zone_Name, forKey: "Zone_Name")
    }
    
    required convenience init?(coder aDecoder: NSCoder) {
        self.init()
        self.Id = aDecoder.decodeObject(forKey: "Id") as? String
        self.Zone_Name = aDecoder.decodeObject(forKey: "Zone_Name") as? String
    }
}
