//
//  JobDetailsScreen.swift
//  JobFinder
//
//  Created by Akshay Sonawane on 07/06/26.
//

import UIKit

class JobDetailsScreen: UIViewController {
    
    // MARK: - IBOutlates
    @IBOutlet weak var lblCompanyHeaderName: UILabel!
    @IBOutlet weak var imgCompanyHeaderImage: UIImageView!
    @IBOutlet weak var lblCompanyInfo: UILabel!
    @IBOutlet weak var lblJobDescription: UILabel!
    @IBOutlet weak var lblSalaryRange: UILabel!
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblCompanyName: UILabel!
    @IBOutlet weak var lblJobTitle: UILabel!
    @IBOutlet weak var imgCompanyImage: UIImageView!
    @IBOutlet weak var viwCard: UIView!
    @IBOutlet weak var loader: UIActivityIndicatorView!
    
    // MARK: - Variables
    var job: Job?
    
    // MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        self.showLoader()
        self.setUpUI()
    }
    
    // MARK: - IBActions
    @IBAction func btnAppyNowClicked(_ sender: Any) {
        print("Apply Now Clicked")
    }
    
    @objc private func saveTapped() {
        print("Save Clicked")
    }
    
    // MARK: - User Defined Methods
    private func setUpUI () {
        viwCard.layer.cornerRadius = 16
        viwCard.layer.masksToBounds = false
        viwCard.layer.shadowColor = UIColor.black.cgColor
        viwCard.layer.shadowOpacity = 0.08
        viwCard.layer.shadowOffset = CGSize(width: 0, height: 2)
        viwCard.layer.shadowRadius = 8
        self.setupNavigationBar()
        self.bindData()
    }
    
    private func bindData() {
        guard let job = job else { return }
        lblJobTitle.text = job.title
        lblCompanyName.text = job.companyName
        lblCompanyHeaderName.text = job.companyName
        lblLocation.text = job.location
        lblSalaryRange.text = job.salaryRange
        lblJobDescription.text = job.description
        lblCompanyInfo.text = job.companyInfo
        imgCompanyImage.loadImage(from: job.companyLogo)
        imgCompanyHeaderImage.loadImage(from: job.companyLogo)
        self.hideLoader()
    }
    
    private func setupNavigationBar() {
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 110, height: 45))
        let logoImageView = UIImageView(frame: containerView.bounds)
        logoImageView.image = UIImage(named: "Logo")
        logoImageView.contentMode = .scaleAspectFill
        
        containerView.addSubview(logoImageView)
        containerView.clipsToBounds = true
        navigationItem.titleView = containerView
        
        let bellButton = UIBarButtonItem(
            image: UIImage(systemName: "bookmark"),
            style: .plain,
            target: self,
            action: #selector(saveTapped))
        navigationItem.rightBarButtonItem = bellButton
    }
    
    private func showLoader() {
        loader.isHidden = false
        loader.startAnimating()
    }
    
    private func hideLoader() {
        loader.isHidden = true
        loader.stopAnimating()
    }
}
