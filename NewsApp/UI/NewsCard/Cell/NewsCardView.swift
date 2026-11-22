import UIKit

// MARK: - Model

struct NewsCardModel {
    let title: String
    let imageId: String
    let subtitle: String
    let caption: String?
    let style: NewsCardStyle
}

enum NewsCardStyle {
    case standard
    case highlighted
    
    func mapUIColor() -> UIColor {
        switch self {
        case .standard: return NewsCardColors.standard
        case .highlighted: return NewsCardColors.highlighted
        }
    }
}

// MARK: - Constants

private struct Constants {
    static let cardCornerRadius: CGFloat = 16
    static let innerPadding: CGFloat = 16
    static let contentSpacing: CGFloat = 12
    static let imageSize: CGFloat = 40

    static let titleFontSize: CGFloat = 22
    static let subtitleFontSize: CGFloat = 16
    static let captionFontSize: CGFloat = 12

    static let shadowOpacity: Float = 0.3
    static let shadowOffsetWidth: Int = 2
    static let shadowOffsetHeight: Int = 2
    static let shadowRadius: CGFloat = 6
}

private struct NewsCardColors {
    static let standard: UIColor = .secondarySystemBackground
    static let highlighted: UIColor = .systemRed
}

final class NewsCardView: UIView {
    
    // MARK: - Views
    
    private lazy var titleLabel = UILabel()
    private lazy var imageView = UIImageView()
    private lazy var subtitleLabel = UILabel()
    private lazy var captionLabel = UILabel()
    
    // MARK: - init
    
    init() {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with model: NewsCardModel) {
        titleLabel.text = model.title
        imageView.image = UIImage(named: model.imageId)
        subtitleLabel.text = model.subtitle
        
        captionLabel.text = model.caption
        captionLabel.isHidden = (model.caption == nil)
        
        self.backgroundColor = model.style.mapUIColor()
    }
    
    // MARK: - Setup UI
    
    func setupUI() {
        self.layer.cornerRadius = Constants.cardCornerRadius
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOpacity = Constants.shadowOpacity
        self.layer.shadowOffset = CGSize(
            width: Constants.shadowOffsetWidth,
            height: Constants.shadowOffsetHeight
        )
        self.layer.shadowRadius = Constants.shadowRadius
        self.layer.masksToBounds = false
        
        setupImage()
        setupTitle()
        setupTextStack()
    }
    
    private func setupImage() {
        imageView.contentMode = .scaleToFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = Constants.imageSize / 2
        
        addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            imageView.heightAnchor.constraint(equalToConstant: Constants.imageSize),
            imageView.widthAnchor.constraint(equalTo: imageView.heightAnchor),
            imageView.topAnchor.constraint(equalTo: self.topAnchor, constant: Constants.innerPadding),
            imageView.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: Constants.innerPadding)
        ])
    }
    
    private func setupTitle() {
        titleLabel.font = .systemFont(ofSize: Constants.titleFontSize, weight: .bold)
        titleLabel.textColor = .label
        
        addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: Constants.contentSpacing),
            titleLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor, constant: -Constants.contentSpacing),
            titleLabel.centerYAnchor.constraint(equalTo: imageView.centerYAnchor)
        ])
    }
    
    private func setupTextStack() {
        subtitleLabel.font = .systemFont(ofSize: Constants.subtitleFontSize, weight: .regular)
        subtitleLabel.textColor = .label
        subtitleLabel.numberOfLines = 0
        
        captionLabel.font = .systemFont(ofSize: Constants.captionFontSize, weight: .regular)
        captionLabel.textColor = .secondaryLabel
        
        let stack = UIStackView(arrangedSubviews: [
            subtitleLabel,
            captionLabel
        ])
        stack.axis = .vertical
        stack.spacing = Constants.contentSpacing
        
        addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: Constants.contentSpacing),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Constants.innerPadding),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Constants.innerPadding),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Constants.innerPadding)
        ])
    }
}
