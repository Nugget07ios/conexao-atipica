//
//  HomeScreen.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 30/03/26.
//

import UIKit

class HomeScreen: UIView {
    
    lazy var backgroundImage: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: "backgroundApp")
        imageView.contentMode = .scaleToFill
        return imageView
    }()
    
    lazy var headerContainerView: UIView = {
        let containerView = UIView()
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.backgroundColor = .clear
        return containerView
    }()
    
    lazy var homeImage: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: "homeImage")
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    lazy var welcomeTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Seja bem Vindo!"
        label.font = UIFont.systemFont(ofSize: 28)
        label.textColor = UIColor.systemBlue
        return label
    }()
    
    lazy var welcomeSubtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Encontro a clinica ideal para sua familia!"
        label.numberOfLines = 2
        label.font = UIFont.systemFont(ofSize: 16)
        label.textColor = UIColor.systemBlue
        return label
    }()
    
    lazy var searchTextField: UITextField = {
        let tf = UITextField()
        tf.translatesAutoresizingMaskIntoConstraints = false
        tf.placeholder = "Buscar clinica..."
        tf.borderStyle = .none
        tf.backgroundColor = .white
        tf.layer.cornerRadius = 8
        tf.clipsToBounds = true
        tf.keyboardType = .default
        tf.autocapitalizationType = .none
        return tf
    }()
    
    lazy var planFilterButton: UIButton = {
        let bt =  UIButton()
        bt.translatesAutoresizingMaskIntoConstraints = false
        bt.setTitle("Plano", for: .normal)
        bt.setTitleColor(.white, for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 12)
        bt.backgroundColor = UIColor.systemOrange
        bt.layer.cornerRadius = 6
        bt.clipsToBounds = true
        return bt
    }()
    
    lazy var specialtyFilterButton: UIButton = {
        let bt = UIButton(type: .system)
        bt.translatesAutoresizingMaskIntoConstraints = false
        bt.setTitle("Especialidade ▾", for: .normal)
        bt.setTitleColor(.white, for: .normal)
        bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 12)
        bt.backgroundColor = UIColor.systemGreen
        bt.layer.cornerRadius = 6
        bt.clipsToBounds = true
        return bt
    }()
    lazy var filterStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [planFilterButton, specialtyFilterButton])
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .horizontal
        stack.spacing = 8
        stack.distribution = .fillEqually
        return stack
    }()
    
    lazy var    clinicsSectionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Clinica Disponiveis"
        label.font = UIFont.systemFont(ofSize: 20)
        label.tintColor = .red
        
        let bottomBorder = CALayer()
        bottomBorder.backgroundColor = UIColor.gray.cgColor
        bottomBorder.frame = CGRect(x: 0, y: 39, width: 1000, height: 1)
        
        label.layer.addSublayer(bottomBorder)
        
        return label
    }()
    
    lazy var clinicsTableView: UITableView = {
        let tv = UITableView()
        tv.translatesAutoresizingMaskIntoConstraints = false
        tv.separatorStyle = .singleLine
        tv.register(ClinicTableViewCell.self, forCellReuseIdentifier: ClinicTableViewCell.identifier)
        return tv
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addElements()
        addConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("Init(coder:) has not been implemented")
    }
    
    func addElements() {
        addSubview(backgroundImage)
        addSubview(headerContainerView)
        headerContainerView.addSubview(homeImage)
        headerContainerView.addSubview(welcomeTitleLabel)
        headerContainerView.addSubview(welcomeSubtitleLabel)
        addSubview(searchTextField)
        addSubview(filterStackView)
        filterStackView.addArrangedSubview(planFilterButton)
        filterStackView.addArrangedSubview(specialtyFilterButton)
        addSubview(clinicsSectionLabel)
        addSubview(clinicsTableView)
    }
    
    
    func addConstraints() {
        NSLayoutConstraint.activate([
            
            backgroundImage.topAnchor.constraint(equalTo: topAnchor),
            backgroundImage.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundImage.trailingAnchor.constraint(equalTo: trailingAnchor),
            backgroundImage.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            headerContainerView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 16),
            headerContainerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            headerContainerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            homeImage.topAnchor.constraint(equalTo: headerContainerView.topAnchor),
            homeImage.leadingAnchor.constraint(equalTo: headerContainerView.leadingAnchor),
            homeImage.widthAnchor.constraint(equalToConstant: 90),
            homeImage.heightAnchor.constraint(equalToConstant: 90),
            homeImage.bottomAnchor.constraint(equalTo: headerContainerView.bottomAnchor),
            
            welcomeTitleLabel.topAnchor.constraint(equalTo: headerContainerView.topAnchor, constant: 8),
            welcomeTitleLabel.leadingAnchor.constraint(equalTo: homeImage.trailingAnchor, constant: 12),
            welcomeTitleLabel.trailingAnchor.constraint(equalTo: headerContainerView.trailingAnchor),
            
            welcomeSubtitleLabel.topAnchor.constraint(equalTo: welcomeTitleLabel.bottomAnchor, constant: 6),
            welcomeSubtitleLabel.leadingAnchor.constraint(equalTo: welcomeTitleLabel.leadingAnchor),
            welcomeSubtitleLabel.trailingAnchor.constraint(equalTo: headerContainerView.trailingAnchor),
            
            searchTextField.topAnchor.constraint(equalTo: headerContainerView.bottomAnchor, constant: 20),
            searchTextField.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            searchTextField.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            searchTextField.heightAnchor.constraint(equalToConstant: 44),
            
            filterStackView.topAnchor.constraint(equalTo: searchTextField.bottomAnchor, constant: 10),
            filterStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            filterStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            filterStackView.heightAnchor.constraint(equalToConstant: 34),
            
            clinicsSectionLabel.topAnchor.constraint(equalTo: filterStackView.bottomAnchor, constant: 20),
            clinicsSectionLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            clinicsSectionLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            clinicsTableView.topAnchor.constraint(equalTo: clinicsSectionLabel.bottomAnchor, constant: 12),
            clinicsTableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            clinicsTableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            clinicsTableView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}
