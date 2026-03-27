//
//  Validator.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 25/03/26.
//

import Foundation

struct Validator {
    
    static func isValidName(_ name: String) -> Bool {
        !name.isEmpty && name.count > 3
    }
    
    static func isValidEmail(_ email: String) -> Bool {
        let regex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let emailValidationPredicate = NSPredicate(format: "SELF MATCHES %@", regex)
        return emailValidationPredicate.evaluate(with: email)
    }
    
    static func isValidCNPJ(_ cnpj: String) -> Bool {
        let numbers = cnpj.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
        return !numbers.isEmpty && numbers.count == 14
        
    }
    
    static func isValidatePassword(_ password: String) -> Bool {
        !password.isEmpty && password.count >= 6
        
    }
    
    static func isValidatePasswordConfirmation(_ password: String, _ confirmPasword: String) -> Bool {
        !confirmPasword.isEmpty && password == confirmPasword
    }
}
