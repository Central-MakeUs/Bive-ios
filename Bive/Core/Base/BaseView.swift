//
//  BaseView.swift
//  Bive
//
//  Created by mac on 12/29/26.
//

import UIKit

protocol BaseViewProtocol: UIView {
    func setHierachy()
    func setLayout()
    func setUI()
}

class BaseView: UIView, BaseViewProtocol {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setHierachy()
        setLayout()
        setUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setHierachy() {}
    
    func setLayout() {}
    
    func setUI() {}
}

