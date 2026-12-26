import UIKit

class StartedExerciseCell: UITableViewCell {
    let exerciseNameLabel = UILabel()
    let countLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        exerciseNameLabel.font = .systemFont(ofSize: 17)
        
        countLabel.font = .systemFont(ofSize: 15)
        countLabel.textColor = .secondaryLabel
        
        contentView.addSubview(exerciseNameLabel)
        contentView.addSubview(countLabel)
        
        for item in [exerciseNameLabel, countLabel] { item.translatesAutoresizingMaskIntoConstraints = false }
        
        NSLayoutConstraint.activate([
            exerciseNameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 14),
            exerciseNameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            exerciseNameLabel.centerYAnchor.constraint(equalTo: countLabel.centerYAnchor),
            
            countLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            exerciseNameLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -14),
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func show(_ exerciseName: String, _ count: Int) {
        exerciseNameLabel.text = exerciseName
        countLabel.textColor = count == 4 ? .systemGreen : .secondaryLabel
        countLabel.text = "\(count) из 4"
    }
}
