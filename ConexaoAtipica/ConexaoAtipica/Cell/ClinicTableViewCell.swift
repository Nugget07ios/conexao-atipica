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
                imageView.layer.cornerRadius = 8
                imageView.clipsToBounds = true
                imageView.contentMode = .scaleAspectFill
        return imageView
    }()
    
    lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Clinca Acolher"
        label.font = UIFont.systemFont(ofSize: 16)
        label.textColor = .systemBlue
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var specialtyLabel: UILabel = {
        let label = UILabel()
        label.text = "Terapia ABA, Fonoaudiologia"
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = .systemBlue
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var distanceLabel: UILabel = {
        let label = UILabel()
        label.text = "A 3 Km da sua familia"
        label.font = UIFont.systemFont(ofSize: 12)
        label.textColor = .systemBlue
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var detailsButton: UIButton = {
            let bt = UIButton(type: .system)
            bt.translatesAutoresizingMaskIntoConstraints = false
            bt.setTitle("Saiba Mais ›", for: .normal)
            bt.setTitleColor(.white, for: .normal)
            bt.backgroundColor = .systemBlue
            bt.layer.cornerRadius = 12
            bt.titleLabel?.font = UIFont.boldSystemFont(ofSize: 12)
            return bt
        }()
    
    private lazy var separator: UIView = {
            let view = UIView()
            view.translatesAutoresizingMaskIntoConstraints = false
            view.backgroundColor = UIColor.lightGray.withAlphaComponent(0.4)
            return view
        }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        addElements()
               setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupCell(clinic: Clinic) {
        clinicImageView.image = UIImage(named: clinic.imageName)
        nameLabel.text = clinic.name
        specialtyLabel.text = clinic.specialty
        distanceLabel.text = clinic.distance
    }
    
    
    private func addElements(){
        contentView.addSubview(clinicImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(specialtyLabel)
        contentView.addSubview(distanceLabel)
        contentView.addSubview(detailsButton)
        contentView.addSubview(separator)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            clinicImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            clinicImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            clinicImageView.heightAnchor.constraint(equalToConstant: 80),
            clinicImageView.widthAnchor.constraint(equalToConstant: 80),
            
            nameLabel.topAnchor.constraint(equalTo: clinicImageView.topAnchor, constant: 4),
            nameLabel.leadingAnchor.constraint(equalTo: clinicImageView.trailingAnchor, constant: 10),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            
            specialtyLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            specialtyLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            specialtyLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),
            
            
            distanceLabel.topAnchor.constraint(equalTo: clinicImageView.bottomAnchor, constant: 4),
            distanceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
           
            
            
            detailsButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -4),
            detailsButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            detailsButton.heightAnchor.constraint(equalToConstant: 30),
            detailsButton.widthAnchor.constraint(equalToConstant: 90),
            
            separator.topAnchor.constraint(equalTo: distanceLabel.bottomAnchor, constant: 8),
                        separator.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
                        separator.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
                        separator.heightAnchor.constraint(equalToConstant: 1),
                        separator.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            
            
            
            
            
        ])
    }
}
