//
//  LoginScreen.swift
//  login
//
//  Created by Felipe iOS on 13/03/26.
//
import UIKit

class LoginScreen: UIView {
    
    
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
        return bt
    }()
    lazy var tabEnterprisetButton:UIButton = {
        let bt = UIButton()
        bt.translatesAutoresizingMaskIntoConstraints = false
        bt.setTitle("Empresa", for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 24)
        bt.setTitleColor(UIColor(red: 111/255.0, green: 143/255.0, blue: 226/255.0, alpha: 1), for: .normal)
        bt.tintColor = UIColor.white
        bt.layer.cornerRadius = 16
        bt.layer.maskedCorners = [
            .layerMaxXMinYCorner,
            .layerMaxXMaxYCorner
        ]
        bt.layer.masksToBounds = true
        bt.layer.borderColor = CGColor(red: 218/255.0, green: 219/255.0, blue: 235/255.0, alpha: 1)
        bt.layer.borderWidth = 1
        return bt
    }()
    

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
    }
    
    func configConstrants(){
        NSLayoutConstraint.activate([
            loginTitleLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 40),
            loginTitleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            tabClientButton.topAnchor.constraint(equalTo: loginTitleLabel.bottomAnchor, constant: 50),
            tabClientButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 24),
               
            tabEnterprisetButton.topAnchor.constraint(equalTo: tabClientButton.topAnchor),
            tabEnterprisetButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            
            tabEnterprisetButton.leadingAnchor.constraint(equalTo: tabClientButton.trailingAnchor),
            
            tabEnterprisetButton.widthAnchor.constraint(equalTo: tabClientButton.widthAnchor),
            
            tabClientButton.heightAnchor.constraint(equalToConstant: 50),
            tabEnterprisetButton.heightAnchor.constraint(equalTo: tabClientButton.heightAnchor)
               
              
        ])
    }
    
}

