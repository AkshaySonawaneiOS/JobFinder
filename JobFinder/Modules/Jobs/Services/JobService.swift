//
//  JobSearchService.swift
//  JobFinder
//
//  Created by Akshay Sonawane on 06/06/26.
//

import Foundation

// MARK: - Protocols
protocol JobServiceProtocol {
    func fetchJobs () async throws -> [Job]
}

class JobService: JobServiceProtocol {
    func fetchJobs() async throws -> [Job] {
        guard let url = Bundle.main.url(forResource: "jobsData", withExtension: "json") else {
            print("Faild to Find json file")
            throw NSError()
        }
        
        let data = try Data(contentsOf: url)
        let jobs = try JSONDecoder().decode([Job].self, from: data)
        
        return jobs
    }
}
