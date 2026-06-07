//
//  JobResultTableViewCell.swift
//  JobFinder
//
//  Created by Akshay Sonawane on 06/06/26.
//

import UIKit

class JobResultTableViewCell: UITableViewCell {
    
    // MARK: - IBOutlates
    @IBOutlet weak var viwCellCard: UIView!
    @IBOutlet weak var lblSalaryRange: UILabel!
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblCompanyName: UILabel!
    @IBOutlet weak var lblJobTitle: UILabel!
    @IBOutlet weak var imgCompanyLogo: UIImageView!
    
    
    // MARK: - Lifecycle Methods
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setupCardView()
    }
    
    // MARK: - User Defined Methods
    func setupCell (job: Job) {
        lblLocation.text = job.location
        lblCompanyName.text = job.companyName
        lblJobTitle.text = job.title
        lblSalaryRange.text = job.salaryRange
        imgCompanyLogo.loadImage(from: job.companyLogo)
    }
    
    // MARK: - UI Setup Methods
    private func setupCardView() {
        viwCellCard.layer.cornerRadius = 16
        viwCellCard.layer.masksToBounds = false
        viwCellCard.layer.shadowColor = UIColor.black.cgColor
        viwCellCard.layer.shadowOpacity = 0.08
        viwCellCard.layer.shadowOffset = CGSize(width: 0, height: 2)
        viwCellCard.layer.shadowRadius = 8
        imgCompanyLogo.layer.cornerRadius = 4
    }
}
