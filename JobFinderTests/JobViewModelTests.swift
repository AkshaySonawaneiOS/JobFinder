//
//  JobViewModelTests.swift
//  JobFinder
//
//  Created by Akshay Sonawane on 07/06/26.
//

import XCTest
@testable import JobFinder

final class JobViewModelTests: XCTestCase {
    
    
    // MARK: - Job Fetch Success Test
    func testJobFetchSuccess() async {
       let mockService = MockJobService()
        mockService.mockJobs =
        [Job(id: "1", title: "iOS Engineer", companyName: "Apple", location: "Remote", salaryRange: "10-15 LPA", description: "Test", companyInfo: "Test", companyLogo: "apple")]
        
        let output = MockJobSearchOutput()
        let viewmodel = JobViewModel(service: mockService)
        viewmodel.output = output
        viewmodel.fetchJobs()
        
        try? await Task.sleep(for: .seconds(1.2))
        
        XCTAssertEqual(viewmodel.jobs.count, 1)
        XCTAssertTrue(output.didFetchJobsCalled)
    }
    
    // MARK: - Job Fetch Failure Test
    func testFetchJobsFailure() async {
        let mockService = MockJobService()
        mockService.shouldThrowError = true
        
        let output = MockJobSearchOutput()
        let viewModel = JobViewModel(service: mockService)

        viewModel.output = output
        viewModel.fetchJobs()

        try? await Task.sleep(for: .seconds(1.2))

        XCTAssertTrue(output.didFailCalled)
    }
    
    
    // MARK: - Job Search by Company Name Test
    func testSearchByCompanyName() {

        let mockService = MockJobService()

        let viewModel = JobViewModel(service: mockService)
        
        viewModel.setJobs([Job(id: "1", title: "iOS Engineer", companyName: "Apple", location: "Remote", salaryRange: "10-15 LPA", description: "", companyInfo: "", companyLogo: "")])

        viewModel.searchJobs(with: "Apple")

        XCTAssertEqual(viewModel.filteredJobs.count, 1)
    }
    
    
    // MARK: - Job Search by Job Title Test
    func testSearchByJobTitle() {

        let mockService = MockJobService()

        let viewModel = JobViewModel(service: mockService)
        
        viewModel.setJobs([Job(id: "1", title: "iOS Engineer", companyName: "Apple", location: "Remote", salaryRange: "10-15 LPA", description: "", companyInfo: "", companyLogo: "")])

        viewModel.searchJobs(with: "iOS")
        XCTAssertEqual(viewModel.filteredJobs.count, 1)
    }
    
    
    // MARK: - Job Search by Empty String Test
    func testSearchByEmptyString() {

        let mockService = MockJobService()

        let viewModel = JobViewModel(service: mockService)
        
        viewModel.setJobs([Job(id: "1", title: "iOS Engineer", companyName: "Apple", location: "Remote", salaryRange: "10-15 LPA", description: "", companyInfo: "", companyLogo: "")])
        
        viewModel.searchJobs(with: "")
        XCTAssertEqual(viewModel.filteredJobs.count, viewModel.jobs.count)
    }
    
    
    // MARK: - Job Search by No Data Matching Test
    func testSearchByNoData() {

        let mockService = MockJobService()

        let viewModel = JobViewModel(service: mockService)
        
        viewModel.setJobs([Job(id: "1", title: "iOS Engineer", companyName: "Apple", location: "Remote", salaryRange: "10-15 LPA", description: "", companyInfo: "", companyLogo: "")])
        
        viewModel.searchJobs(with: "XYZ")
        XCTAssertTrue(viewModel.filteredJobs.isEmpty)
    }
}
