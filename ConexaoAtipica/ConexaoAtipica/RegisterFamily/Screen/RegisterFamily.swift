//
//  RegisterFamily.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 27/03/26.
//

import UIKit

protocol RegisterFamilyProtocol: AnyObject {
    func tappedBackButton()
    func tappedNivelOfAutism()
    func tappedRegisterButton()
}

class RegisterFamily: UIView {
    
    weak var delegate: RegisterFamilyProtocol?
    
    lazy var scrollView: UIScrollView = {
        let SC = UIScrollView()
        SC.translatesAutoresizingMaskIntoConstraints = false
        SC.backgroundColor = .clear
        SC.contentInsetAdjustmentBehavior = .never
        SC.bounces = false
        return SC
    }()
    
    lazy var contentView: UIView = {
        let CV = UIView()
        CV.translatesAutoresizingMaskIntoConstraints = false
        CV.backgroundColor = .clear
        return CV
    }()
    
    lazy var backgroundImageView: UIImageView = {
        let IV = UIImageView()
        IV.translatesAutoresizingMaskIntoConstraints = false
        IV.image = UIImage(named: "BackgroundApp")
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
        label.text = "Cadastro da Familia"
        label.font = UIFont.preferredFont(forTextStyle: .title1)
        label.textColor = UIColor.brandPrimary
        return label
    }()
    
    lazy var registerImage: UIImageView = {
        let image = UIImageView()
        image.translatesAutoresizingMaskIntoConstraints = false
        image.image = UIImage(named: "Family")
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
        label.text = "Dados da Família:"
        label.font = UIFont.systemFont(ofSize: 20)
        label.tintColor = .surface
        return label
    }()
    
    lazy var nameResponsibleTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .white
        textField.attributedPlaceholder = NSAttributedString(string: "Nome do Responsável", attributes: [
            .foregroundColor: UIColor.systemGray
        ])
        textField.borderStyle = .roundedRect
        textField.keyboardType = .default
        textField.autocorrectionType = .no
        textField.textColor = .black
        return textField
    }()
    
    lazy var nameDependentTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .white
        textField.attributedPlaceholder = NSAttributedString(string: "Nome do Dependente", attributes: [
            .foregroundColor: UIColor.systemGray
        ])
        textField.borderStyle = .roundedRect
        textField.keyboardType = .default
        textField.autocorrectionType = .no
        textField.textColor = .black
        return textField
    }()
    
    lazy var birthDependentTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .white
        textField.attributedPlaceholder = NSAttributedString(string: "Data de Nascimento Dependente",
                                                             attributes: [.foregroundColor: UIColor.systemGray])
        textField.borderStyle = .roundedRect
        textField.keyboardType = .default
        textField.autocorrectionType = .no
        textField.textColor = .black
        return textField
    }()
    
    lazy var nivelOfAutismButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .white
        button.layer.cornerRadius = 5
        button.layer.borderWidth = 0.5
        button.layer.borderColor = UIColor.systemGray4.cgColor
        button.setAttributedTitle(NSAttributedString(string: "  Nível de Autismo",
                                                     attributes: [.foregroundColor: UIColor.systemGray]), for: .normal)
        button.contentHorizontalAlignment = .left
        button.addTarget(self, action: #selector(tappedNivelOfAutism), for: .touchUpInside)
        return button
    }()
    
    lazy var emailTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.backgroundColor = .white
        textField.attributedPlaceholder = NSAttributedString(string: "E-mail da familia",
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
        textField.textContentType = .newPassword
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
        textField.textContentType = .newPassword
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
        button.addTarget(self, action: #selector(tappedRegisterButton), for: .touchUpInside)
        return button
    }()
    
    @objc func tappedBackButton() {
        delegate?.tappedBackButton()
    }
    
    @objc func tappedNivelOfAutism() {
        delegate?.tappedNivelOfAutism()
    }
    
    @objc func tappedRegisterButton() {
        delegate?.tappedRegisterButton()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor.clear
        addElements()
        addConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func addElements(){
        addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(backgroundImageView)
        contentView.addSubview(backButton)
        contentView.addSubview(titleRegisterLabel)
        contentView.addSubview(registerImage)
        contentView.addSubview(registerView)
        registerView.addSubview(titleDataLabel)
        registerView.addSubview(nameResponsibleTextField)
        registerView.addSubview(nameDependentTextField)
        registerView.addSubview(birthDependentTextField)
        registerView.addSubview(nivelOfAutismButton)
        registerView.addSubview(emailTextField)
        registerView.addSubview(passwordTextField)
        registerView.addSubview(repeatPasswordTextField)
        contentView.addSubview(registerButton)
    }
    
    func addConstraints(){
        NSLayoutConstraint.activate([
            
            scrollView.topAnchor.constraint(equalTo: topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
            backgroundImageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            backgroundImageView.widthAnchor.constraint(equalTo: contentView.widthAnchor),
            
            backButton.centerYAnchor.constraint(equalTo: titleRegisterLabel.centerYAnchor),
            backButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            titleRegisterLabel.topAnchor.constraint(equalTo: contentView.topAnchor , constant: 70),
            titleRegisterLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            
            registerImage.topAnchor.constraint(equalTo: titleRegisterLabel.bottomAnchor, constant: 10),
            registerImage.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.6),
            registerImage.heightAnchor.constraint(equalTo: registerImage.widthAnchor),
            registerImage.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            registerView.topAnchor.constraint(equalTo: registerImage.bottomAnchor, constant: 20),
            registerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            registerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            titleDataLabel.topAnchor.constraint(equalTo: registerView.topAnchor, constant: 5),
            titleDataLabel.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            nameResponsibleTextField.topAnchor.constraint(equalTo: titleDataLabel.bottomAnchor, constant: 5),
            nameResponsibleTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            nameResponsibleTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            nameDependentTextField.topAnchor.constraint(equalTo: nameResponsibleTextField.bottomAnchor, constant: 5),
            nameDependentTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            nameDependentTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            birthDependentTextField.topAnchor.constraint(equalTo: nameDependentTextField.bottomAnchor, constant: 5),
            birthDependentTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            birthDependentTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            nivelOfAutismButton.topAnchor.constraint(equalTo: birthDependentTextField.bottomAnchor, constant: 5),
            nivelOfAutismButton.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            nivelOfAutismButton.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            emailTextField.topAnchor.constraint(equalTo: nivelOfAutismButton.bottomAnchor, constant: 5),
            emailTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            emailTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 5),
            passwordTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            passwordTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            
            repeatPasswordTextField.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 5),
            repeatPasswordTextField.trailingAnchor.constraint(equalTo: registerView.trailingAnchor, constant: -5),
            repeatPasswordTextField.leadingAnchor.constraint(equalTo: registerView.leadingAnchor, constant: 5),
            repeatPasswordTextField.bottomAnchor.constraint(equalTo: registerView.bottomAnchor, constant: -5),
            
            registerButton.topAnchor.constraint(equalTo: repeatPasswordTextField.bottomAnchor, constant: 40),
            registerButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            registerButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            registerButton.heightAnchor.constraint(equalToConstant: 40),
            registerButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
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
