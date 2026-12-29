//
//  ViewController.swift
//  Bive
//
//  Created by mac on 12/29/26.
//

import UIKit
import SnapKit

final class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            guard let self else { return }
            self.navigationController?.pushViewController(BiveTabBarController(), animated: true)
        }
    }


}

