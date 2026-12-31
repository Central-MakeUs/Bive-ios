//
//  SocialButtonView.swift
//  Bive
//
//  Created by mac on 12/31/26.
//

import UIKit
import SnapKit

final class SocialButtonView: BaseView {
    
    // 그냥 임시입니다
    private let titleText = UILabel()
    
    override func setHierachy() {
        addSubview(titleText)
    }
    
    override func setLayout() {
        titleText.snp.makeConstraints {
            $0.horizontalEdges.equalToSuperview().inset(16)
            $0.verticalEdges.greaterThanOrEqualToSuperview().inset(12)
        }
    }
    
    override func setUI() {
        self.layer.cornerRadius = 16
        titleText.text = "ASD"
        titleText.textColor = .red
        self.backgroundColor = .green
        self.layer.masksToBounds = true
    }
}
