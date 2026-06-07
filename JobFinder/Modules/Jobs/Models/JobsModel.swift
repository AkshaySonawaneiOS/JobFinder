//
//  JobsModel.swift
//  JobFinder
//
//  Created by Akshay Sonawane on 06/06/26.
//

import Foundation

struct Job: Codable, Sendable {
    let id: String
    let title: String
    let companyName: String
    let location: String
    let salaryRange: String
    let description: String
    let companyInfo: String
    let companyLogo: String
}
