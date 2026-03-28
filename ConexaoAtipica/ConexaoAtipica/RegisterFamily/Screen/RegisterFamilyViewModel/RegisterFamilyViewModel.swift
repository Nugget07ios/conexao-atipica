//
//  RegisterFamilyViewModel.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 28/03/26.
//

protocol RegisterFamilyViewModelProtocol: AnyObject {
    func didTapedOfAutism(_ level: String)
}

class RegisterFamilyViewModel {
    
    weak var delegate: RegisterFamilyViewModelProtocol?
    
    var autimlevel: String?
    
    func setAutismLevel(_ level: String) {
        autimlevel = level
        delegate?.didTapedOfAutism(level)
    }
}

