//
//  RegisterFamilyViewController.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 27/03/26.
//

import UIKit

class RegisterFamilyViewController: UIViewController {
    
    var screen: RegisterFamily = RegisterFamily()
    var viewModel: RegisterFamilyViewModel = RegisterFamilyViewModel()
    
    let datePickerView = UIView()
    let datePicker = UIDatePicker()
    let datePickerToolbar = UIToolbar()
    let buttonDatePickerToolbar = UIBarButtonItem()
    
    override func loadView() {
        view = screen
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        screen.delegate = self
        viewModel.delegate = self
        configureBirthDatePicker()
    }
    
    func configureBirthDatePicker(){
        
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        datePicker.datePickerMode = .date
        datePicker.maximumDate = Date()
        datePicker.preferredDatePickerStyle = .wheels
        datePicker.countDownDuration = 34.0
        datePicker.addTarget(self, action: #selector (tappedDatePicker), for: .valueChanged)
        
        datePickerToolbar.sizeToFit()
        datePickerToolbar.setItems([buttonDatePickerToolbar], animated: true)
        datePickerToolbar.backgroundColor = .backgrondView
        
        buttonDatePickerToolbar.tintColor = UIColor.buttonPrimary
        buttonDatePickerToolbar.title = " Selecionar data de nascimento"
        buttonDatePickerToolbar.target = self
        buttonDatePickerToolbar.action = #selector(confirmBirthDate)
        
        screen.birthDependentTextField.inputView = datePicker
        screen.birthDependentTextField.inputAccessoryView = datePickerToolbar
    }
    
    @objc func tappedDatePicker() {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        screen.birthDependentTextField.text = formatter.string(from: datePicker.date)
    }
    
    @objc func confirmBirthDate() {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        let date = formatter.string(from: datePicker.date)
        viewModel.setBirthDate( date)
        screen.birthDependentTextField.resignFirstResponder()
    }
    
    func didTapedNivelOfAutism () {
        let alert =  UIAlertController(title: "Nivel de Autismo", message: nil, preferredStyle: .actionSheet)
        
        alert.addAction(UIAlertAction(title: "Nível 1", style: .default, handler: { _ in
            self.viewModel.setAutismLevel("  Nível 1")
        }))
        
        alert.addAction(UIAlertAction(title: "Nível 2", style: .default, handler: { _ in
            self.viewModel.setAutismLevel("  Nível 2")
        }))
        
        alert.addAction(UIAlertAction(title: "Nível 3", style: .default, handler: { _ in
            self.viewModel.setAutismLevel("  Nível 3")
        }))
        
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        present(alert, animated: true)
    }
}

extension RegisterFamilyViewController: RegisterFamilyProtocol {
    
    func tappedBackButton() {
        
    }
    
    func tappedNivelOfAutism() {
        didTapedNivelOfAutism()
    }
    
    func tappedRegisterButton() {
        let nameResponsible = screen.nameResponsibleTextField.text ?? ""
        let nameDependent = screen.nameDependentTextField.text ?? ""
        let birthDependent = screen.birthDependentTextField.text ?? ""
        let nivelAutism = viewModel.autismLevel
        let emailFamily = screen.emailTextField.text ?? ""
        let password = screen.passwordTextField.text ?? ""
        let repeatPassword = screen.repeatPasswordTextField.text ?? ""
        
        viewModel.validRegisterFamily(responsibleName: nameResponsible, nameDependent: nameDependent, birthDependent: birthDependent, autismLevel: nivelAutism, emailFamily: emailFamily, password: password, repeatPassword: repeatPassword)
    }
}

extension RegisterFamilyViewController: RegisterFamilyViewModelProtocol {
    func didRegisterSucceed(message: String) {
        AlertController.showConfirmAlertController(title: "Sucesso", message: message, controller: self)
    }
    
    func didRegisterFail(message: String) {
        AlertController.showConfirmAlertController(title: "Error", message: message, controller: self)
    }
    
    func didUpdateBirthDate(_ date: String) {
        screen.birthDependentTextField.text = date
    }
    
    func didUpdateAutismLevel(_ level: String) {
        screen.nivelOfAutismButton.setAttributedTitle(NSAttributedString(string:  level,
                                                                         attributes: [.foregroundColor: UIColor.systemGray]), for: .normal)
    }
}

struct AlertController {
  static func showConfirmAlertController(title: String, message: String, controller: UIViewController) {
    let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
    let okButton = UIAlertAction(title: "OK", style: .default, handler: nil)
    alertController.addAction(okButton)
    controller.present(alertController, animated: true)
  }
}
