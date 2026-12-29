import UIKit

// Экран для хранения и отображения желаний
final class WishStoringViewController: UIViewController {

    // MARK: - Constants

    private enum Constants {
        static let tableCornerRadius: CGFloat = 20
        static let tableOffset: CGFloat = 16
        static let sectionCount: Int = 2
        static let addWishSection: Int = 0
        static let writtenWishesSection: Int = 1
        static let addWishRowCount: Int = 1
        static let wishesKey: String = "writtenWishes"
    }

    // MARK: - Properties

    private let table: UITableView = UITableView(frame: .zero)
    
    // Хранилище записанных желаний
    private let defaults: UserDefaults = UserDefaults.standard
    
    // Храним записанные желания
    private var wishArray: [String] = []

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        loadWishes()
        configureTable()
    }

    // MARK: - UI Configuration

    // Настраиваем внешний вид и расположение таблицы
    private func configureTable() {
        table.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(table)

        table.backgroundColor = .clear
        table.separatorStyle = .none
        table.keyboardDismissMode = .onDrag
        
        // Регистрируем собственную ячейку таблицы
        table.register(
            WrittenWishCell.self,
            forCellReuseIdentifier: WrittenWishCell.reuseId
        )
        
        table.register(
            AddWishCell.self,
            forCellReuseIdentifier: AddWishCell.reuseId
        )

        // Высота ячейки зависит от длины текста
        table.rowHeight = UITableView.automaticDimension
        
        table.dataSource = self
        table.layer.cornerRadius = Constants.tableCornerRadius
        table.clipsToBounds = true

        NSLayoutConstraint.activate([
            table.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: Constants.tableOffset
            ),
            table.bottomAnchor.constraint(
                equalTo: view.keyboardLayoutGuide.topAnchor,
                constant: -Constants.tableOffset
            ),
            table.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Constants.tableOffset
            ),
            table.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Constants.tableOffset
            )
        ])
    }
    
    // MARK: - Wish Management

    // Загружаем сохранённые желания
    private func loadWishes() {
        wishArray = defaults.array(
            forKey: Constants.wishesKey
        ) as? [String] ?? []
    }

    // Сохраняем текущий список желаний
    private func saveWishes() {
        defaults.set(
            wishArray,
            forKey: Constants.wishesKey
        )
    }

    // Добавляем желание, сохраняем его и обновляем таблицу
    private func appendWish(_ wish: String) {
        wishArray.append(wish)
        saveWishes()
        table.reloadData()
    }
    
    // Удаляем желание из массива и таблицы
    private func deleteWish(at indexPath: IndexPath) {
        guard indexPath.section == Constants.writtenWishesSection,
              wishArray.indices.contains(indexPath.row)
        else {
            return
        }

        wishArray.remove(at: indexPath.row)
        saveWishes()

        table.deleteRows(
            at: [indexPath],
            with: .automatic
        )
    }
}

// MARK: - UITableViewDataSource

extension WishStoringViewController: UITableViewDataSource {
    
    // Разрешаем удаление только записанных желаний
    func tableView(
        _ tableView: UITableView,
        canEditRowAt indexPath: IndexPath
    ) -> Bool {
        return indexPath.section == Constants.writtenWishesSection
    }
    
    // Обрабатываем удаление желания свайпом
    func tableView(
        _ tableView: UITableView,
        commit editingStyle: UITableViewCell.EditingStyle,
        forRowAt indexPath: IndexPath
    ) {
        guard editingStyle == .delete else {
            return
        }

        deleteWish(at: indexPath)
    }

    // Возвращаем количество секций таблицы
    func numberOfSections(in tableView: UITableView) -> Int {
        return Constants.sectionCount
    }

    // Определяем количество строк в каждой секции
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        switch section {
        case Constants.addWishSection:
            return Constants.addWishRowCount

        case Constants.writtenWishesSection:
            return wishArray.count

        default:
            return 0
        }
    }

    // Создаём нужный тип ячейки в зависимости от секции
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        switch indexPath.section {
        case Constants.addWishSection:
            let cell: UITableViewCell = tableView.dequeueReusableCell(
                withIdentifier: AddWishCell.reuseId,
                for: indexPath
            )

            guard let addWishCell = cell as? AddWishCell else {
                return cell
            }

            addWishCell.addWish = { [weak self] wish in
                self?.appendWish(wish)
            }

            return addWishCell

        case Constants.writtenWishesSection:
            let cell: UITableViewCell = tableView.dequeueReusableCell(
                withIdentifier: WrittenWishCell.reuseId,
                for: indexPath
            )

            guard let wishCell = cell as? WrittenWishCell else {
                return cell
            }

            wishCell.configure(with: wishArray[indexPath.row])

            return wishCell

        default:
            return UITableViewCell()
        }
    }
}
