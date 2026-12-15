
import Foundation

// Модель для хранения цвета и работы с ним
struct RGBColor {

    // MARK: - Constants

    private enum Constants {

        // Диапазон значений RGB
        static let channelRange: ClosedRange<Double> = 0...1

        
        // Коэффициенты для расчёта яркости цвета
        static let redWeight = 0.2126
        static let greenWeight = 0.7152
        static let blueWeight = 0.0722
        

        // Константы для правильного расчёта яркости
        static let linearThreshold = 0.04045
        static let linearDivisor = 12.92
        static let gammaOffset = 0.055
        static let gammaDivisor = 1.055
        static let gammaExponent = 2.4
        

        // Порог для выбора чёрного или белого текста
        static let luminanceThreshold = 0.179

        
        // Константы для работы с HEX-кодом
        static let hexPrefix = "#"
        static let hexLength = 6
        static let hexRadix = 16
        static let hexDigits = "0123456789ABCDEFabcdef"
        static let hexFormat = "#%02X%02X%02X"

        // Константы для преобразования HEX в RGB
        static let channelMax: Double = 255
        static let channelMask: UInt32 = 0xFF
        static let redShift = 16
        static let greenShift = 8
    }

    
    
    // Начальный цвет фона при запуске приложения
    static let initial = RGBColor(
        red: 1.0,
        green: 0.15,
        blue: 0.33
    )

    
    // MARK: - Properties

    // Значения красного, зелёного и синего цветов
    var red: Double
    var green: Double
    var blue: Double

    // Определяем, нужно ли использовать чёрный текст
    var prefersDarkText: Bool {
        let luminance =
            Constants.redWeight * linearComponent(red) +
            Constants.greenWeight * linearComponent(green) +
            Constants.blueWeight * linearComponent(blue)

        return luminance > Constants.luminanceThreshold
    }

    // Преобразуем текущий RGB-цвет в HEX-код
    var hexCode: String {
        String(
            format: Constants.hexFormat,
            UInt32((red * Constants.channelMax).rounded()),
            UInt32((green * Constants.channelMax).rounded()),
            UInt32((blue * Constants.channelMax).rounded())
        )
    }

    // MARK: - Public Methods

    // Создаём случайный цвет из трёх значений от 0 до 1
    static func random() -> RGBColor {
        RGBColor(
            red: Double.random(in: Constants.channelRange),
            green: Double.random(in: Constants.channelRange),
            blue: Double.random(in: Constants.channelRange)
        )
    }

    // Преобразуем введённый HEX-код в RGB-цвет
    static func fromHex(_ text: String) -> RGBColor? {

        // Удаляем лишние пробелы по краям строки
        var hex = text.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        // Удаляем символ #, если он есть
        if hex.hasPrefix(Constants.hexPrefix) {
            hex.removeFirst()
        }
        
        

        // Проверяем длину, допустимые символы и преобразуем HEX в число. Если код неправильный, возвращаем nil
        guard hex.count == Constants.hexLength,
              hex.allSatisfy({ Constants.hexDigits.contains($0) }),
              let value = UInt32(hex, radix: Constants.hexRadix)
        else {
            return nil
        }

        
        // Получаем значения RGB и переводим их в диапазон от 0 до 1
        return RGBColor(
            red: Double(
                (value >> Constants.redShift) & Constants.channelMask
            ) / Constants.channelMax,

            green: Double(
                (value >> Constants.greenShift) & Constants.channelMask
            ) / Constants.channelMax,

            blue: Double(
                value & Constants.channelMask
            ) / Constants.channelMax
        )
    }
    
    
    

    // MARK: - Private Methods

    // Преобразуем компонент цвета для расчёта яркости
    private func linearComponent(_ value: Double) -> Double {
        if value <= Constants.linearThreshold {
            return value / Constants.linearDivisor
        }

        return pow(
            (value + Constants.gammaOffset) / Constants.gammaDivisor,
            Constants.gammaExponent
        )
    }
}
