
import UIKit

// Создаём собственный компонент слайдера
final class CustomSlider: UIView {

    // MARK: - Constants
    

    // Константы для отступов и цветов
    private enum Constants {
        static let verticalInset: CGFloat = 10
        static let horizontalInset: CGFloat = 20

        static let backgroundColor: UIColor = .white
        static let textColor: UIColor = .black
    }

    // MARK: - Properties

    // Передаёт новое значение слайдера в контроллер
    var valueChanged: ((Double) -> Void)?

    
    // Создаём слайдер и подпись к нему
    private let slider = UISlider()
    private let titleView = UILabel()

    // MARK: - Initialization

    // При создании слайдера передаём его название и диапазон значений
    init(title: String, min: Double, max: Double) {
        super.init(frame: .zero)

        titleView.text = title

        // Устанавливаем минимальное и максимальное значения
        slider.minimumValue = Float(min)
        slider.maximumValue = Float(max)

        
        // Вызываем метод при изменении значения слайдера
        // weak self помогает избежать циклических ссылок
        slider.addAction(
            UIAction { [weak self] _ in
                self?.sliderValueChanged()
            },
            for: .valueChanged
        )

        configureUI()
    }

    // Этот способ создания через Storyboard нам не нужен
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public Methods
    

    // Позволяет менять значение слайдера через код
    func setValue(_ value: Double) {
        slider.setValue(Float(value), animated: false)
    }

    // MARK: - UI Configuration

    
    // Настраиваем внешний вид и расположение элементов
    private func configureUI() {
        backgroundColor = Constants.backgroundColor
        translatesAutoresizingMaskIntoConstraints = false

        titleView.textColor = Constants.textColor

        // Добавляем слайдер и подпись в наш компонент
        let subviews: [UIView] = [slider, titleView]

        for subview in subviews {
            addSubview(subview)

            
            subview.translatesAutoresizingMaskIntoConstraints = false
        }

        
        // Задаём расположение элементов через Auto Layout
        NSLayoutConstraint.activate([

            
            // Верхний отступ слайдера
            slider.topAnchor.constraint(
                equalTo: topAnchor,
                constant: Constants.verticalInset
            ),

            // Левый и правый отступы слайдера
            slider.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.horizontalInset
            ),

            slider.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -Constants.horizontalInset
            ),

            // Размещаем подпись под слайдером
            titleView.topAnchor.constraint(
                equalTo: slider.bottomAnchor
            ),

            // Левый и правый отступы подписи
            titleView.leadingAnchor.constraint(
                equalTo: leadingAnchor,
                constant: Constants.horizontalInset
            ),

            titleView.trailingAnchor.constraint(
                equalTo: trailingAnchor,
                constant: -Constants.horizontalInset
            ),

            // Нижний отступ подписи
            titleView.bottomAnchor.constraint(
                equalTo: bottomAnchor,
                constant: -Constants.verticalInset
            )
        ])
    }

    
    // MARK: - Actions

    
    // Получаем текущее значение слайдера и передаём его в контроллер
    private func sliderValueChanged() {
        valueChanged?(Double(slider.value))
    }
}
