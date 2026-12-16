import UIKit

class ViewController: UIViewController {
    let todayCard = UIView()
    let dayDateLabel = UILabel()
    let exerciseNameLabel = UILabel()
    let countAndTimeLabel = UILabel()
    let startExerciseButton = UIButton()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        title = "Тренировки"
        navigationController?.navigationBar.prefersLargeTitles = true
        
        dayDateLabel.text = "Сегодня · четверг"
        dayDateLabel.font = .systemFont(ofSize: 13)
        dayDateLabel.textColor = .secondaryLabel
        
        exerciseNameLabel.text = "Грудь и трицепс"
        exerciseNameLabel.font = .systemFont(ofSize: 28, weight: .bold)
        
        countAndTimeLabel.text = "6 упражнений · ~45 мин"
        countAndTimeLabel.font = .systemFont(ofSize: 15)
        countAndTimeLabel.textColor = .secondaryLabel
        
        startExerciseButton.backgroundColor = .systemIndigo
        startExerciseButton.setTitle("Начать тренировку", for: .normal)
        startExerciseButton.setTitleColor(.white, for: .normal)
        startExerciseButton.layer.cornerRadius = 14
        
        todayCard.backgroundColor = .secondarySystemGroupedBackground
        todayCard.layer.cornerRadius = 20
        
        view.addSubview(todayCard)
        todayCard.addSubview(dayDateLabel)
        todayCard.addSubview(exerciseNameLabel)
        todayCard.addSubview(countAndTimeLabel)
        todayCard.addSubview(startExerciseButton)
        
        for item in [todayCard, dayDateLabel, exerciseNameLabel, countAndTimeLabel, startExerciseButton] {
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            todayCard.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            todayCard.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            todayCard.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            dayDateLabel.topAnchor.constraint(equalTo: todayCard.topAnchor, constant: 20),
            dayDateLabel.leadingAnchor.constraint(equalTo: todayCard.leadingAnchor, constant: 20),

            exerciseNameLabel.topAnchor.constraint(equalTo: dayDateLabel.bottomAnchor, constant: 4),
            exerciseNameLabel.leadingAnchor.constraint(equalTo: todayCard.leadingAnchor, constant: 20),
            
            countAndTimeLabel.topAnchor.constraint(equalTo: exerciseNameLabel.bottomAnchor, constant: 4),
            countAndTimeLabel.leadingAnchor.constraint(equalTo: todayCard.leadingAnchor, constant: 20),
            
            startExerciseButton.topAnchor.constraint(equalTo: countAndTimeLabel.bottomAnchor, constant: 16),
            startExerciseButton.leadingAnchor.constraint(equalTo: todayCard.leadingAnchor, constant: 20),
            startExerciseButton.trailingAnchor.constraint(equalTo: todayCard.trailingAnchor, constant: -20),
            startExerciseButton.heightAnchor.constraint(equalToConstant: 50),
            
            todayCard.bottomAnchor.constraint(equalTo: startExerciseButton.bottomAnchor, constant: 20)
        ])
        
        startExerciseButton.addTarget(self, action: #selector(startTapped), for: .touchUpInside)
    }
    
    @objc func startTapped() {
        print("Старт: Грудь и трицепс")
    }

}

