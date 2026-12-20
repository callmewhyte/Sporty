import UIKit

class ViewController: UIViewController {
    let todayCard = UIView()
    let dayDateLabel = UILabel()
    let exerciseNameLabel = UILabel()
    let countAndTimeLabel = UILabel()
    let startExerciseButton = UIButton()
    let listExerciseButton = UIButton()
    
    
    let myWorkoutsCard = UIView()
    let myWorkoutsLabel = UILabel()
    let workoutsStack = UIStackView()
    let workoutsScroll = UIScrollView()
    
    
    let workouts = [
        Workout(
            name: "Грудь и трицепс", day: "Чт",
            details: "6 упр. · ~45 мин", color: .systemBlue),
        Workout(
            name: "Плечи и пресс", day: "Сб",
            details: "5 упр. · ~40 мин", color: .systemOrange),
        Workout(
            name: "Ноги", day: "Пн",
            details: "5 упр. · ~50 мин", color: .systemGreen),
        Workout(
            name: "Спина и бицепс", day: "Вт",
            details: "5 упр. · ~50 мин", color: .systemPurple)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemGroupedBackground
        title = "Тренировки"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "C",
            style: .plain,
            target: self,
            action: #selector(profileTapped))
        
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
        
        listExerciseButton.backgroundColor = .tertiarySystemFill
        listExerciseButton.tintColor = .label
        listExerciseButton.setImage(UIImage(systemName: "list.bullet"), for: .normal)
        listExerciseButton.layer.cornerRadius = 14
        
        todayCard.backgroundColor = .secondarySystemGroupedBackground
        todayCard.layer.cornerRadius = 20
        
        todayCard.addSubview(dayDateLabel)
        todayCard.addSubview(exerciseNameLabel)
        todayCard.addSubview(countAndTimeLabel)
        todayCard.addSubview(startExerciseButton)
        todayCard.addSubview(listExerciseButton)
        
        for item in [todayCard, dayDateLabel, exerciseNameLabel, countAndTimeLabel, startExerciseButton, listExerciseButton, myWorkoutsCard, myWorkoutsLabel, workoutsStack, workoutsScroll] {
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        
        myWorkoutsCard.backgroundColor = .secondarySystemGroupedBackground
        myWorkoutsCard.layer.cornerRadius = 20
        myWorkoutsCard.clipsToBounds = true
        
        myWorkoutsCard.addSubview(myWorkoutsLabel)
        myWorkoutsCard.addSubview(workoutsScroll)
        
        myWorkoutsLabel.text = "Мои тренировки"
        myWorkoutsLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        
        workoutsScroll.addSubview(workoutsStack)
        workoutsScroll.showsHorizontalScrollIndicator = false
        
        workoutsStack.axis = .horizontal
        workoutsStack.spacing = 10
        for workout in workouts {
            workoutsStack.addArrangedSubview(makeWorkoutCard(workout))
        }
        
        view.addSubview(todayCard)
        view.addSubview(myWorkoutsCard)
        
        NSLayoutConstraint.activate([
            todayCard.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            todayCard.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            todayCard.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            
            dayDateLabel.topAnchor.constraint(equalTo: todayCard.topAnchor, constant: 20),
            dayDateLabel.leadingAnchor.constraint(equalTo: todayCard.leadingAnchor, constant: 20),
            
            exerciseNameLabel.topAnchor.constraint(equalTo: dayDateLabel.bottomAnchor, constant: 4),
            exerciseNameLabel.leadingAnchor.constraint(equalTo: todayCard.leadingAnchor, constant: 20),
            
            countAndTimeLabel.topAnchor.constraint(equalTo: exerciseNameLabel.bottomAnchor, constant: 4),
            countAndTimeLabel.leadingAnchor.constraint(equalTo: todayCard.leadingAnchor, constant: 20),
            
            startExerciseButton.topAnchor.constraint(equalTo: countAndTimeLabel.bottomAnchor, constant: 16),
            startExerciseButton.leadingAnchor.constraint(equalTo: todayCard.leadingAnchor, constant: 20),
            startExerciseButton.heightAnchor.constraint(equalToConstant: 50),
            
            listExerciseButton.topAnchor.constraint(equalTo: countAndTimeLabel.bottomAnchor, constant: 16),
            listExerciseButton.leadingAnchor.constraint(equalTo: startExerciseButton.trailingAnchor, constant: 8),
            listExerciseButton.trailingAnchor.constraint(equalTo: todayCard.trailingAnchor, constant: -20),
            listExerciseButton.heightAnchor.constraint(equalToConstant: 50),
            listExerciseButton.widthAnchor.constraint(equalToConstant: 50),
            
            todayCard.bottomAnchor.constraint(equalTo: startExerciseButton.bottomAnchor, constant: 20),
            
            myWorkoutsCard.topAnchor.constraint(equalTo: todayCard.bottomAnchor, constant: 16),
            myWorkoutsCard.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            myWorkoutsCard.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            
            myWorkoutsLabel.topAnchor.constraint(equalTo: myWorkoutsCard.topAnchor, constant: 16),
            myWorkoutsLabel.leadingAnchor.constraint(equalTo: myWorkoutsCard.leadingAnchor, constant: 16),
            
            workoutsScroll.topAnchor.constraint(equalTo: myWorkoutsLabel.bottomAnchor, constant: 12),
            workoutsScroll.leadingAnchor.constraint(equalTo: myWorkoutsCard.leadingAnchor),
            workoutsScroll.trailingAnchor.constraint(equalTo: myWorkoutsCard.trailingAnchor),
            workoutsScroll.heightAnchor.constraint(equalTo: workoutsStack.heightAnchor),
            
            workoutsStack.topAnchor.constraint(equalTo: workoutsScroll.contentLayoutGuide.topAnchor),
            workoutsStack.leadingAnchor.constraint(equalTo: workoutsScroll.contentLayoutGuide.leadingAnchor, constant: 16),
            workoutsStack.trailingAnchor.constraint(equalTo: workoutsScroll.contentLayoutGuide.trailingAnchor, constant: -16),
            workoutsStack.bottomAnchor.constraint(equalTo: workoutsScroll.contentLayoutGuide.bottomAnchor),
            
            
            myWorkoutsCard.bottomAnchor.constraint(equalTo: workoutsScroll.bottomAnchor, constant: 16),
        ])
        
        startExerciseButton.addTarget(self, action: #selector(startTapped), for: .touchUpInside)
        listExerciseButton.addTarget(self, action: #selector(listTapped), for: .touchUpInside)
    }
    
    @objc func startTapped() {
        print("Старт: Грудь и трицепс")
    }
    
    @objc func profileTapped() {
        print("Профиль")
    }
    
    @objc func listTapped() {
        print("Состав: Грудь и трицепс")
    }
    
    func makeWorkoutCard(_ workout: Workout) -> UIView {
        let card = UIView()
        card.backgroundColor = workout.color.withAlphaComponent(0.15)
        card.layer.cornerRadius = 20
        
        let weekDay = UILabel()
        weekDay.text = workout.day
        weekDay.font = .systemFont(ofSize: 12, weight: .bold)
        weekDay.textColor = workout.color
        weekDay.translatesAutoresizingMaskIntoConstraints = false
        
        let name = UILabel()
        name.text = workout.name
        name.font = .systemFont(ofSize: 17, weight: .bold)
        name.numberOfLines = 0
        
        let details = UILabel()
        details.text = workout.details
        details.font = .systemFont(ofSize: 12)
        details.textColor = .secondaryLabel
        
        let column = UIStackView()
        column.axis = .vertical
        column.spacing = 4
        
        column.addArrangedSubview(name)
        column.addArrangedSubview(details)
        column.translatesAutoresizingMaskIntoConstraints = false
        
        card.addSubview(column)
        card.addSubview(weekDay)
        
        NSLayoutConstraint.activate([
            card.widthAnchor.constraint(equalToConstant: 140),
            card.heightAnchor.constraint(equalToConstant: 150),
            
            weekDay.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            weekDay.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            
            column.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -14),
            column.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            column.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),
        ])
        return card
    }
    
}

