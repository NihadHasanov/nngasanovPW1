import UIKit

// Экран для хранения и отображения желаний
final class WishStoringViewController: UIViewController {

    // MARK: - Constants

    private enum Constants {
        static let tableCornerRadius: CGFloat = 20
        static let tableOffset: CGFloat = 16
    }

    // MARK: - Properties

    private let table: UITableView = UITableView(frame: .zero)
    // Храним записанные желания
    private var wishArray: [String] = ["I wish to center this wish"]

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .blue
        configureTable()
    }

    // MARK: - UI Configuration

    // Настраиваем внешний вид и расположение таблицы
    private func configureTable() {
        table.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(table)

        table.backgroundColor = .red
        table.separatorStyle = .none
        
        // Регистрируем собственную ячейку таблицы
        table.register(
            WrittenWishCell.self,
            forCellReuseIdentifier: WrittenWishCell.reuseId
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
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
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
}

// MARK: - UITableViewDataSource

extension WishStoringViewController: UITableViewDataSource {

    // Количество строк равно количеству желаний
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return wishArray.count
    }

    // Создаём ячейку и передаём в неё текст желания
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let cell: UITableViewCell = tableView.dequeueReusableCell(
            withIdentifier: WrittenWishCell.reuseId,
            for: indexPath
        )

        guard let wishCell = cell as? WrittenWishCell else {
            return cell
        }

        wishCell.configure(with: wishArray[indexPath.row])

        return wishCell
    }
}
