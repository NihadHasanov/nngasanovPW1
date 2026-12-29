import UIKit

// Главный экран приложения и обработка действий пользователя
final class WishMakerViewController: UIViewController {

    // MARK: - Constants

    // Храним тексты, размеры, отступы и цвета в одном месте
    private enum Constants {
        static let titleText = "WishMaker"
        static let descriptionText = "This app will bring you joy and fulfill three of your wishes!\n\nThe first wish is to change the background color."

        static let titleFontSize: CGFloat = 32
        static let descriptionFontSize: CGFloat = 17
        
        // Ноль означает, что количество строк не ограничено
        static let unlimitedNumberOfLines: Int = 0

        static let horizontalInset: CGFloat = 20
        static let titleTopOffset: CGFloat = 30
        static let descriptionTopOffset: CGFloat = 20

        static let sliderMin: Double = 0
        static let sliderMax: Double = 1

        static let redTitle = "Red"
        static let greenTitle = "Green"
        static let blueTitle = "Blue"

        static let stackCornerRadius: CGFloat = 20
        // Цвет полностью непрозрачный
        static let opaqueAlpha: CGFloat = 1
        
        static let hideControlsTitle = "Hide Controls"
        static let randomColorTitle = "Random"
        
        static let hexColorTitle = "HEX"
        static let colorPickerTitle = "Picker"
        static let hexAlertMessage = "Enter a six-digit HEX color code."
        static let hexPlaceholder = "#6C5CE7"
        static let applyTitle = "Apply"
        static let cancelTitle = "Cancel"
        static let actionsSpacing: CGFloat = 8
        
        static let showControlsTitle = "Show Controls"

        static let buttonHeight: CGFloat = 44
        static let buttonCornerRadius: CGFloat = 12
        static let buttonBottomInset: CGFloat = 12
        static let controlsSpacing: CGFloat = 12

        static let buttonBackgroundColor: UIColor = .white
        static let buttonTextColor: UIColor = .black

        static let addWishButtonTitle: String = "My wishes"
        static let addWishButtonTextColor: UIColor = .systemPink
        
        static let controlBorderWidth: CGFloat = 1

        static let controlBorderColor = UIColor(
            white: 0.8,
            alpha: opaqueAlpha
        )

    }

    // MARK: - Properties

    // Храним текущий цвет фона
    private var color = RGBColor.initial

    
    // Создаём заголовок, описание, кнопки и панели
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let sliderStack = UIStackView()
    private let toggleControlsButton = UIButton(type: .system)
    private let randomColorButton = UIButton(type: .system)
    private let hexColorButton = UIButton(type: .system)
    private let colorPickerButton = UIButton(type: .system)
    private let colorActionsStack = UIStackView()
    private let addWishButton: UIButton = UIButton(type: .system)

    
    
    // Создаём три слайдера RGB со значениями от 0 до 1
    private let sliderRed = CustomSlider(
        title: Constants.redTitle,
        min: Constants.sliderMin,
        max: Constants.sliderMax
    )

    private let sliderGreen = CustomSlider(
        title: Constants.greenTitle,
        min: Constants.sliderMin,
        max: Constants.sliderMax
    )

    private let sliderBlue = CustomSlider(
        title: Constants.blueTitle,
        min: Constants.sliderMin,
        max: Constants.sliderMax
    )

    // MARK: - Lifecycle

    // Вызывается после загрузки экрана
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }

    // MARK: - UI Configuration

    // Настраиваем все элементы интерфейса и начальный цвет
    private func configureUI() {
        configureTitle()
        configureDescription()
        configureAddWishButton()
        configureToggleControlsButton()
        configureColorActions()
        configureSliders()
        updateBackgroundColor()
        configureControlBorders()
    }

    
    
    // Настраиваем заголовок WishMaker
    private func configureTitle() {
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.text = Constants.titleText
        titleLabel.font = UIFont.boldSystemFont(
            ofSize: Constants.titleFontSize
        )
        titleLabel.textAlignment = .center

        // Добавляем заголовок на экран
        view.addSubview(titleLabel)

        
        // Задаём отступы заголовка от безопасной области экрана
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.horizontalInset
            ),
            titleLabel.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.horizontalInset
            ),
            titleLabel.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: Constants.titleTopOffset
            )
        ])
    }

    // Настраиваем описание приложения
    private func configureDescription() {
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.text = Constants.descriptionText
        descriptionLabel.font = UIFont.systemFont(
            ofSize: Constants.descriptionFontSize
        )
        descriptionLabel.numberOfLines = Constants.unlimitedNumberOfLines

        
        // Добавляем описание на экран под заголовком
        view.addSubview(descriptionLabel)

        
        // Выравниваем описание по заголовку
        NSLayoutConstraint.activate([
            descriptionLabel.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            descriptionLabel.trailingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor
            ),
            descriptionLabel.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor,
                constant: Constants.descriptionTopOffset
            )
        ])
    }
    
    // Настраиваем кнопку открытия списка желаний
    private func configureAddWishButton() {
        addWishButton.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(addWishButton)

        addWishButton.backgroundColor = Constants.buttonBackgroundColor

        addWishButton.setTitle(
            Constants.addWishButtonTitle,
            for: .normal
        )

        addWishButton.setTitleColor(
            Constants.addWishButtonTextColor,
            for: .normal
        )

        addWishButton.layer.cornerRadius = Constants.buttonCornerRadius

        // Вызываем метод при нажатии на кнопку
        addWishButton.addTarget(
            self,
            action: #selector(addWishButtonPressed),
            for: .touchUpInside
        )

        // Размещаем кнопку внизу экрана
        NSLayoutConstraint.activate([
            addWishButton.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.horizontalInset
            ),
            addWishButton.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.horizontalInset
            ),
            addWishButton.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -Constants.buttonBottomInset
            ),
            addWishButton.heightAnchor.constraint(
                equalToConstant: Constants.buttonHeight
            )
        ])
    }
    


    // Настраиваем кнопку скрытия и показа элементов управления
    private func configureToggleControlsButton() {
        toggleControlsButton.translatesAutoresizingMaskIntoConstraints = false

        toggleControlsButton.setTitle(
            Constants.hideControlsTitle,
            for: .normal
        )

        toggleControlsButton.setTitleColor(
            Constants.buttonTextColor,
            for: .normal
        )

        toggleControlsButton.backgroundColor = Constants.buttonBackgroundColor

        toggleControlsButton.layer.cornerRadius = Constants.buttonCornerRadius

        
        // При нажатии скрываем или показываем элементы управления
        toggleControlsButton.addAction(
            UIAction { [weak self] _ in
                self?.toggleColorControls()
            },
            for: .touchUpInside
        )

        view.addSubview(toggleControlsButton)

        
        // Размещаем кнопку над кнопкой My wishes
        NSLayoutConstraint.activate([
            toggleControlsButton.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.horizontalInset
            ),
            toggleControlsButton.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.horizontalInset
            ),
            toggleControlsButton.bottomAnchor.constraint(
                equalTo: addWishButton.topAnchor,
                constant: -Constants.controlsSpacing
            ),
            toggleControlsButton.heightAnchor.constraint(
                equalToConstant: Constants.buttonHeight
            )
        ])
    }

    
    
    // Добавляем границы, чтобы кнопки и слайдеры были видны на белом фоне
    private func configureControlBorders() {
        let controls: [UIView] = [
            sliderStack,
            hexColorButton,
            colorPickerButton,
            randomColorButton,
            toggleControlsButton,
            addWishButton
        ]

        for control in controls {
            control.layer.borderWidth = Constants.controlBorderWidth
            control.layer.borderColor = Constants.controlBorderColor.cgColor
        }
    }
    
    

    // Создаём горизонтальную панель с кнопками HEX, Picker и Random
    private func configureColorActions() {
        colorActionsStack.translatesAutoresizingMaskIntoConstraints = false
        colorActionsStack.axis = .horizontal
        // Все три кнопки имеют одинаковую ширину
        colorActionsStack.distribution = .fillEqually
        colorActionsStack.spacing = Constants.actionsSpacing

        
        // Открываем окно для ввода HEX-кода
        configureActionButton(
            hexColorButton,
            title: Constants.hexColorTitle
        ) { [weak self] in
            self?.showHexColorAlert()
        }

        
        // Открываем стандартную палитру iOS
        configureActionButton(
            colorPickerButton,
            title: Constants.colorPickerTitle
        ) { [weak self] in
            self?.showColorPicker()
        }

        
        // Выбираем случайный цвет
        configureActionButton(
            randomColorButton,
            title: Constants.randomColorTitle
        ) { [weak self] in
            self?.generateRandomColor()
        }

        
        // Добавляем три кнопки в одну панель
        for button in [
            hexColorButton,
            colorPickerButton,
            randomColorButton
        ] {
            colorActionsStack.addArrangedSubview(button)
        }

        
        view.addSubview(colorActionsStack)

        
        // Размещаем панель над кнопкой Hide Controls
        NSLayoutConstraint.activate([
            colorActionsStack.leadingAnchor.constraint(
                equalTo: toggleControlsButton.leadingAnchor
            ),
            colorActionsStack.trailingAnchor.constraint(
                equalTo: toggleControlsButton.trailingAnchor
            ),
            colorActionsStack.bottomAnchor.constraint(
                equalTo: toggleControlsButton.topAnchor,
                constant: -Constants.controlsSpacing
            ),
            colorActionsStack.heightAnchor.constraint(
                equalToConstant: Constants.buttonHeight
            )
        ])
    }

    
    
    // Общий метод для настройки внешнего вида и действия кнопки
    private func configureActionButton(
        _ button: UIButton,
        title: String,
        action: @escaping () -> Void
    ) {
        button.setTitle(title, for: .normal)

        button.setTitleColor(
            Constants.buttonTextColor,
            for: .normal
        )

        button.backgroundColor = Constants.buttonBackgroundColor
        button.layer.cornerRadius = Constants.buttonCornerRadius

        button.addAction(
            UIAction { _ in
                action()
            },
            for: .touchUpInside
        )
    }

    
    
    // Размещаем три слайдера друг под другом
    private func configureSliders() {
        sliderStack.translatesAutoresizingMaskIntoConstraints = false
        sliderStack.axis = .vertical
        sliderStack.layer.cornerRadius = Constants.stackCornerRadius
        // Обрезаем содержимое по закруглённым краям панели
        sliderStack.clipsToBounds = true

        view.addSubview(sliderStack)

        
        // Добавляем слайдеры в панель
        for slider in [sliderRed, sliderGreen, sliderBlue] {
            sliderStack.addArrangedSubview(slider)
        }

        // Размещаем слайдеры над панелью выбора цвета
        NSLayoutConstraint.activate([
            sliderStack.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.horizontalInset
            ),
            sliderStack.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.horizontalInset
            ),
            sliderStack.bottomAnchor.constraint(
                equalTo: colorActionsStack.topAnchor,
                constant: -Constants.controlsSpacing
            )
        ])

        // Устанавливаем положение слайдеров по текущему цвету
        sliderRed.setValue(color.red)
        sliderGreen.setValue(color.green)
        sliderBlue.setValue(color.blue)

        
        
        // При изменении слайдера обновляем нужный компонент RGB и фон
        sliderRed.valueChanged = { [weak self] value in
            self?.color.red = value
            self?.updateBackgroundColor()
        }

        sliderGreen.valueChanged = { [weak self] value in
            self?.color.green = value
            self?.updateBackgroundColor()
        }

        sliderBlue.valueChanged = { [weak self] value in
            self?.color.blue = value
            self?.updateBackgroundColor()
        }
    }

    // MARK: - Color Management

    // Меняем цвет фона по текущим значениям RGB
    private func updateBackgroundColor() {
        view.backgroundColor = UIColor(
            red: CGFloat(color.red),
            green: CGFloat(color.green),
            blue: CGFloat(color.blue),
            alpha: Constants.opaqueAlpha
        )

        
        
        // Выбираем чёрный или белый текст в зависимости от яркости фона
        let textColor: UIColor = color.prefersDarkText
            ? .black
            : .white

        titleLabel.textColor = textColor
        descriptionLabel.textColor = textColor
    }

    // Сохраняем новый цвет, обновляем все слайдеры и фон
    private func applyColor(_ newColor: RGBColor) {
        color = newColor

        sliderRed.setValue(color.red)
        sliderGreen.setValue(color.green)
        sliderBlue.setValue(color.blue)

        updateBackgroundColor()
    }

    // MARK: - Actions

    // Обрабатываем нажатие на кнопку My wishes
    @objc
    private func addWishButtonPressed() {
        let wishStoringViewController: WishStoringViewController =
            WishStoringViewController()

        // Открываем экран поверх главного экрана
        wishStoringViewController.modalPresentationStyle = .pageSheet

        // Показываем полоску для закрытия экрана свайпом
        wishStoringViewController.sheetPresentationController?
            .prefersGrabberVisible = true

        present(wishStoringViewController, animated: true)
    }
    
    
    // Открываем стандартную палитру цветов iOS
    private func showColorPicker() {
        let colorPicker = UIColorPickerViewController()

        // Контроллер будет получать выбранный пользователем цвет
        colorPicker.delegate = self
        
        
        // Отключаем настройку прозрачности
        colorPicker.supportsAlpha = false

        // Показываем в палитре текущий цвет
        colorPicker.selectedColor = UIColor(
            red: CGFloat(color.red),
            green: CGFloat(color.green),
            blue: CGFloat(color.blue),
            alpha: Constants.opaqueAlpha
        )

        present(colorPicker, animated: true)
    }
    

    // Создаём окно для ввода HEX-кода
    private func showHexColorAlert() {
        let alert = UIAlertController(
            title: Constants.hexColorTitle,
            message: Constants.hexAlertMessage,
            preferredStyle: .alert
        )

        
        
        // Добавляем поле ввода с текущим HEX-кодом
        alert.addTextField { [weak self] textField in
            textField.placeholder = Constants.hexPlaceholder
            textField.text = self?.color.hexCode
            textField.autocapitalizationType = .allCharacters
            textField.autocorrectionType = .no
            textField.spellCheckingType = .no
        }

        // Кнопка отмены закрывает окно без изменения цвета
        let cancelAction = UIAlertAction(
            title: Constants.cancelTitle,
            style: .cancel
        )

        // Кнопка Apply проверяет HEX и применяет новый цвет
        let applyAction = UIAlertAction(
            title: Constants.applyTitle,
            style: .default
        ) { [weak self, weak alert] _ in
            guard let text = alert?.textFields?.first?.text,
                  let newColor = RGBColor.fromHex(text)
            else {
                return
            }

            self?.applyColor(newColor)
        }

        alert.addAction(cancelAction)
        alert.addAction(applyAction)

        
        
        // Проверяем HEX при каждом изменении текста. При ошибке Apply недоступна
        if let textField = alert.textFields?.first {
            textField.addAction(
                UIAction { [weak textField, weak applyAction] _ in
                    let text = textField?.text ?? ""
                    applyAction?.isEnabled = RGBColor.fromHex(text) != nil
                },
                for: .editingChanged
            )
        }

        present(alert, animated: true)
    }

    
    // Генерируем случайный цвет и применяем его
    private func generateRandomColor() {
        applyColor(RGBColor.random())
    }

    
    // Скрываем или показываем слайдеры и кнопки выбора цвета
    private func toggleColorControls() {
        sliderStack.isHidden.toggle()

        colorActionsStack.isHidden = sliderStack.isHidden

        
        // Меняем название кнопки в зависимости от состояния панели
        let buttonTitle = sliderStack.isHidden
            ? Constants.showControlsTitle
            : Constants.hideControlsTitle

        
        toggleControlsButton.setTitle(
            buttonTitle,
            for: .normal
        )
    }
}

// MARK: - UIColorPickerViewControllerDelegate

// Обрабатываем выбор цвета в системной палитре.
extension WishMakerViewController: UIColorPickerViewControllerDelegate {

    // Вызывается при выборе или изменении цвета в палитре.
    func colorPickerViewController(
        _ viewController: UIColorPickerViewController,
        didSelect selectedColor: UIColor,
        continuously: Bool
    ) {
        
        var red: CGFloat = .zero
        var green: CGFloat = .zero
        var blue: CGFloat = .zero
        var alpha: CGFloat = .zero

        
        // Получаем компоненты выбранного цвета. Если не получилось, выходим
        guard selectedColor.getRed(
            &red,
            green: &green,
            blue: &blue,
            alpha: &alpha
        ) else {
            return
        }
        

        // Создаём RGB-цвет из полученных значений
        let newColor = RGBColor(
            red: normalizedChannel(red),
            green: normalizedChannel(green),
            blue: normalizedChannel(blue)
        )

        applyColor(newColor)
    }

    // Переводим значение в Double и ограничиваем его диапазоном от 0 до 1
    private func normalizedChannel(_ value: CGFloat) -> Double {
        min(
            max(Double(value), Constants.sliderMin),
            Constants.sliderMax
        )
    }
}
