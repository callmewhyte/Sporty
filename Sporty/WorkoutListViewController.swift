import UIKit

class WorkoutListViewController: UIViewController {
    let workout: Workout
    
    let exercisesCard = UIView()
    
    let detailsLabel = UILabel()
    let exercisesStack = UIStackView()
    
    init(workout: Workout) {
        self.workout = workout
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemGroupedBackground
        view.addSubview(detailsLabel)
        view.addSubview(exercisesCard)
        title = workout.name
        
        detailsLabel.text = "\(workout.day) · \(workout.details)"
        detailsLabel.font = .systemFont(ofSize: 15)
        detailsLabel.textColor = .secondaryLabel
        
        exercisesCard.layer.cornerRadius = 20
        exercisesCard.backgroundColor = .secondarySystemGroupedBackground
        exercisesCard.addSubview(exercisesStack)
        
        exercisesStack.axis = .vertical
        exercisesStack.spacing = 14
        
        for exericse in workout.exercises {
            let name = UILabel()
            name.text = exericse
            name.font = .systemFont(ofSize: 17)
            
            exercisesStack.addArrangedSubview(name)
        }
        
        for item in [exercisesCard, detailsLabel, exercisesStack] {
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            detailsLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            detailsLabel.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            detailsLabel.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            
            exercisesStack.topAnchor.constraint(equalTo: exercisesCard.topAnchor, constant: 16),
            exercisesStack.leadingAnchor.constraint(equalTo: exercisesCard.leadingAnchor, constant: 20),
            exercisesStack.trailingAnchor.constraint(equalTo: exercisesCard.trailingAnchor, constant: -20),
            
            exercisesCard.topAnchor.constraint(equalTo: detailsLabel.bottomAnchor, constant: 16),
            exercisesCard.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            exercisesCard.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            exercisesCard.bottomAnchor.constraint(equalTo: exercisesStack.bottomAnchor, constant: 16)
        ])
    }
}
