import UIKit

// Ячейка для ввода нового желания
final class AddWishCell: UITableViewCell {

    static let reuseId: String = "AddWishCell"

    // MARK: - Constants

    private enum Constants {
        static let titleText: String = "Write a wish"
        static let buttonTitle: String = "Add wish"

        static let wrapColor: UIColor = .systemGray6
        static let wrapRadius: CGFloat = 10
        static let wrapOffsetV: CGFloat = 8
        static let wrapOffsetH: CGFloat = 16

        static let contentInset: CGFloat = 12
        static let spacing: CGFloat = 12

        static let textViewHeight: CGFloat = 100
        static let textViewRadius: CGFloat = 8

        static let buttonHeight: CGFloat = 44
        static let buttonRadius: CGFloat = 8
        static let buttonTextColor: UIColor = .systemPink
    }

    // MARK: - Properties
    
    // Передаём текст желания в контроллер
    var addWish: ((String) -> Void)?

    private let titleLabel: UILabel = UILabel()
    private let wishTextView: UITextView = UITextView()
    private let addButton: UIButton = UIButton(type: .system)
    private let stack: UIStackView = UIStackView()
    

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

    // MARK: - UI Configuration

    private func configureUI() {
        selectionStyle = .none
        backgroundColor = .clear

        configureTitle()
        configureTextView()
        configureButton()
        configureStack()
    }

    // Настраиваем заголовок
    private func configureTitle() {
        titleLabel.text = Constants.titleText
        titleLabel.font = UIFont.preferredFont(forTextStyle: .headline)
        titleLabel.textColor = .label
    }

    // Настраиваем поле для ввода желания
    private func configureTextView() {
        wishTextView.backgroundColor = .systemBackground
        wishTextView.textColor = .label
        wishTextView.font = UIFont.preferredFont(forTextStyle: .body)
        wishTextView.layer.cornerRadius = Constants.textViewRadius
        wishTextView.accessibilityLabel = Constants.titleText
        wishTextView.delegate = self
    }

    // Настраиваем кнопку добавления желания
    private func configureButton() {
        addButton.setTitle(
            Constants.buttonTitle,
            for: .normal
        )

        addButton.setTitleColor(
            Constants.buttonTextColor,
            for: .normal
        )

        addButton.setTitleColor(
            .tertiaryLabel,
            for: .disabled
        )

        addButton.backgroundColor = .systemBackground
        addButton.layer.cornerRadius = Constants.buttonRadius

        // Пока поле пустое, кнопка недоступна
        addButton.isEnabled = false

        addButton.addTarget(
            self,
            action: #selector(addButtonPressed),
            for: .touchUpInside
        )
    }

    // Размещаем элементы друг под другом
    private func configureStack() {
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = Constants.spacing
        stack.backgroundColor = Constants.wrapColor
        stack.layer.cornerRadius = Constants.wrapRadius

        stack.isLayoutMarginsRelativeArrangement = true

        stack.layoutMargins = UIEdgeInsets(
            top: Constants.contentInset,
            left: Constants.contentInset,
            bottom: Constants.contentInset,
            right: Constants.contentInset
        )

        contentView.addSubview(stack)

        stack.addArrangedSubview(titleLabel)
        stack.addArrangedSubview(wishTextView)
        stack.addArrangedSubview(addButton)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: Constants.wrapOffsetV
            ),
            stack.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -Constants.wrapOffsetV
            ),
            stack.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: Constants.wrapOffsetH
            ),
            stack.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -Constants.wrapOffsetH
            ),
            wishTextView.heightAnchor.constraint(
                equalToConstant: Constants.textViewHeight
            ),
            addButton.heightAnchor.constraint(
                equalToConstant: Constants.buttonHeight
            )
        ])
    }
    
    // MARK: - Actions

    // Проверяем текст и передаём желание в контроллер
    @objc
    private func addButtonPressed() {
        let wish: String = (wishTextView.text ?? "")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !wish.isEmpty, let addWish = addWish else {
            return
        }

        // Очищаем поле и скрываем клавиатуру
        wishTextView.text = ""
        wishTextView.resignFirstResponder()
        addButton.isEnabled = false

        addWish(wish)
    }
}


// MARK: - UITextViewDelegate

extension AddWishCell: UITextViewDelegate {

    // Делаем кнопку доступной, если введён непустой текст
    func textViewDidChange(_ textView: UITextView) {
        let wish: String = (textView.text ?? "")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        addButton.isEnabled = !wish.isEmpty
    }
}
