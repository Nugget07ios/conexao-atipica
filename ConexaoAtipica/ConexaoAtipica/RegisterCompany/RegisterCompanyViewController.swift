//
//  RegisterViewController.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 24/03/26.
//

import UIKit

class RegisterCompanyViewController: UIViewController {
    
    var screen: RegisterCompanyScreen = RegisterCompanyScreen()
    
    override func loadView() {
        view = screen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        navigationItem.hidesBackButton = true
    }
}
