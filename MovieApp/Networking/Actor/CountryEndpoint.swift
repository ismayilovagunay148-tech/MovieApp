//
//  CountryEndpoint.swift
//  MovieApp
//
//  Created by Gunay Ismayilova on 26.12.25.
//


import Foundation

enum CountryEndpoint {
    case allCountries
    case countryDetail(name: String)
    
    var path: String {
        switch self {
        case .allCountries:
            return "http://localhost:3000/countries"
        case .countryDetail(let name):
            return "http://localhost:3000/country/\(name.lowercased())"
        }
    }
}