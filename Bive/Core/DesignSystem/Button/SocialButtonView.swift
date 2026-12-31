//
//  SocialButtonView.swift
//  Bive
//
//  Created by mac on 12/31/26.
//

import UIKit

final class SocialButtonView: UIButton {
    init(title: String) {
        super.init(frame: .zero)
        var configuration = UIButton.Configuration.filled()
        configuration.title = title
        configuration.cornerStyle = .fixed
        configuration.background.cornerRadius = 16
        configuration.contentInsets = .init(top: 14, leading: 16, bottom: 14, trailing: 16)
        self.configuration = configuration
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
