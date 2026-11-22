import UIKit

private struct Constants {
    static let horizontalInset: CGFloat = 16
    static let verticalInset: CGFloat = 8
}

final class NewsCardViewCell: UITableViewCell {
    static let reuseIdentifier = "NewsCardViewCell"
    
    private lazy var newsCardView = NewsCardView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with model: NewsCardModel) {
        newsCardView.configure(with: model)
    }
    
    private func setupUI() {
        self.backgroundColor = .clear
        self.selectionStyle = .none

        contentView.addSubview(newsCardView)
        newsCardView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            newsCardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Constants.horizontalInset),
            newsCardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Constants.horizontalInset),
            newsCardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Constants.verticalInset),
            newsCardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Constants.verticalInset)
        ])
    }
}
