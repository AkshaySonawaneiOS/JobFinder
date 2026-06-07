//
//  Extensions.swift
//  JobFinder
//
//  Created by Akshay Sonawane on 07/06/26.
//

import UIKit

extension UIImageView {
    
    func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else { return }
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                guard let image = UIImage(data: data) else { return }
                await MainActor.run {
                    self.image = image
                }
            } catch {
                print(error.localizedDescription)
            }
        }
    }
}



