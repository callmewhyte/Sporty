import UIKit

class MyWorkoutsViewController: UIViewController,
                                UITableViewDataSource,
                                UITableViewDelegate {
    
    let workouts: [Workout]
    let table = UITableView(frame: .zero, style: .insetGrouped)
    
    init(workouts: [Workout]) {
        self.workouts = workouts
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemGroupedBackground
        title = "Мои тренировки"
        
        table.dataSource = self
        table.delegate = self
        table.register(UITableViewCell.self, forCellReuseIdentifier: "workout")
        table.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(table)
        
        NSLayoutConstraint.activate([
            table.topAnchor.constraint(equalTo: view.topAnchor),
            table.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            table.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            table.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return workouts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "workout", for: indexPath)
        let workout = workouts[indexPath.row]
        
        var content = cell.defaultContentConfiguration()
        
        content.text = workout.name
        content.image = UIImage(systemName: "circle.fill")
        content.imageProperties.tintColor = workout.color
        content.secondaryText = "\(workout.day) · \(workout.details)"
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let workout = workouts[indexPath.row]
        
        let screen = WorkoutListViewController(workout: workout)
        navigationController?.pushViewController(screen, animated: true)
    }
}
