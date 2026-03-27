//
//  RegisterCompanyViewModel.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 24/03/26.
//

import Foundation
import UIKit

protocol RegisterCompanyViewModelProtocol: AnyObject {
    func registerDidFilure(message: String)
    func registerDidSuceeed()
}

class RegisterCompanyViewModel {
    
    weak var delegate: RegisterCompanyViewModelProtocol?
    
    func register(nameClinic: String, emailClinic: String, cNPJClinic: String, pasword: String, confirmPasword: String) {
        
        guard Validator.isValidName(nameClinic) else {
            delegate?.registerDidFilure(message: "Insira um nome valido!")
            print("Insira um nome valido!")
            return
        }
        
        guard Validator.isValidCNPJ(cNPJClinic) else {
            delegate?.registerDidFilure(message: "Digite um CNPJ valido!")
            print("Digite um CNPJ valido!")
            return
        }
        
        guard Validator.isValidEmail(emailClinic) else {
            delegate?.registerDidFilure(message: "Email invalido!")
            print("Email invalido!")
            return
        }
        
        guard Validator.isValidatePassword(pasword) else {
            delegate?.registerDidFilure(message: "Digite uma senha com mais de 6 caracteres!")
            print("Digite uma senha com mais de 6 caracteres!")
            return
        }
  
        guard Validator.isValidatePasswordConfirmation(confirmPasword, pasword) else {
            delegate?.registerDidFilure(message: "As senhas não correspondem!")
            return
        }
        
        delegate?.registerDidSuceeed()
    }
}
