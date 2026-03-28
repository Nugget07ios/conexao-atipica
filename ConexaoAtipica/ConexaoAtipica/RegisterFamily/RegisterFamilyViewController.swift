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
    
    override func loadView() {
        view = screen
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        screen.delegate = self
        viewModel.delegate = self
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
        
    }
}

extension RegisterFamilyViewController: RegisterFamilyViewModelProtocol {
    func didTapedOfAutism(_ level: String) {
        screen.nivelOfAutismButton.setAttributedTitle(NSAttributedString(string:  level,
                                                                         attributes: [.foregroundColor: UIColor.systemGray]), for: .normal)
    }
}
