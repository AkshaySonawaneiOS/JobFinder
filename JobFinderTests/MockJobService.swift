//
//  MockJobService.swift
//  JobFinderTests
//
//  Created by Akshay Sonawane on 07/06/26.
//

import Foundation

final class MockJobService: JobServiceProtocol {

    var mockJobs: [Job] = []

    var shouldThrowError = false

    func fetchJobs() async throws -> [Job] {

        if shouldThrowError {

            throw NSError(
                domain: "Test",
                code: -1
            )
        }

        return mockJobs
    }
}
