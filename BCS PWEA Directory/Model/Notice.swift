//
//  Notice.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 12/09/2019.
//  Copyright © 2019 PWEA. All rights reserved.
//

import Foundation

class Notice:NSObject,NSCoding {
    
    
    
    public var id: String!
    public var title: String!
    public var body: String!
    public var valid_date: String!
    public var image: String!
    
    init(id: String, title: String, body: String, valid_date: String, image: String) {
        self.id = id
        self.title = title
        self.body = body
        self.valid_date = valid_date
        self.image = image
    }
    
    override init() {
        
    }
    
    func encode(with aCoder: NSCoder) {
        aCoder.encode(self.title, forKey: "title")
        aCoder.encode(self.body, forKey: "body")
        aCoder.encode(self.id, forKey: "id")
        aCoder.encode(self.image, forKey: "Image")
        aCoder.encode(self.valid_date, forKey: "valid_date")
    }
    
    required convenience init?(coder aDecoder: NSCoder) {
        self.init()
        self.title = aDecoder.decodeObject(forKey: "title") as? String
        self.body = aDecoder.decodeObject(forKey: "body") as? String
        self.id = aDecoder.decodeObject(forKey: "id") as? String
        self.image = aDecoder.decodeObject(forKey: "Image") as? String
        self.valid_date = aDecoder.decodeObject(forKey: "valid_date") as? String
    }
}
