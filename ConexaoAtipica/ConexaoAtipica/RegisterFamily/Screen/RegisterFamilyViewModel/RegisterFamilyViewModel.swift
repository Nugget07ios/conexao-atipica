//
//  RegisterFamilyViewModel.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 28/03/26.
//
import Foundation



protocol RegisterFamilyViewModelProtocol: AnyObject {
    func didUpdateAutismLevel(_ level: String)
    func didUpdateBirthDate(_ date: String)
    func didRegisterSucceed(message: String)
    func didRegisterFail(message: String)
}

class RegisterFamilyViewModel {
    
    weak var delegate: RegisterFamilyViewModelProtocol?
    var autismLevel: String?
    var dateBirth: String?
    
    func setAutismLevel(_ level: String) {
        autismLevel = level
        delegate?.didUpdateAutismLevel(level)
    }
    
    func setBirthDate(_ date: String){
        dateBirth = date
        delegate?.didUpdateBirthDate(date)
    }
    
    func validRegisterFamily(responsibleName: String, nameDependent: String, birthDependent: String, autismLevel: String?, emailFamily: String, password: String, repeatPassword: String ){
        
        guard Validator.isValidName(responsibleName) else {
            delegate?.didRegisterFail(message:"nome do responsável inválido")
            return
        }
        guard Validator.isValidName(nameDependent) else {
            delegate?.didRegisterFail(message:"nome do dependente inválido")
            return
        }
        guard Validator.isValidBirthDate(birthDependent) else {
            delegate?.didRegisterFail(message:"data inválida")
            return
        }
        guard let autismLevelValidator = autismLevel , Validator.isValidAutismNivel(autismLevelValidator) else {
            delegate?.didRegisterFail(message: "nível não selecionado")
            return
        }
        
        guard Validator.isValidEmail(emailFamily) else {
            delegate?.didRegisterFail(message:"e-mail valido")
            return
        }
        guard Validator.isValidPassword(password) else {
            delegate?.didRegisterFail(message:"Digite uma senha com no minimo 6 caractéries")
            return
        }
        guard Validator.isValidPasswordConfirmation(password, repeatPassword) else {
            delegate?.didRegisterFail(message:"As senhas não correspondem")
            return
        }
        delegate?.didRegisterSucceed(message:"Cadastro realizado com sucesso")
    }
}

struct Validator {
    
    static func isValidName(_ name: String) -> Bool {
        !name.isEmpty && name.count > 3
    }
    
    static func isValidEmail(_ email: String) -> Bool {
        let regex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let emailValidationPredicate = NSPredicate(format: "SELF MATCHES %@", regex)
        return emailValidationPredicate.evaluate(with: email)
    }
    
    static func isValidAutismNivel(_ nivel: String) -> Bool {
        !nivel.isEmpty
    }
    
    static func isValidBirthDate(_ date: String) -> Bool {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        formatter.isLenient = false
        
        guard let birthDate = formatter.date(from: date) else {
            return false
        }
        return birthDate <= Date()
    }
    
    static func isValidPassword(_ password: String) -> Bool {
        !password.isEmpty && password.count >= 6
    }
    
    static func isValidPasswordConfirmation(_ password: String, _ confirmPasword: String) -> Bool {
        !confirmPasword.isEmpty && password == confirmPasword
    }
}


