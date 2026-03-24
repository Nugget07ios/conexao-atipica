//
//  ForgotPassowrdScreen.swift
//  login
//
//  Created by Felipe Barreto on 23/03/26.
//

import UIKit

class ForgotPassowrdScreen: UIView {
    
    
    lazy var descriptionLabel:UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Informe seu e-mail para receber um link de recuperação!"
        label.textColor = UIColor(red: 20/255.0, green: 72/255.0, blue: 179/255.0, alpha: 1)
        label.font = UIFont.systemFont(ofSize: 18)
        label.numberOfLines = 2
        label.textAlignment = .center
        return label
    }()
    
    lazy var forgotImage:UIImageView = {
        let image = UIImageView()
        image.translatesAutoresizingMaskIntoConstraints = false
        image.image = UIImage(named:"imageForgot")
        return image
    }()

    lazy var emailTextField:UITextField = {
        let tf = UITextField()
        tf.translatesAutoresizingMaskIntoConstraints = false
        tf.borderStyle = .roundedRect
        tf.placeholder = "Digite seu E-mail"
        let icon = UIImageView(image:UIImage(systemName: "envelope.fill"))
        icon.tintColor = UIColor(red: 142/255.0, green: 157/255.0, blue: 249/255.0, alpha: 1)
        icon.contentMode = .scaleAspectFit
        
        let iconContainer = UIView(frame: CGRect(x: 0, y: 0, width: 45, height: 40))
        icon.frame = CGRect(x:5,y:0,width: 40, height: 40)
        iconContainer.addSubview(icon)
        tf.leftView = iconContainer
        tf.leftViewMode = .always
        return tf
    }()
    
    lazy var loginButton: UIButton = {
        let button = UIButton()
        button.setTitle("Enviar", for: .normal)
        button.tintColor = .white
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = UIColor(red: 246/255.0, green: 186/255.0, blue: 77/255.0, alpha: 1)
        button.clipsToBounds = true
        button.layer.cornerRadius = 8
        return button
    }()
    
    
    
    init(){
        super.init(frame: .zero)
        backgroundColor =  UIColor(red: 229/255.0, green: 233/255.0, blue: 253/255.0, alpha: 1)
        addElements()
        configConstrants()
    }
  
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func addElements(){
        addSubview(descriptionLabel)
        addSubview(forgotImage)
        addSubview(emailTextField)
        addSubview(loginButton)
    }
    
    func configConstrants(){
        NSLayoutConstraint.activate([
            descriptionLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 40),
            descriptionLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -50),
            descriptionLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 50),
            
            forgotImage.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 20),
            forgotImage.widthAnchor.constraint(equalTo: widthAnchor),
            
            emailTextField.topAnchor.constraint(equalTo: forgotImage.bottomAnchor, constant: 20),
            emailTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            emailTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            emailTextField.heightAnchor.constraint(equalToConstant: 50),
            
            loginButton.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 20),
            loginButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            loginButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
            loginButton.heightAnchor.constraint(equalTo: emailTextField.heightAnchor)
            
        ])
    }
    
}
