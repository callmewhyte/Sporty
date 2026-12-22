import UIKit

class PastWorkoutRowView: UIView {
    let nameLabel = UILabel()
    let detailsLabel = UILabel()
    let line = UIView()
    
    init(workout: PastWorkout) {
        super.init(frame: .zero)
        
        nameLabel.text = workout.name
        nameLabel.font = .systemFont(ofSize: 15)
        
        detailsLabel.text = "\(workout.date) · \(String(workout.minutes)) мин"
        detailsLabel.font = .systemFont(ofSize: 13)
        detailsLabel.textColor = .secondaryLabel
        
        line.backgroundColor = .separator
        
        addSubview(nameLabel)
        addSubview(detailsLabel)
        addSubview(line)
        
        for item in [nameLabel, detailsLabel, line] {
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 44),
            
            line.heightAnchor.constraint(equalToConstant: 1),
            line.topAnchor.constraint(equalTo: topAnchor),
            line.leadingAnchor.constraint(equalTo: leadingAnchor),
            line.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            nameLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            nameLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            detailsLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            detailsLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
