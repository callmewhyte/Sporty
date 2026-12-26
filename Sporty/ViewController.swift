import UIKit

class ViewController: UIViewController {
    let screenScroll = UIScrollView()
    
    let cards = UIStackView()
    let todayCard = UIView()
    let myWorkoutsCard = UIView()
    let recentCard = UIView()
    
    let dayDateLabel = UILabel()
    let exerciseNameLabel = UILabel()
    let countAndTimeLabel = UILabel()
    let startExerciseButton = UIButton()
    let listExerciseButton = UIButton()
    
    let myWorkoutsLabel = UILabel()
    let workoutsStack = UIStackView()
    let workoutsScroll = UIScrollView()
    let allWorkoutsButton = UIButton()
    
    let recentLabel = UILabel()
    let recentEmptyLabel = UILabel()
    let recentWorkoutsStack = UIStackView()
    
    let workouts = [
        Workout(
            name: "Грудь и трицепс", day: "Чт",
            details: "6 упр. · ~45 мин",
            color: .systemBlue,
            exercises: [
                "Жим лёжа", "Жим гантелей под углом",
                "Разводка гантелей", "Отжимания на брусьях",
                "Разгибание рук на блоке", "Французский жим"
            ]),
        Workout(
            name: "Плечи и пресс", day: "Сб",
            details: "5 упр. · ~40 мин",
            color: .systemOrange,
            exercises: [
                "Жим гантелей сидя", "Махи в стороны",
                "Тяга к подбородку", "Скручивания", "Планка"
            ]),
        Workout(
            name: "Ноги", day: "Пн",
            details: "5 упр. · ~50 мин",
            color: .systemGreen,
            exercises: [
                "Приседания", "Жим ногами",
                "Румынская тяга", "Сгибание ног",
                "Подъём на носки"
            ]),
        Workout(
            name: "Спина и бицепс", day: "Вт",
            details: "5 упр. · ~50 мин",
            color: .systemPurple,
            exercises: [
                "Подтягивания", "Тяга штанги в наклоне",
                "Тяга блока к поясу", "Молотки",
                "Подъём штанги на бицепс"
            ])
    ]
    
    let pastWorkouts: [PastWorkout] = [
        PastWorkout(name: "Спина и бицепс",
                    date: "вт, 15 дек", minutes: 52),
        PastWorkout(name: "Ноги",
                    date: "пн, 14 дек", minutes: 61),
        PastWorkout(name: "Плечи и пресс",
                    date: "сб, 12 дек", minutes: 38),
        PastWorkout(name: "Спина и бицепс",
                    date: "вт, 17 дек", minutes: 50)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemGroupedBackground
        title = "Тренировки"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "person"),
            style: .plain,
            target: self,
            action: #selector(profileTapped))
        
        view.addSubview(screenScroll)
        screenScroll.addSubview(cards)
        screenScroll.alwaysBounceVertical = true
        
        cards.axis = .vertical
        cards.spacing = 16
        cards.addArrangedSubview(todayCard)
        cards.addArrangedSubview(myWorkoutsCard)
        cards.addArrangedSubview(recentCard)
        
        setupTodayCard()
        setupWorkoutsCard()
        setupRecentCard()
                
        for item in [screenScroll, cards] {
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        
        let safe = view.safeAreaLayoutGuide
        let content = screenScroll.contentLayoutGuide
        let frame = screenScroll.frameLayoutGuide
        
        NSLayoutConstraint.activate([
            screenScroll.topAnchor.constraint(equalTo: view.topAnchor),
            screenScroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            screenScroll.leadingAnchor.constraint(equalTo: safe.leadingAnchor),
            screenScroll.trailingAnchor.constraint(equalTo: safe.trailingAnchor),
            
            cards.topAnchor.constraint(equalTo: content.topAnchor, constant: 16),
            cards.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 20),
            cards.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -20),
            cards.bottomAnchor.constraint(equalTo: content.bottomAnchor, constant: -16),
            cards.widthAnchor.constraint(equalTo: frame.widthAnchor, constant: -40)
        ])
    }
    
    @objc func startTapped() {
        let screen = StartedWorkoutViewController(workout: workouts[0])
        navigationController?.pushViewController(screen, animated: true)
    }
    
    @objc func profileTapped() {
        let screen = ProfileViewController()
        navigationController?.pushViewController(screen, animated: true)
    }
    
    @objc func listTapped() {
        let screen = WorkoutListViewController(workout: workouts[0])
        navigationController?.pushViewController(screen, animated: true)
    }
    
    @objc func allButtonTapped() {
        let screen = MyWorkoutsViewController(workouts: workouts)
        navigationController?.pushViewController(screen, animated: true)
    }
    
    func setupTodayCard() {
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
        
        for item in [dayDateLabel, exerciseNameLabel, countAndTimeLabel, startExerciseButton, listExerciseButton, todayCard] {
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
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
            
            todayCard.bottomAnchor.constraint(equalTo: startExerciseButton.bottomAnchor, constant: 16)
        ])
        
        startExerciseButton.addTarget(self, action: #selector(startTapped), for: .touchUpInside)
        listExerciseButton.addTarget(self, action: #selector(listTapped), for: .touchUpInside)
    }
    
    func setupWorkoutsCard() {
        myWorkoutsCard.backgroundColor = .secondarySystemGroupedBackground
        myWorkoutsCard.layer.cornerRadius = 20
        myWorkoutsCard.clipsToBounds = true
        
        myWorkoutsCard.addSubview(myWorkoutsLabel)
        myWorkoutsCard.addSubview(allWorkoutsButton)
        myWorkoutsCard.addSubview(workoutsScroll)
        
        myWorkoutsLabel.text = "Мои тренировки"
        myWorkoutsLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        
        workoutsScroll.addSubview(workoutsStack)
        workoutsScroll.showsHorizontalScrollIndicator = false
        
        allWorkoutsButton.setTitle("Все", for: .normal)
        allWorkoutsButton.setTitleColor(.systemIndigo, for: .normal)
        allWorkoutsButton.addTarget(self, action: #selector(allButtonTapped), for: .touchUpInside)
        
        workoutsStack.axis = .horizontal
        workoutsStack.spacing = 10
        
        for workout in workouts {
            workoutsStack.addArrangedSubview(makeWorkoutTile(workout))
        }
        
        for item in [myWorkoutsCard, myWorkoutsLabel, allWorkoutsButton, workoutsScroll, workoutsStack] {
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            myWorkoutsLabel.topAnchor.constraint(equalTo: myWorkoutsCard.topAnchor, constant: 16),
            myWorkoutsLabel.leadingAnchor.constraint(equalTo: myWorkoutsCard.leadingAnchor, constant: 20),
            
            allWorkoutsButton.trailingAnchor.constraint(equalTo: myWorkoutsCard.trailingAnchor, constant: -20),
            allWorkoutsButton.centerYAnchor.constraint(equalTo: myWorkoutsLabel.centerYAnchor),

            workoutsScroll.topAnchor.constraint(equalTo: myWorkoutsLabel.bottomAnchor, constant: 12),
            workoutsScroll.leadingAnchor.constraint(equalTo: myWorkoutsCard.leadingAnchor),
            workoutsScroll.trailingAnchor.constraint(equalTo: myWorkoutsCard.trailingAnchor),
            workoutsScroll.heightAnchor.constraint(equalTo: workoutsStack.heightAnchor),

            workoutsStack.topAnchor.constraint(equalTo: workoutsScroll.contentLayoutGuide.topAnchor),
            workoutsStack.leadingAnchor.constraint(equalTo: workoutsScroll.contentLayoutGuide.leadingAnchor, constant: 20),
            workoutsStack.trailingAnchor.constraint(equalTo: workoutsScroll.contentLayoutGuide.trailingAnchor, constant: -20),
            workoutsStack.bottomAnchor.constraint(equalTo: workoutsScroll.contentLayoutGuide.bottomAnchor),

            myWorkoutsCard.bottomAnchor.constraint(equalTo: workoutsScroll.bottomAnchor, constant: 16),
        ])
    }
    
    func setupRecentCard() {
        recentLabel.text = "Недавно"
        recentLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        
        recentEmptyLabel.text = "Здесь появятся прошлые тренировки"
        recentEmptyLabel.font = .systemFont(ofSize: 15)
        recentEmptyLabel.textColor = .secondaryLabel
        recentEmptyLabel.isHidden = !pastWorkouts.isEmpty
        
        recentCard.backgroundColor = .secondarySystemGroupedBackground
        recentCard.layer.cornerRadius = 20
        
        recentWorkoutsStack.axis = .vertical
        
        recentWorkoutsStack.addArrangedSubview(recentEmptyLabel)
        
        for workout in pastWorkouts {
            let row = PastWorkoutRowView(workout: workout)
            recentWorkoutsStack.addArrangedSubview(row)
        }
        
        recentCard.addSubview(recentLabel)
        recentCard.addSubview(recentWorkoutsStack)
        
        for item in [recentCard, recentLabel, recentWorkoutsStack] {
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            recentLabel.topAnchor.constraint(equalTo: recentCard.topAnchor, constant: 16),
            recentLabel.leadingAnchor.constraint(equalTo: recentCard.leadingAnchor, constant: 20),
            
            recentWorkoutsStack.topAnchor.constraint(equalTo: recentLabel.bottomAnchor, constant: 8),
            recentWorkoutsStack.leadingAnchor.constraint(equalTo: recentCard.leadingAnchor, constant: 20),
            recentWorkoutsStack.trailingAnchor.constraint(equalTo: recentCard.trailingAnchor, constant: -20),
            
            recentCard.bottomAnchor.constraint(equalTo: recentWorkoutsStack.bottomAnchor, constant: 16)
        ])
    }
    
    func makeWorkoutTile(_ workout: Workout) -> UIView {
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

#Preview {
    UINavigationController(rootViewController: ViewController())
}
