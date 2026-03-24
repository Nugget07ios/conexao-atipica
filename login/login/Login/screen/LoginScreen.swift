//
//  LoginScreen.swift
//  login
//
//  Created by Felipe iOS on 13/03/26.
//
import UIKit

protocol LoginScreenProtocol: AnyObject {
    func tappedLoginTabClient()
    func tappedLoginTabEnterprise()
    func tappedLogin()
    func tappedRegister()
    func tappedForgotPassword()
}

class LoginScreen: UIView {
    
    private weak var delegate:LoginScreenProtocol?
    
    func delegate(delegate:LoginScreenProtocol){
        self.delegate = delegate
    }
    
    lazy var loginTitleLabel:UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Entrar ou Cadastrar"
        label.textColor = UIColor(red: 20/255.0, green: 72/255.0, blue: 179/255.0, alpha: 1)
        label.font = UIFont.boldSystemFont(ofSize: 32)
        return label
    }()
    
    lazy var tabClientButton:UIButton = {
        let bt = UIButton()
        bt.translatesAutoresizingMaskIntoConstraints = false
        bt.setTitle("Cliente", for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        bt.tintColor = UIColor.white
        bt.layer.cornerRadius = 16
        bt.layer.maskedCorners = [
            .layerMinXMinYCorner,
            .layerMinXMaxYCorner
        ]
        bt.layer.masksToBounds = true
        bt.backgroundColor = UIColor(red: 111/255.0, green: 143/255.0, blue: 226/255.0, alpha: 1)
        bt.addTarget(self, action: #selector(tappedLoginTabClient) , for: .touchUpInside)
        return bt
    }()
    
  
    lazy var tabEnterprisetButton:UIButton = {
        let bt = UIButton()
        bt.translatesAutoresizingMaskIntoConstraints = false
        bt.setTitle("Empresa", for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        
        bt.tintColor = UIColor.white
        bt.layer.cornerRadius = 16
        bt.layer.maskedCorners = [
            .layerMaxXMinYCorner,
            .layerMaxXMaxYCorner
        ]
        bt.layer.masksToBounds = true
        bt.setTitleColor(UIColor(red: 111/255.0, green: 143/255.0, blue: 226/255.0, alpha: 1), for: .normal)
        bt.layer.borderColor = CGColor(red: 218/255.0, green: 219/255.0, blue: 235/255.0, alpha: 1)
        bt.layer.borderWidth = 1
        bt.addTarget(self, action: #selector(tappedLoginTabEnterpriset), for: .touchUpInside)
        return bt
    }()
    
    lazy var emailTextField:UITextField = {
        let tf = UITextField()
        tf.translatesAutoresizingMaskIntoConstraints = false
        tf.borderStyle = .roundedRect
        tf.placeholder = "E-mail"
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
    
    lazy var passwordTextField:UITextField = {
        let tf = UITextField()
        tf.translatesAutoresizingMaskIntoConstraints = false
        tf.borderStyle = .roundedRect
        tf.placeholder = "Senha"
        tf.isSecureTextEntry = true
        let icon = UIImageView(image:UIImage(systemName: "lock.fill"))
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
        button.setTitle("Entrar", for: .normal)
        button.tintColor = .white
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = UIColor(red: 141/255.0, green: 109/255.0, blue: 233/255.0, alpha: 1)
        button.clipsToBounds = true
        button.layer.cornerRadius = 8
        button.addTarget(self, action: #selector(tappedLoginButton), for: .touchUpInside)
        return button
    }()
    
    lazy var loginImage:UIImageView = {
        let image = UIImageView()
        image.translatesAutoresizingMaskIntoConstraints = false
        image.image = UIImage(named:"loginImg")
        return image
    }()
    
    lazy var registerButton: UIButton = {
        let button = UIButton()
        button.setTitle("Criar conta", for: .normal)
        button.setTitleColor(UIColor(red: 20/255.0, green: 72/255.0, blue: 179/255.0, alpha: 1), for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(tappedRegister), for: .touchUpInside)
        return button
    }()
    
    lazy var dividerView:UIView = {
        let vw = UIView()
        vw.translatesAutoresizingMaskIntoConstraints = false
        vw.backgroundColor = UIColor(red: 20/255.0, green: 72/255.0, blue: 179/255.0, alpha: 1)
        return vw
    }()
    
    lazy var forgotPasswordButton: UIButton = {
        let button = UIButton()
        button.setTitle("Recuperar senha", for: .normal)
        button.setTitleColor(UIColor(red: 20/255.0, green: 72/255.0, blue: 179/255.0, alpha: 1), for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(tappedForgotPassword), for: .touchUpInside)
        return button
    }()
    
    
    @objc func tappedLoginTabClient() {
        delegate?.tappedLoginTabClient()
   }
   
   @objc func tappedLoginTabEnterpriset() {
       delegate?.tappedLoginTabEnterprise()
  }
    
    @objc func tappedLoginButton(){
        delegate?.tappedLogin()
    }
    
    @objc func tappedRegister(){
        delegate?.tappedRegister()
    }
    
    @objc func tappedForgotPassword(){
        delegate?.tappedForgotPassword()
    }
    
    func configTextFieldDelegate(delegate:UITextFieldDelegate){
        emailTextField.delegate = delegate
        passwordTextField.delegate = delegate
    }
 

    init(){
        super.init(frame: .zero)
        backgroundColor = .white
        addElements()
        configConstrants()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func addElements(){
        addSubview(loginTitleLabel)
        addSubview(tabClientButton)
        addSubview(tabEnterprisetButton)
        addSubview(emailTextField)
        addSubview(passwordTextField)
        addSubview(loginButton)
        addSubview(loginImage)
        addSubview(registerButton)
        addSubview(dividerView)
        addSubview(forgotPasswordButton)
    }
    
    func configConstrants(){
        NSLayoutConstraint.activate([
            loginTitleLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 30),
            loginTitleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            tabClientButton.topAnchor.constraint(equalTo: loginTitleLabel.bottomAnchor, constant: 40),
            tabClientButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
               
            tabEnterprisetButton.topAnchor.constraint(equalTo: tabClientButton.topAnchor),
            tabEnterprisetButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            
            tabEnterprisetButton.leadingAnchor.constraint(equalTo: tabClientButton.trailingAnchor),
            
            tabEnterprisetButton.widthAnchor.constraint(equalTo: tabClientButton.widthAnchor),
            
            tabClientButton.heightAnchor.constraint(equalToConstant: 50),
            tabEnterprisetButton.heightAnchor.constraint(equalTo: tabClientButton.heightAnchor),
            
            emailTextField.topAnchor.constraint(equalTo: tabClientButton.bottomAnchor, constant: 50),
            emailTextField.leadingAnchor.constraint(equalTo: tabClientButton.leadingAnchor),
            emailTextField.trailingAnchor.constraint(equalTo: tabEnterprisetButton.trailingAnchor),
            emailTextField.heightAnchor.constraint(equalTo: tabClientButton.heightAnchor),
            
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 15),
            passwordTextField.leadingAnchor.constraint(equalTo: tabClientButton.leadingAnchor),
            passwordTextField.trailingAnchor.constraint(equalTo: tabEnterprisetButton.trailingAnchor),
            passwordTextField.heightAnchor.constraint(equalTo: tabClientButton.heightAnchor),
            loginButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 50),
            loginButton.centerXAnchor.constraint(equalTo: centerXAnchor),
            loginButton.widthAnchor.constraint(equalToConstant: 250),
            loginImage.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 20),
            loginImage.widthAnchor.constraint(equalTo: widthAnchor),
               
            registerButton.topAnchor.constraint(equalTo: loginImage.bottomAnchor, constant: 10),
            registerButton.trailingAnchor.constraint(equalTo: dividerView.trailingAnchor, constant: -25),
            
            dividerView.topAnchor.constraint(equalTo: loginImage.bottomAnchor, constant: 15),
            
            dividerView.centerXAnchor.constraint(equalTo: centerXAnchor),
            dividerView.widthAnchor.constraint(equalToConstant: 2),
            dividerView.heightAnchor.constraint(equalToConstant: 20),
            forgotPasswordButton.topAnchor.constraint(equalTo: loginImage.bottomAnchor, constant: 10),
            forgotPasswordButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -50),
            
            
        ])
    }
    
}

