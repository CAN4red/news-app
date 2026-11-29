import UIKit

private struct Constants {
    static let contentPadding: CGFloat = 16
    static let cardSpacing: CGFloat = 16
    static let estimatedRowHeight: CGFloat = 200
}

final class NewsCardViewController: UIViewController {
    private lazy var tableView = UITableView(frame: .zero, style: .plain)
    private let models = [
        NewsCardModel(
            title: "AI Company’s Stock Craters After Admitting Its Bitcoin Is Stuck on an Exchange Nobody’s Heard of",
            imageId: "images/news-image-asset",
            subtitle: "Datavault AI disclosed it has been unable to withdraw roughly $65 million worth of bitcoin from an obscure exchange for four months.",
            caption: "(c) Kyle Torpey",
            style: NewsCardStyle.standard
        ),
        NewsCardModel(
            title: "AI Company’s Stock Craters After Admitting Its Bitcoin Is Stuck on an Exchange Nobody’s Heard of",
            imageId: "images/news-image-asset",
            subtitle: "Datavault AI disclosed it has been unable to withdraw roughly $65 million worth of bitcoin from an obscure exchange for four months.",
            caption: nil,
            style: NewsCardStyle.standard
        ),
        NewsCardModel(
            title: "AI Company’s Stock Craters After Admitting Its Bitcoin Is Stuck on an Exchange Nobody’s Heard of",
            imageId: "images/news-image-asset",
            subtitle: "Datavault AI disclosed it has been unable to withdraw roughly $65 million worth of bitcoin from an obscure exchange for four months.",
            caption: "(c) Kyle Torpey",
            style: NewsCardStyle.highlighted
        ),
        NewsCardModel(
            title: "AI Company’s Stock Craters After Admitting Its Bitcoin Is Stuck on an Exchange Nobody’s Heard of",
            imageId: "images/news-image-asset",
            subtitle: "Datavault AI disclosed it has been unable to withdraw roughly $65 million worth of bitcoin from an obscure exchange for four months.",
            caption: nil,
            style: NewsCardStyle.standard
        ),
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        setupTableView()
    }
    
    private func setupTableView() {
        tableView.dataSource = self
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = Constants.estimatedRowHeight
        
        tableView.register(
            NewsCardViewCell.self,
            forCellReuseIdentifier: NewsCardViewCell.reuseIdentifier
        )
        
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}

extension NewsCardViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        models.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: NewsCardViewCell.reuseIdentifier,
            for: indexPath
        ) as? NewsCardViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: models[indexPath.row])
        return cell
    }
}
