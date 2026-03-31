//
//  HomeViewController.swift
//  ConexaoAtipica
//
//  Created by Eduardo on 30/03/26.
//

import UIKit

class HomeViewController: UIViewController {
    
    var screen: HomeScreen = HomeScreen()
    
    var ListClinics: [Clinic] = [
            Clinic(name: "Clínica Acolher",
                   specialty: "Terapia ABA, Fonoaudiologia",
                   distance: "A 3 Km da sua familia",
                   imageName: "Clinica1"),
            
            Clinic(name: "Centro Vida & Desenvolvimento",
                   specialty: "Psicologia, Terapia Ocupacional",
                   distance: "A 12 Km da sua familia",
                   imageName: "Clinica2"),
            
            Clinic(name: "Espaço Crescer",
                   specialty: "Fonoaudiologia, Psicomotricidade",
                   distance: "A 1 Km da sua familia", imageName: "Clinica3"),
            
            Clinic(name: "Centro Vida & Desenvolvimento",
                   specialty: "Psicologia, Terapia Ocupacional",
                   distance: "A 6 Km da sua familia",
                   imageName: "Clinica2"),
                   ]
                   
    override func loadView() {
        view = screen
    }
    
    override func viewDidLoad() {
        screen.clinicsTableView.delegate = self
        screen.clinicsTableView.dataSource = self
    }
}


extension HomeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let clinic = ListClinics[indexPath.row]
        print(clinic.distance)
    }
}

extension HomeViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return ListClinics.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ClinicTableViewCell.identifier, for: indexPath) as? ClinicTableViewCell
        cell?.setupCell(clinic: ListClinics[indexPath.row])
        
        return  cell ?? UITableViewCell()
    }
    
    
}
