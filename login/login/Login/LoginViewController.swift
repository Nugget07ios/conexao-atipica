//
//  ViewController.swift
//  login
//
//  Created by Felipe iOS on 13/03/26.
//

import UIKit

class LoginViewController: UIViewController {
    
    var screen:LoginScreen?
    
    override func loadView() {
        screen = LoginScreen()
        view = screen
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }


}
