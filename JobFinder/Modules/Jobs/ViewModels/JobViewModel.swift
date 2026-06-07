//
//  JobsSearchViewModel.swift
//  JobFinder
//
//  Created by Akshay Sonawane on 06/06/26.
//

import Foundation

// MARK: - Protocols
protocol JobSearchOutput: AnyObject {
    func didFetchJobs()
    func didFailToFetchJobs(with error: String)
}

class JobViewModel {
    
    // MARK: - Variables
    weak var output: JobSearchOutput?
    private let service : JobServiceProtocol
    private(set) var jobs: [Job] = []
    private(set) var filteredJobs: [Job] = []
    
    // MARK: - LifeCycle Methods
    init(service: JobServiceProtocol) {
        self.service = service
    }
    
    // MARK: - User Defined Methods
    func fetchJobs() {
        Task {
            do {
                let jobs = try await self.service.fetchJobs()
                self.jobs = jobs
                self.filteredJobs = self.jobs
                await MainActor.run {
                    self.output?.didFetchJobs()
                }
            }
            catch {
                await MainActor.run {
                    self.output?.didFailToFetchJobs(with: error.localizedDescription)
                }
            }
        }
    }
    
    
    func searchJobs(with searchText: String) {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            filteredJobs = jobs
            output?.didFetchJobs()
            return
        }
        
        filteredJobs = jobs.filter { job in
            job.title.localizedCaseInsensitiveContains(searchText) ||
            job.companyName.localizedCaseInsensitiveContains(searchText)
        }
        output?.didFetchJobs()
    }
    
    func setJobs(_ jobs: [Job]) {
        self.jobs = jobs
        self.filteredJobs = jobs
    }
    
    
}
