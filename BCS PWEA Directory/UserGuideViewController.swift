//
//  UserGuideViewController.swift
//  BCS PWEA Directory
//
//  Created by Tawsif Khan on 31/12/2018.
//  Copyright © 2018 PWEA. All rights reserved.
//

import UIKit

class UserGuideViewController: UIViewController {

    @IBOutlet weak var menuButton: UIBarButtonItem!
    override func viewDidLoad() {
        super.viewDidLoad()
sideMenu()
        // Do any additional setup after loading the view.
    }
    
    func sideMenu(){
        print("here")
        if revealViewController() != nil{
            menuButton.target = revealViewController()
            menuButton.action = #selector(SWRevealViewController.revealToggle(_:))
            revealViewController()?.rearViewRevealWidth = 275
            
            view.addGestureRecognizer(self.revealViewController().panGestureRecognizer())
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

}
