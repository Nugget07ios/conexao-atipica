//
//  ClinicTableViewCell.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 31/03/26.
//

import UIKit



class ClinicTableViewCell: UITableViewCell {

    static var identifier: String = String(describing: ClinicTableViewCell.self)
    
 
    lazy var clinicImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Clinca Acolher"
        label.font = UIFont.systemFont(ofSize: 10)
        label.tintColor = .red
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var specialtyLabel: UILabel = {
        let label = UILabel()
        label.text = "Terapia ABA, Fonoaudiologia"
        label.font = UIFont.systemFont(ofSize: 10)
        label.tintColor = .red
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var distanceLabel: UILabel = {
        let label = UILabel()
        label.text = "3 Km"
        label.font = UIFont.systemFont(ofSize: 10)
        label.tintColor = .red
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var detailsButton: UIButton = {
        let bt =  UIButton()
        bt.translatesAutoresizingMaskIntoConstraints = false
        bt.setTitle("Saiba Mais", for: .normal)
        bt.titleLabel?.font = UIFont.systemFont(ofSize: 14)
        bt.backgroundColor = UIColor.blue
        bt.clipsToBounds = true
        bt.layer.cornerRadius = 8
        return bt
    }()

    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        addElements()
               setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func addElements(){
        contentView.addSubview(clinicImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(specialtyLabel)
        contentView.addSubview(distanceLabel)
        contentView.addSubview(detailsButton)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            clinicImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            clinicImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            clinicImageView.heightAnchor.constraint(equalToConstant: 80),
            clinicImageView.widthAnchor.constraint(equalToConstant: 80),
            
            nameLabel.topAnchor.constraint(equalTo: clinicImageView.topAnchor, constant: 5),
            nameLabel.leadingAnchor.constraint(equalTo: clinicImageView.trailingAnchor, constant: 20),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            specialtyLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 5),
            specialtyLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            specialtyLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),
            
            
            distanceLabel.topAnchor.constraint(equalTo: specialtyLabel.bottomAnchor, constant: 30),
            distanceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            
            detailsButton.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 40),
            detailsButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            detailsButton.heightAnchor.constraint(equalToConstant: 28),
            detailsButton.widthAnchor.constraint(equalToConstant: 90),
            
            
            
            
            
            
        ])
    }
}
