//
//  ForgotPassowrdScreenViewController.swift
//  login
//
//  Created by Felipe Barreto on 23/03/26.
//

import UIKit

class ForgotPassowrdScreenViewController: UIViewController {
    
    var screen:ForgotPassowrdScreen = ForgotPassowrdScreen()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "Recuperar senha"
        view = screen

        // Do any additional setup after loading the view.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
