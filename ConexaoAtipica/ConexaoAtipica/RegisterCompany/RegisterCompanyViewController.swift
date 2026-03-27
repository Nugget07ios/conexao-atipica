//
//  RegisterViewController.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 24/03/26.
//

import UIKit

class RegisterCompanyViewController: UIViewController {
   
    var screen: RegisterCompanyScreen = RegisterCompanyScreen()
    var registerModel: RegisterCompanyViewModel = RegisterCompanyViewModel()
    
    override func loadView() {
        view = screen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configProtocols()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        navigationItem.hidesBackButton = true
    }
    
    func configProtocols() {
        screen.delegate = self
        registerModel.delegate = self
    }
}

extension RegisterCompanyViewController: RegisterCompanyScreenProtocol {
    func tappedBackButton() {
        navigationController?.popViewController(animated: true)
    }
    
    func tappedRegisterButton() {
        let nameClinic = screen.nameClinicTextField.text ?? ""
        let emailClinic = screen.emailTextField.text ?? ""
        let cNPJClinic = screen.cnpjTextField.text ?? ""
        let pasword = screen.passwordTextField.text ?? ""
        let confirmPasword = screen.repeatPasswordTextField.text ?? ""
        
        registerModel.register(nameClinic: nameClinic, emailClinic: emailClinic, cNPJClinic: cNPJClinic, pasword: pasword, confirmPasword: confirmPasword)
    }
}
    
extension RegisterCompanyViewController: RegisterCompanyViewModelProtocol {
    func registerDidFilure(message: String) {
        AlertController.showConfirmAlertController(title: "Erro", message: message, controller: self)
    }
    
    func registerDidSuceeed() {
        AlertController.showConfirmAlertController(title: "Sucesso", message: "Cadatro realizado com sucesso", controller: self)
    }    
}
    
    

