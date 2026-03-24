//
//  ViewController.swift
//  login
//
//  Created by Felipe iOS on 13/03/26.
//

import UIKit

enum LoginType {
    case client
    case enterprise
}

class LoginViewController: UIViewController {
    
    private var selectedLoginType: LoginType = .client
    
    let  screen:LoginScreen = LoginScreen()
    
    
    override func loadView() {
        screen.delegate(delegate: self)
        screen.configTextFieldDelegate(delegate: self)
        view = screen
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    func updateUISelectionButton(buttonSelect:UIButton,buttonNotSelection:UIButton){
        buttonSelect.backgroundColor = UIColor(red: 111/255.0, green: 143/255.0, blue: 226/255.0, alpha: 1)
        buttonSelect.setTitleColor(.white, for: .normal)
        
        
        buttonNotSelection.setTitleColor(UIColor(red: 111/255.0, green: 143/255.0, blue: 226/255.0, alpha: 1), for: .normal)
        buttonNotSelection.layer.borderColor = CGColor(red: 218/255.0, green: 219/255.0, blue: 235/255.0, alpha: 1)
        buttonNotSelection.layer.borderWidth = 1
        buttonNotSelection.backgroundColor = .white
    }
    
}


extension LoginViewController:LoginScreenProtocol{
    func tappedLogin() {
        print(#function)
    }
    
    func tappedRegister() {
        print(#function)
    }
    
    func tappedForgotPassword() {
       let controllerForgot = ForgotPassowrdScreenViewController()
        navigationController?.pushViewController(controllerForgot, animated: true)
    }
    
    func tappedLoginTabClient() {
        selectedLoginType = .client
        updateUISelectionButton(buttonSelect: screen.tabClientButton, buttonNotSelection: screen.tabEnterprisetButton)
    }
    func tappedLoginTabEnterprise() {
        selectedLoginType = .enterprise
        updateUISelectionButton(buttonSelect: screen.tabEnterprisetButton, buttonNotSelection: screen.tabClientButton)
    }
}

extension LoginViewController:UITextFieldDelegate{
    
}
