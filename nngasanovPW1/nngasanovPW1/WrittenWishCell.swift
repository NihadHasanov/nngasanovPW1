import UIKit

// Ячейка для отображения записанного желания
final class WrittenWishCell: UITableViewCell {

    static let reuseId: String = "WrittenWishCell"

    // MARK: - Constants

    private enum Constants {
        static let wrapColor: UIColor = .systemGray6
        static let wrapRadius: CGFloat = 10
        static let wrapOffsetV: CGFloat = 8
        static let wrapOffsetH: CGFloat = 16
        static let wishLabelOffset: CGFloat = 12
        static let unlimitedNumberOfLines: Int = 0
    }

    // MARK: - Properties

    private let wishLabel: UILabel = UILabel()

    // MARK: - Lifecycle

    override init(
        style: UITableViewCell.CellStyle,
        reuseIdentifier: String?
    ) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public Methods

    // Передаём текст желания в ячейку
    func configure(with wish: String) {
        wishLabel.text = wish
        wishLabel.textAlignment = .center
    }

    // MARK: - UI Configuration

    private func configureUI() {
        selectionStyle = .none
        backgroundColor = .clear

        // Создаём контейнер для текста желания
        let wrap: UIView = UIView()

        wrap.translatesAutoresizingMaskIntoConstraints = false
        wrap.backgroundColor = Constants.wrapColor
        wrap.layer.cornerRadius = Constants.wrapRadius

        contentView.addSubview(wrap)

        wishLabel.translatesAutoresizingMaskIntoConstraints = false
        wishLabel.numberOfLines = Constants.unlimitedNumberOfLines
        wishLabel.textColor = .label

        wrap.addSubview(wishLabel)

        // Задаём отступы контейнера и текста
        NSLayoutConstraint.activate([
            wrap.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: Constants.wrapOffsetV
            ),
            wrap.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -Constants.wrapOffsetV
            ),
            wrap.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: Constants.wrapOffsetH
            ),
            wrap.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -Constants.wrapOffsetH
            ),
            wishLabel.topAnchor.constraint(
                equalTo: wrap.topAnchor,
                constant: Constants.wishLabelOffset
            ),
            wishLabel.bottomAnchor.constraint(
                equalTo: wrap.bottomAnchor,
                constant: -Constants.wishLabelOffset
            ),
            wishLabel.leadingAnchor.constraint(
                equalTo: wrap.leadingAnchor,
                constant: Constants.wishLabelOffset
            ),
            wishLabel.trailingAnchor.constraint(
                equalTo: wrap.trailingAnchor,
                constant: -Constants.wishLabelOffset
            )
        ])
    }
}
