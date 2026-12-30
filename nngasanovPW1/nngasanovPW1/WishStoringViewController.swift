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
        static let editActionText: String = "Edit"
        static let editWishTitle: String = "Edit wish"
        static let cancelText: String = "Cancel"
        static let saveText: String = "Save"
        static let shareActionText: String = "Share"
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
        table.delegate = self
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
    
    
    // Обновляем текст желания и сохраняем изменения
    private func updateWish(_ wish: String, at indexPath: IndexPath) {
        guard indexPath.section == Constants.writtenWishesSection,
              wishArray.indices.contains(indexPath.row)
        else {
            return
        }

        wishArray[indexPath.row] = wish
        saveWishes()

        table.reloadRows(
            at: [indexPath],
            with: .automatic
        )
    }
    
    
    // Показываем окно редактирования желания
    private func showEditWishAlert(at indexPath: IndexPath) {
        guard indexPath.section == Constants.writtenWishesSection,
              wishArray.indices.contains(indexPath.row)
        else {
            return
        }

        let alert: UIAlertController = UIAlertController(
            title: Constants.editWishTitle,
            message: nil,
            preferredStyle: .alert
        )

        let currentWish: String = wishArray[indexPath.row]

        // Заполняем поле текущим текстом желания
        alert.addTextField { textField in
            textField.text = currentWish
        }

        let cancelAction: UIAlertAction = UIAlertAction(
            title: Constants.cancelText,
            style: .cancel
        )

        let saveAction: UIAlertAction = UIAlertAction(
            title: Constants.saveText,
            style: .default
        ) { [weak self, weak alert] _ in
            guard let text = alert?.textFields?.first?.text else {
                return
            }

            let updatedWish: String = text.trimmingCharacters(
                in: .whitespacesAndNewlines
            )

            guard !updatedWish.isEmpty else {
                return
            }

            self?.updateWish(updatedWish, at: indexPath)
        }

        alert.addAction(cancelAction)
        alert.addAction(saveAction)

        present(alert, animated: true)
    }
    
    // Открываем системное меню для отправки желания
    private func shareWish(at indexPath: IndexPath) {
        guard indexPath.section == Constants.writtenWishesSection,
              wishArray.indices.contains(indexPath.row)
        else {
            return
        }

        let wish: String = wishArray[indexPath.row]

        let activityController: UIActivityViewController =
            UIActivityViewController(
                activityItems: [wish],
                applicationActivities: nil
            )

        // Настраиваем расположение меню для iPad
        if let popover = activityController.popoverPresentationController {
            popover.sourceView = table
            popover.sourceRect = table.rectForRow(at: indexPath)
        }

        present(activityController, animated: true)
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

// MARK: - UITableViewDelegate

extension WishStoringViewController: UITableViewDelegate {

    // Добавляем редактирование и отправку желания свайпом вправо
    func tableView(
        _ tableView: UITableView,
        leadingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        guard indexPath.section == Constants.writtenWishesSection else {
            return nil
        }

        let editAction: UIContextualAction = UIContextualAction(
            style: .normal,
            title: Constants.editActionText
        ) { [weak self] _, _, completion in
            completion(true)
            self?.showEditWishAlert(at: indexPath)
        }

        editAction.backgroundColor = .systemBlue
        
        let shareAction: UIContextualAction = UIContextualAction(
            style: .normal,
            title: Constants.shareActionText
        ) { [weak self] _, _, completion in
            completion(true)
            self?.shareWish(at: indexPath)
        }

        shareAction.backgroundColor = .systemGreen

        let configuration: UISwipeActionsConfiguration =
            UISwipeActionsConfiguration(actions: [editAction, shareAction])

        configuration.performsFirstActionWithFullSwipe = false

        return configuration
    }
}
