//
//  FirebaseConfig.swift
//  MovieApp
//
//  Created by Gunay Ismayilova on 02.11.25.
//

import Foundation
import FirebaseCore

class FirebaseConfigure {
    
    static let shared = FirebaseConfigure()
    
    private init() {}
    
    func configure() {
        FirebaseApp.configure()
    }
}
