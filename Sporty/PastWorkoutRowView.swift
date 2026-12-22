import UIKit

class PastWorkoutRowView: UIView {
    let nameLabel = UILabel()
    let dateLabel = UILabel()
    let timeLabel = UILabel()
    
    init(workout: PastWorkout) {
        super.init(frame: .zero)
        
        nameLabel.text = workout.name
        nameLabel.font = .systemFont(ofSize: 15)
        
//        dateLabel.text = workout.date
//        timeLabel.text = String(workout.minutes)
        
        addSubview(nameLabel)
        addSubview(dateLabel)
        addSubview(timeLabel)
        
        for item in [nameLabel, dateLabel, timeLabel] {
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 44),
            
            nameLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            nameLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
