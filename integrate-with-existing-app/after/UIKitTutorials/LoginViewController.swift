//
//  LoginViewController.swift
//  UIKitTutorials
//
//  Created by Jerry Jeon on 2024/04/28.
//

import Foundation
import UIKit
import SendbirdUIKit

class LoginViewController: UIViewController {
    
    lazy private var userIdTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter your user ID"
        textField.borderStyle = .roundedRect
        textField.autocapitalizationType = .none
        textField.autocorrectionType = .no
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    lazy private var accessTokenTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter your access token"
        textField.borderStyle = .roundedRect
        textField.isSecureTextEntry = true
        textField.textContentType = .oneTimeCode // Keeps iOS from offering to save the token as a password.
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    lazy private var loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Login", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupViews()
        
        // On a small screen, the keyboard covers the login button. Return or a tap outside the fields hides it.
        [userIdTextField, accessTokenTextField].forEach { $0.delegate = self }
        view.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard)))
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    private func setupViews() {
        view.addSubview(userIdTextField)
        view.addSubview(accessTokenTextField)
        view.addSubview(loginButton)
        
        NSLayoutConstraint.activate([
            userIdTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            userIdTextField.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            userIdTextField.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8),
            
            accessTokenTextField.topAnchor.constraint(equalTo: userIdTextField.bottomAnchor, constant: 12),
            accessTokenTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            accessTokenTextField.widthAnchor.constraint(equalTo: userIdTextField.widthAnchor),
    
            loginButton.topAnchor.constraint(equalTo: accessTokenTextField.bottomAnchor, constant: 20),
            loginButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    @objc private func loginButtonTapped() {
        if let userId = self.userIdTextField.text {
            SBUGlobals.currentUser = SBUUser(userId: userId)
            // In production, get the access token from your own server, which issues it with the Platform API.
            // Never put a Platform API token in the app.
            let token = (accessTokenTextField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
            SBUGlobals.accessToken = token.isEmpty ? nil : token
            accessTokenTextField.text = nil
            let orderStatusVC = OrderStatusViewController()
            navigationController?.pushViewController(orderStatusVC, animated: true)
        }
    }
}

extension LoginViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
