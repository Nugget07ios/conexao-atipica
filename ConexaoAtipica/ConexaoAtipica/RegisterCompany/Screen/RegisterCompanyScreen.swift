//
//  RegisterScreen.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 24/03/26.
//

import UIKit

protocol RegisterCompanyScreenProtocol: AnyObject {
    func tappedBackButton()
    func tappedRegisterButton()
}

class RegisterCompanyScreen: UIView {
    
    weak var delegate: RegisterCompanyScreenProtocol?
    
    lazy var backgroundImageView: UIImageView = {
        let IV = UIImageView()
        IV.translatesAutoresizingMaskIntoConstraints = false
        IV.image = UIImage(named: "backgroundApp")
        IV.contentMode = .scaleToFill
        return IV
    }()
    
    lazy var backButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        let image = UIImage(systemName: "chevron.left")
        button.setImage(image, for: .normal)
        button.tintColor = UIColor.brandPrimary
        button.addTarget(self, action: #selector(tappedBackButton), for: .touchUpInside)
        return button
    }()
    
    lazy var titleRegisterLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Cadastro da Empresa"
        label.font = UIFont.preferredFont(forTextStyle: .title1)
        label.textColor = UIColor.brandPrimary
        return label
    }()
    
    lazy var registerImage: UIImageView = {
        let image = UIImageView()
        image.translatesAutoresizingMaskIntoConstraints = false
        image.image = UIImage(named: "Register")
        image.contentMode = .scaleAspectFill
        image.layer.cornerRadius = 20
        return image
    }()
    
    lazy var registerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.backgrondView
        return view
    }()
    
    lazy var titleDataLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Dados da Empresa:"
        label.font = UIFont.systemFont(ofSize: 20)
        label.tintColor = .surface
        return label
    }()
    
    lazy var nameClinicTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .white
        textField.attributedPlaceholder = NSAttributedString(string: "Nome da Clica", attributes: [
            .foregroundColor: UIColor.systemGray
        ])
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.autocorrectionType = .no
        textField.textColor = .black
        return textField
    }()
    
    lazy var cnpjTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .white
        textField.attributedPlaceholder = NSAttributedString(string: "CNPJ",
                                                             attributes: [.foregroundColor: UIColor.systemGray])
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.autocorrectionType = .no
        textField.textColor = .black
        return textField
    }()
    
    lazy var emailTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .white
        textField.attributedPlaceholder = NSAttributedString(string: "e-mail",
                                                             attributes: [.foregroundColor: UIColor.systemGray])
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.autocorrectionType = .no
        textField.textColor = .darkGray
        return textField
    }()
    
    lazy var passwordTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .white
        textField.attributedPlaceholder = NSAttributedString(string: "Digite a senha",
                                                             attributes: [.foregroundColor: UIColor.systemGray])
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.autocorrectionType = .no
        textField.textColor = .darkGray
        textField.isSecureTextEntry = true
        return textField
    }()
    
    lazy var repeatPasswordTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .white
        textField.attributedPlaceholder = NSAttributedString(string: "Repita a senha",
                                                             attributes: [.foregroundColor: UIColor.systemGray])
        textField.borderStyle = .roundedRect
        textField.keyboardType = .emailAddress
        textField.autocorrectionType = .no
        textField.textColor = .darkGray
        textField.isSecureTextEntry = true
        return textField
    }()
    
    lazy var registerButton: UIButton = {
        let button =  UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Finalizar Cadastro", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20)
        button.backgroundColor = UIColor.buttonPrimary
        button.clipsToBounds = true
        button.layer.cornerRadius = 8
        button.addTarget(self, action: #selector(tappedRegisterButtonn), for: .touchUpInside)
        return button
    }()
    
    @objc func tappedBackButton(){
        delegate?.tappedBackButton()
    }
    
    @objc func tappedRegisterButtonn(){
        delegate?.tappedRegisterButton()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addElements()
        addConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func addElements(){
        addSubview(backgroundImageView)
        addSubview(backButton)
        addSubview(titleRegisterLabel)
        addSubview(registerImage)
        addSubview(registerView)
        registerView.addSubview(titleDataLabel)
        registerView.addSubview(nameClinicTextField)
        registerView.addSubview(cnpjTextField)
        registerView.addSubview(emailTextField)
        registerView.addSubview(passwordTextField)
        registerView.addSubview(repeatPasswordTextField)
        addSubview(registerButton)
    }
    
    func addConstraints(){
        NSLayoutConstraint.activate([
            
            backgroundImageView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: safeAreaLayoutGuide.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: safeAreaLayoutGuide.trailingAnchor),
            backgroundImageView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
            
            backButton.centerYAnchor.constraint(equalTo: titleRegisterLabel.centerYAnchor),
            backButton.leadingAnchor.constraint(equalTo: safeAreaLayoutGuide.leadingAnchor, constant: 20),
            
            titleRegisterLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor , constant: 20),
            titleRegisterLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            registerImage.topAnchor.constraint(equalTo: titleRegisterLabel.bottomAnchor, constant: 10),
            registerImage.widthAnchor.constraint(equalTo: safeAreaLayoutGuide.widthAnchor, multiplier: 0.6),
            registerImage.heightAnchor.constraint(equalTo: registerImage.widthAnchor),
            registerImage.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            registerView.topAnchor.constraint(equalTo: registerImage.bottomAnchor, constant: 20),
            registerView.leadingAnchor.constraint(equalTo: safeAreaLayoutGuide.leadingAnchor, constant: 20),
            registerView.trailingAnchor.constraint(equalTo: safeAreaLayoutGuide.trailingAnchor, constant: -20),
            
            titleDataLabel.topAnchor.constraint(equalTo: registerView.topAnchor, constant: 5),
            titleDataLabel.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            nameClinicTextField.topAnchor.constraint(equalTo: titleDataLabel.bottomAnchor, constant: 5),
            nameClinicTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            nameClinicTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            cnpjTextField.topAnchor.constraint(equalTo: nameClinicTextField.bottomAnchor, constant: 5),
            cnpjTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            cnpjTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            emailTextField.topAnchor.constraint(equalTo: cnpjTextField.bottomAnchor, constant: 5),
            emailTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            emailTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 5),
            passwordTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            passwordTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            repeatPasswordTextField.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 5),
            repeatPasswordTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            repeatPasswordTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            repeatPasswordTextField.bottomAnchor.constraint(equalTo: registerView.bottomAnchor, constant: -5),
            
            registerButton.heightAnchor.constraint(equalToConstant: 40),
            registerButton.leadingAnchor.constraint(equalTo: safeAreaLayoutGuide.leadingAnchor, constant: 20),
            registerButton.trailingAnchor.constraint(equalTo: safeAreaLayoutGuide.trailingAnchor, constant: -20),
            registerButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -20)
            
        ])
    }
}

extension UIColor {
    
    static let primary = UIColor.systemBlue
    static let background = UIColor.systemBackground
    static let surface = UIColor.secondarySystemBackground
    
    static let textPrimary = UIColor.label
    static let textSecondary = UIColor.secondaryLabel
    
    static let buttonPrimary = UIColor.systemOrange
    
    static let backgrondView = UIColor(red: 174/255, green: 211/255, blue: 255/255, alpha: 0.3)
    static let brandPrimary = UIColor(red: 47/255, green: 79/255, blue: 163/255, alpha: 1)
}
