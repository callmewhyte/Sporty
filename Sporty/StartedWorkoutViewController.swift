import UIKit

class StartedWorkoutViewController: UIViewController,
                                    UITableViewDataSource,
                                    UITableViewDelegate {
    
    let workout: Workout
    var exerciseCounters: [Int]
    let table = UITableView(frame: .zero, style: .insetGrouped)
    
    init(workout: Workout) {
        self.workout = workout
        self.exerciseCounters = Array(repeating: 0, count: workout.exercises.count)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = workout.name
        view.backgroundColor = .systemGroupedBackground
        
        table.dataSource = self
        table.delegate = self
        table.register(StartedExerciseCell.self, forCellReuseIdentifier: "exercise")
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
        workout.exercises.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "exercise", for: indexPath) as! StartedExerciseCell
        cell.show(workout.exercises[indexPath.row], exerciseCounters[indexPath.row])
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if exerciseCounters[indexPath.row] < 4 { exerciseCounters[indexPath.row] += 1 }
        tableView.reloadRows(at: [indexPath], with: .automatic)
    }
}

#Preview {
    UINavigationController(rootViewController: ViewController())
}
