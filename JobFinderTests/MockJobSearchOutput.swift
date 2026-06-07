//
//  MockJobSearchOutput.swift
//  JobFinder
//
//  Created by Akshay Sonawane on 07/06/26.
//

final class MockJobSearchOutput: JobSearchOutput {

    var didFetchJobsCalled = false

    var didFailCalled = false

    func showLoading() {}

    func hideLoading() {}

    func didFetchJobs() {

        didFetchJobsCalled = true
    }

    func didFailToFetchJobs(with error: String) {

        didFailCalled = true
    }
}
