//
//  JobSearchScreen.swift
//  JobFinder
//
//  Created by Akshay Sonawane on 06/06/26.
//

import UIKit

class JobSearchScreen: UIViewController {
    
    // MARK: - IBOutlates
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var loader: UIActivityIndicatorView!
    @IBOutlet weak var searchFieldJobs: UISearchBar!
    @IBOutlet weak var tblViwJobResult: UITableView!
    @IBOutlet weak var lblJobCount: UILabel!
    
    // MARK: - Variables
    private let viewModel: JobViewModel
    
    // MARK: - LifeCycle Methods
    required init?(coder: NSCoder) {
        self.viewModel = JobViewModel(service: JobService())
        super.init(coder: coder)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupNavigationBar()
        self.tblViwJobResult.delegate = self
        self.tblViwJobResult.dataSource = self
        self.tblViwJobResult.register(UINib(nibName: "JobResultTableViewCell", bundle: nil), forCellReuseIdentifier: "JobResultTableViewCell")
        self.viewModel.output = self
        self.showLoader()
        self.viewModel.fetchJobs()
    }
    
    // MARK: - User Defined Methods
    private func updateUI() {
        self.lblJobCount.text = "\(viewModel.filteredJobs.count)"
        self.tblViwJobResult.reloadData()
        self.hideLoader()
        if viewModel.filteredJobs.count == 0 {
            viewNoData.isHidden = false
        } else {
            viewNoData.isHidden = true
        }
    }
    
    private func showLoader() {
        loader.isHidden = false
        loader.startAnimating()
    }
    
    private func hideLoader() {
        loader.isHidden = true
        loader.stopAnimating()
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
            image: UIImage(systemName: "bell"),
            style: .plain,
            target: self,
            action: #selector(notificationClicked)
        )
        navigationItem.rightBarButtonItem = bellButton
    }
    
    
    @objc private func notificationClicked() {
        print("Notification Clicked")
    }
    
    private func navigateToJobDetailScreen(with job: Job) {
        guard let vc = storyboard?.instantiateViewController(identifier: "JobDetailsScreen") as? JobDetailsScreen else {
            return
        }
        vc.job = job
        navigationController?.pushViewController(vc, animated: true)
    }
}


// MARK: - Extentions
// MARK: - TableView Delegate and Datasouce Methods
extension JobSearchScreen: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.filteredJobs.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "JobResultTableViewCell", for: indexPath) as? JobResultTableViewCell {
            let job = viewModel.filteredJobs[indexPath.row]
            cell.setupCell(job: job)
            return cell
        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let seletedJob = viewModel.filteredJobs[indexPath.row]
        
        self.navigateToJobDetailScreen(with: seletedJob)
    }
}

// MARK: - Search Bar Delegate Methods
extension JobSearchScreen: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        self.viewModel.searchJobs(with: searchText)
    }
}

// MARK: - Job Search Output Methods
extension JobSearchScreen: JobSearchOutput {
    func didFetchJobs() {
        self.updateUI()
    }
    
    func didFailToFetchJobs(with error: String) {
        //fail code
        self.updateUI()
        print("Failed to Load Jobs")
    }
}
