//
//  Division.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 12/11/2017.
//  Copyright © 2017 PWEA. All rights reserved.
//

import Foundation

class Division: NSObject,NSCoding{
    var Id:String!
    var Division_Name:String!
    var Division_Circle:String!
    
    init(Id:String,Division_Name:String,Division_Circle:String) {
        self.Id = Id
        self.Division_Circle = Division_Circle
        self.Division_Name = Division_Name
    }
    override init() {
        
    }
    
    func encode(with aCoder: NSCoder) {
        aCoder.encode(self.Id, forKey: "Id")
        aCoder.encode(self.Division_Name, forKey: "Division_Name")
        aCoder.encode(self.Division_Circle, forKey: "Division_Circle")
    }
    
    required convenience init?(coder aDecoder: NSCoder) {
        self.init()
        self.Id = aDecoder.decodeObject(forKey: "Id") as? String
        self.Division_Name = aDecoder.decodeObject(forKey: "Division_Name") as? String
        self.Division_Circle = aDecoder.decodeObject(forKey: "Division_Circle") as? String
    }
}
