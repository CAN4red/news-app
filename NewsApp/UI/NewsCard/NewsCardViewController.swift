import UIKit

private struct Constants {
    static let contentPadding: CGFloat = 16
    static let cardSpacing: CGFloat = 16
}

final class NewsCardViewController: UIViewController {
    private let cardsStackView = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        setupCards()
        configureCards()
    }
    
    private func configureCards() {
        let models = [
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
            )
        ]
        
        for model in models {
            let cardView = NewsCardView()
            cardView.configure(with: model)
            cardsStackView.addArrangedSubview(cardView)
        }
    }
    
    private func setupCards() {
        cardsStackView.axis = .vertical
        cardsStackView.spacing = Constants.cardSpacing

        view.addSubview(cardsStackView)
        cardsStackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            cardsStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: Constants.contentPadding),
            cardsStackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: Constants.contentPadding),
            cardsStackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -Constants.contentPadding)
        ])
    }
}
