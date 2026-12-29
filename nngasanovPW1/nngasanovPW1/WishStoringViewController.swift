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

    // Возвращаем количество строк в таблице
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return 0
    }

    // Возвращаем ячейку для указанной строки
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        return UITableViewCell()
    }
}
