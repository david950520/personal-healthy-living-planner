import UIKit

final class HealthViewController: UIViewController {
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()

    private let nameField = UITextField()
    private let birthDatePicker = UIDatePicker()
    private let sexControl = UISegmentedControl(items: ["女性", "男性"])

    private let heightSlider = UISlider()
    private let heightValueLabel = UILabel()
    private let weightSlider = UISlider()
    private let weightValueLabel = UILabel()
    private let sleepSlider = UISlider()
    private let sleepValueLabel = UILabel()
    private let sittingSlider = UISlider()
    private let sittingValueLabel = UILabel()
    private let stressSlider = UISlider()
    private let stressValueLabel = UILabel()

    private let stepGoalSwitch = UISwitch()
    private let sugaryDrinkSwitch = UISwitch()
    private let goalControl = UISegmentedControl(items: ["減脂", "維持", "增重"])

    private let waterStepper = UIStepper()
    private let waterValueLabel = UILabel()
    private let stepsStepper = UIStepper()
    private let stepsValueLabel = UILabel()
    private let exerciseStepper = UIStepper()
    private let exerciseValueLabel = UILabel()
    private let mealsStepper = UIStepper()
    private let mealsValueLabel = UILabel()
    private let produceStepper = UIStepper()
    private let produceValueLabel = UILabel()

    private let activityPullDownButton = UIButton(type: .system)
    private let dietPopUpButton = UIButton(type: .system)
    private let notesTextView = UITextView()
    private let resultLabel = UILabel()

    private var activityLevel: ActivityLevel = .light
    private var dietPreference: DietPreference = .balanced

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "個人健康生活計畫"
        navigationController?.navigationBar.prefersLargeTitles = true
        view.backgroundColor = .systemGroupedBackground

        configureScrollView()
        configureControls()
        buildInterface()
        updateDisplayedValues()
    }

    private func configureScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        contentStack.axis = .vertical
        contentStack.spacing = 16

        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 16),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -16),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -24)
        ])
    }

    private func configureControls() {
        nameField.placeholder = "姓名或暱稱（必填）"
        nameField.borderStyle = .roundedRect
        nameField.clearButtonMode = .whileEditing
        nameField.returnKeyType = .done
        nameField.addTarget(self, action: #selector(dismissKeyboard), for: .editingDidEndOnExit)

        birthDatePicker.datePickerMode = .date
        birthDatePicker.preferredDatePickerStyle = .compact
        birthDatePicker.maximumDate = Date()
        birthDatePicker.date = Calendar.current.date(byAdding: .year, value: -30, to: Date()) ?? Date()

        sexControl.selectedSegmentIndex = 0
        goalControl.selectedSegmentIndex = 1

        configureSlider(heightSlider, minimum: 120, maximum: 220, value: 165)
        configureSlider(weightSlider, minimum: 30, maximum: 200, value: 60)
        configureSlider(sleepSlider, minimum: 4, maximum: 12, value: 7)
        configureSlider(sittingSlider, minimum: 1, maximum: 16, value: 8)
        configureSlider(stressSlider, minimum: 1, maximum: 10, value: 5)

        stepGoalSwitch.isOn = true
        stepGoalSwitch.addTarget(self, action: #selector(stepGoalSwitchChanged), for: .valueChanged)
        sugaryDrinkSwitch.isOn = true

        configureStepper(waterStepper, minimum: 500, maximum: 5_000, step: 100, value: 2_000)
        configureStepper(stepsStepper, minimum: 2_000, maximum: 20_000, step: 500, value: 8_000)
        configureStepper(exerciseStepper, minimum: 0, maximum: 600, step: 15, value: 90)
        configureStepper(mealsStepper, minimum: 2, maximum: 6, step: 1, value: 3)
        configureStepper(produceStepper, minimum: 0, maximum: 12, step: 1, value: 4)

        configurePullDownMenu()
        configurePopUpMenu()

        notesTextView.font = .preferredFont(forTextStyle: .body)
        notesTextView.backgroundColor = .secondarySystemGroupedBackground
        notesTextView.layer.cornerRadius = 10
        notesTextView.layer.borderColor = UIColor.separator.cgColor
        notesTextView.layer.borderWidth = 0.5
        notesTextView.textContainerInset = UIEdgeInsets(top: 10, left: 8, bottom: 10, right: 8)
        notesTextView.heightAnchor.constraint(greaterThanOrEqualToConstant: 110).isActive = true

        resultLabel.numberOfLines = 0
        resultLabel.font = .preferredFont(forTextStyle: .body)
        resultLabel.textColor = .secondaryLabel
    }

    private func configureSlider(
        _ slider: UISlider,
        minimum: Float,
        maximum: Float,
        value: Float
    ) {
        slider.minimumValue = minimum
        slider.maximumValue = maximum
        slider.value = value
        slider.minimumTrackTintColor = .systemGreen
        slider.addTarget(self, action: #selector(sliderChanged), for: .valueChanged)
    }

    private func configureStepper(
        _ stepper: UIStepper,
        minimum: Double,
        maximum: Double,
        step: Double,
        value: Double
    ) {
        stepper.minimumValue = minimum
        stepper.maximumValue = maximum
        stepper.stepValue = step
        stepper.value = value
        stepper.addTarget(self, action: #selector(stepperChanged), for: .valueChanged)
    }

    private func configurePullDownMenu() {
        activityPullDownButton.configuration = .bordered()
        activityPullDownButton.contentHorizontalAlignment = .leading
        activityPullDownButton.showsMenuAsPrimaryAction = true

        activityPullDownButton.menu = UIMenu(
            title: "選擇平常活動量",
            children: ActivityLevel.allCases.map { level in
                UIAction(
                    title: level.title,
                    image: UIImage(systemName: level.icon),
                    state: level == activityLevel ? .on : .off
                ) { [weak self] _ in
                    self?.activityLevel = level
                    self?.configurePullDownMenu()
                }
            }
        )
        activityPullDownButton.setTitle("活動量：\(activityLevel.title)", for: .normal)
    }

    private func configurePopUpMenu() {
        dietPopUpButton.configuration = .bordered()
        dietPopUpButton.contentHorizontalAlignment = .leading
        dietPopUpButton.showsMenuAsPrimaryAction = true

        dietPopUpButton.menu = UIMenu(
            title: "選擇飲食偏好",
            children: DietPreference.allCases.map { diet in
                UIAction(
                    title: diet.title,
                    state: diet == dietPreference ? .on : .off
                ) { [weak self] _ in
                    self?.dietPreference = diet
                    self?.configurePopUpMenu()
                }
            }
        )
        dietPopUpButton.setTitle("飲食：\(dietPreference.title)", for: .normal)
    }

    private func buildInterface() {
        let introduction = UILabel()
        introduction.numberOfLines = 0
        introduction.textAlignment = .center
        introduction.font = .preferredFont(forTextStyle: .headline)
        introduction.text = "輸入生活習慣，產生 BMI、BMR、TDEE 與個人化建議。"
        contentStack.addArrangedSubview(introduction)

        contentStack.addArrangedSubview(makeCard(
            title: "基本資料",
            icon: "person.text.rectangle",
            views: [
                nameField,
                makeRow(title: "出生日期", control: birthDatePicker),
                makeRow(title: "公式使用的生理性別", control: sexControl)
            ]
        ))

        contentStack.addArrangedSubview(makeCard(
            title: "身體資料",
            icon: "figure.arms.open",
            views: [
                makeSliderBlock(title: "身高", valueLabel: heightValueLabel, slider: heightSlider),
                makeSliderBlock(title: "體重", valueLabel: weightValueLabel, slider: weightSlider)
            ]
        ))

        contentStack.addArrangedSubview(makeCard(
            title: "活動與休息",
            icon: "figure.run",
            views: [
                activityPullDownButton,
                makeSliderBlock(title: "每日睡眠", valueLabel: sleepValueLabel, slider: sleepSlider),
                makeStepperRow(title: "每日喝水", valueLabel: waterValueLabel, stepper: waterStepper),
                makeRow(title: "設定每日步數目標", control: stepGoalSwitch),
                makeStepperRow(title: "每日步數", valueLabel: stepsValueLabel, stepper: stepsStepper),
                makeStepperRow(title: "每週中等強度運動", valueLabel: exerciseValueLabel, stepper: exerciseStepper),
                makeSliderBlock(title: "每日久坐", valueLabel: sittingValueLabel, slider: sittingSlider),
                makeSliderBlock(title: "目前壓力程度", valueLabel: stressValueLabel, slider: stressSlider)
            ]
        ))

        let notesTitle = UILabel()
        notesTitle.font = .preferredFont(forTextStyle: .subheadline)
        notesTitle.textColor = .secondaryLabel
        notesTitle.text = "過敏、慢性疾病、受傷或其他注意事項"

        contentStack.addArrangedSubview(makeCard(
            title: "飲食與目標",
            icon: "fork.knife",
            views: [
                makeRow(title: "主要目標", control: goalControl),
                dietPopUpButton,
                makeStepperRow(title: "每日餐數", valueLabel: mealsValueLabel, stepper: mealsStepper),
                makeStepperRow(title: "每日蔬果", valueLabel: produceValueLabel, stepper: produceStepper),
                makeRow(title: "減少含糖飲料", control: sugaryDrinkSwitch),
                notesTitle,
                notesTextView
            ]
        ))

        let generateButton = UIButton(type: .system)
        var configuration = UIButton.Configuration.filled()
        configuration.title = "產生健康生活計畫"
        configuration.image = UIImage(systemName: "heart.text.clipboard.fill")
        configuration.imagePadding = 8
        configuration.baseBackgroundColor = .systemGreen
        configuration.cornerStyle = .large
        generateButton.configuration = configuration
        generateButton.addTarget(self, action: #selector(generatePlan), for: .touchUpInside)
        generateButton.heightAnchor.constraint(greaterThanOrEqualToConstant: 52).isActive = true
        contentStack.addArrangedSubview(generateButton)

        contentStack.addArrangedSubview(makeCard(
            title: "計畫結果",
            icon: "checkmark.seal.fill",
            views: [resultLabel]
        ))
    }

    private func makeCard(title: String, icon: String, views: [UIView]) -> UIView {
        let titleLabel = UILabel()
        titleLabel.font = .preferredFont(forTextStyle: .headline)
        titleLabel.text = title
        titleLabel.textColor = .label

        let iconView = UIImageView(image: UIImage(systemName: icon))
        iconView.tintColor = .systemGreen
        iconView.setContentHuggingPriority(.required, for: .horizontal)

        let header = UIStackView(arrangedSubviews: [iconView, titleLabel])
        header.axis = .horizontal
        header.spacing = 8

        let stack = UIStackView(arrangedSubviews: [header] + views)
        stack.axis = .vertical
        stack.spacing = 14
        stack.isLayoutMarginsRelativeArrangement = true
        stack.directionalLayoutMargins = NSDirectionalEdgeInsets(top: 16, leading: 16, bottom: 16, trailing: 16)
        stack.backgroundColor = .secondarySystemGroupedBackground
        stack.layer.cornerRadius = 18
        return stack
    }

    private func makeRow(title: String, control: UIView) -> UIView {
        let label = UILabel()
        label.text = title
        label.font = .preferredFont(forTextStyle: .body)
        label.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)

        let row = UIStackView(arrangedSubviews: [label, control])
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 12
        return row
    }

    private func makeSliderBlock(
        title: String,
        valueLabel: UILabel,
        slider: UISlider
    ) -> UIView {
        valueLabel.font = .preferredFont(forTextStyle: .subheadline)
        valueLabel.textColor = .secondaryLabel
        valueLabel.textAlignment = .right
        valueLabel.setContentHuggingPriority(.required, for: .horizontal)

        let header = UIStackView(arrangedSubviews: [makeTextLabel(title), valueLabel])
        header.axis = .horizontal

        let stack = UIStackView(arrangedSubviews: [header, slider])
        stack.axis = .vertical
        stack.spacing = 6
        return stack
    }

    private func makeStepperRow(
        title: String,
        valueLabel: UILabel,
        stepper: UIStepper
    ) -> UIView {
        valueLabel.font = .preferredFont(forTextStyle: .subheadline)
        valueLabel.textColor = .secondaryLabel
        valueLabel.textAlignment = .right

        let spacer = UIView()
        let row = UIStackView(arrangedSubviews: [makeTextLabel(title), spacer, valueLabel, stepper])
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 10
        return row
    }

    private func makeTextLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: .body)
        return label
    }

    @objc private func sliderChanged() {
        updateDisplayedValues()
    }

    @objc private func stepperChanged() {
        updateDisplayedValues()
    }

    @objc private func stepGoalSwitchChanged() {
        stepsStepper.isEnabled = stepGoalSwitch.isOn
        stepsValueLabel.alpha = stepGoalSwitch.isOn ? 1 : 0.4
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    private func updateDisplayedValues() {
        heightValueLabel.text = "\(Int(heightSlider.value.rounded())) cm"
        weightValueLabel.text = String(format: "%.1f kg", weightSlider.value)
        sleepValueLabel.text = String(format: "%.1f 小時", sleepSlider.value)
        sittingValueLabel.text = String(format: "%.1f 小時", sittingSlider.value)
        stressValueLabel.text = "\(Int(stressSlider.value.rounded())) / 10"

        waterValueLabel.text = "\(Int(waterStepper.value)) cc"
        stepsValueLabel.text = "\(Int(stepsStepper.value)) 步"
        exerciseValueLabel.text = "\(Int(exerciseStepper.value)) 分鐘"
        mealsValueLabel.text = "\(Int(mealsStepper.value)) 餐"
        produceValueLabel.text = "\(Int(produceStepper.value)) 份"
    }

    @objc private func generatePlan() {
        view.endEditing(true)

        guard let name = nameField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !name.isEmpty else {
            presentAlert(title: "資料尚未完成", message: "請先輸入姓名或暱稱。")
            return
        }

        let age = Calendar.current.dateComponents(
            [.year],
            from: birthDatePicker.date,
            to: Date()
        ).year ?? 0

        guard age >= 20 else {
            presentAlert(
                title: "不適用成人公式",
                message: "目前的 BMI 分類與熱量公式僅適用於 20 歲以上成人。"
            )
            return
        }

        let input = HealthInput(
            name: name,
            age: age,
            isMale: sexControl.selectedSegmentIndex == 1,
            height: Double(heightSlider.value),
            weight: Double(weightSlider.value),
            activityLevel: activityLevel,
            sleepHours: Double(sleepSlider.value),
            waterMilliliters: Int(waterStepper.value),
            usesStepGoal: stepGoalSwitch.isOn,
            stepGoal: Int(stepsStepper.value),
            weeklyExerciseMinutes: Int(exerciseStepper.value),
            sittingHours: Double(sittingSlider.value),
            stressLevel: Int(stressSlider.value.rounded()),
            goalIndex: goalControl.selectedSegmentIndex,
            diet: dietPreference,
            mealsPerDay: Int(mealsStepper.value),
            produceServings: Int(produceStepper.value),
            avoidsSugaryDrinks: sugaryDrinkSwitch.isOn,
            notes: notesTextView.text.trimmingCharacters(in: .whitespacesAndNewlines)
        )

        let result = HealthCalculator.calculate(input)
        resultLabel.text = result.fullText

        presentAlert(
            title: "健康計畫已產生",
            message: "\(name)，你的生活分數是 \(result.lifestyleScore) 分。完整指標與建議已顯示在頁面底部。"
        )
    }

    private func presentAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "了解", style: .default))
        present(alert, animated: true)
    }
}

private enum ActivityLevel: CaseIterable {
    case sedentary
    case light
    case moderate
    case active

    var title: String {
        switch self {
        case .sedentary: "久坐，較少運動"
        case .light: "每週輕度活動 1–3 天"
        case .moderate: "每週運動 3–5 天"
        case .active: "每週高強度活動 6–7 天"
        }
    }

    var icon: String {
        switch self {
        case .sedentary: "chair.fill"
        case .light: "figure.walk"
        case .moderate: "figure.run"
        case .active: "figure.highintensity.intervaltraining"
        }
    }

    var multiplier: Double {
        switch self {
        case .sedentary: 1.2
        case .light: 1.375
        case .moderate: 1.55
        case .active: 1.725
        }
    }
}

private enum DietPreference: CaseIterable {
    case balanced
    case vegetarian
    case highProtein
    case lowSodium

    var title: String {
        switch self {
        case .balanced: "均衡飲食"
        case .vegetarian: "蔬食"
        case .highProtein: "高蛋白"
        case .lowSodium: "低鈉"
        }
    }

    var advice: String {
        switch self {
        case .balanced: "每餐包含蔬菜、全穀類與優質蛋白質。"
        case .vegetarian: "留意蛋白質、鐵與維生素 B12 的來源。"
        case .highProtein: "將蛋白質平均分配到各餐，並搭配蔬菜與全穀類。"
        case .lowSodium: "減少加工食品與醬料，優先選擇原型食物。"
        }
    }
}

private struct HealthInput {
    let name: String
    let age: Int
    let isMale: Bool
    let height: Double
    let weight: Double
    let activityLevel: ActivityLevel
    let sleepHours: Double
    let waterMilliliters: Int
    let usesStepGoal: Bool
    let stepGoal: Int
    let weeklyExerciseMinutes: Int
    let sittingHours: Double
    let stressLevel: Int
    let goalIndex: Int
    let diet: DietPreference
    let mealsPerDay: Int
    let produceServings: Int
    let avoidsSugaryDrinks: Bool
    let notes: String
}

private struct HealthResult {
    let fullText: String
    let lifestyleScore: Int
}

private enum HealthCalculator {
    static func calculate(_ input: HealthInput) -> HealthResult {
        let heightMeters = input.height / 100
        let bmi = input.weight / (heightMeters * heightMeters)
        let bmrConstant = input.isMale ? 5.0 : -161.0
        let bmr = 10 * input.weight + 6.25 * input.height - 5 * Double(input.age) + bmrConstant
        let tdee = bmr * input.activityLevel.multiplier
        let calorieAdjustment = input.goalIndex == 0 ? -300.0 : input.goalIndex == 2 ? 300.0 : 0
        let targetCalories = max(1_200, tdee + calorieAdjustment)
        let lowerWeight = 18.5 * heightMeters * heightMeters
        let upperWeight = 24.9 * heightMeters * heightMeters
        let activityProgress = min(100, Int(Double(input.weeklyExerciseMinutes) / 150 * 100))
        let lifestyleScore = score(input)

        var recommendations = [
            "• 每週活動目標完成 \(activityProgress)%。",
            "• 每週安排至少 2 天肌力活動，並保留恢復日。",
            "• 每日飲水 \(input.waterMilliliters) cc，分散在起床、用餐與活動前後。",
            "• 每坐 50–60 分鐘，起身活動 3–5 分鐘。",
            "• \(input.diet.advice)"
        ]

        if input.sleepHours < 7 {
            recommendations.append("• 睡眠低於成人一般建議，先固定上床與起床時間。")
        }
        if input.weeklyExerciseMinutes < 150 {
            recommendations.append("• 每週運動尚差 \(150 - input.weeklyExerciseMinutes) 分鐘，可拆成短時間完成。")
        }
        if input.stressLevel >= 7 {
            recommendations.append("• 自評壓力較高，安排短暫休息或與可信任的人談談。")
        }
        if input.produceServings < 5 {
            recommendations.append("• 可從每餐增加一份蔬菜或水果開始。")
        }
        if input.usesStepGoal {
            recommendations.append("• 逐步朝每日 \(input.stepGoal) 步前進，依體力調整。")
        }
        if input.avoidsSugaryDrinks {
            recommendations.append("• 以白開水或無糖飲品取代含糖飲料。")
        }
        if !input.notes.isEmpty {
            recommendations.append("• 特別注意：\(input.notes)")
        }

        let text = """
        \(input.name) 的健康指標

        BMI：\(bmi.formatted(.number.precision(.fractionLength(1))))（\(bmiCategory(bmi))）
        BMR 基礎代謝：\(Int(bmr)) kcal
        TDEE 每日消耗：\(Int(tdee)) kcal
        目標熱量：\(Int(targetCalories)) kcal
        BMI 對應體重參考：\(Int(lowerWeight.rounded()))–\(Int(upperWeight.rounded())) kg
        睡眠：\(input.sleepHours.formatted(.number.precision(.fractionLength(1)))) 小時
        生活分數：\(lifestyleScore) / 100

        個人化建議
        \(recommendations.joined(separator: "\n"))

        BMI、熱量、體重範圍與生活分數僅供一般自我管理參考，不是醫療診斷。
        """

        return HealthResult(fullText: text, lifestyleScore: lifestyleScore)
    }

    private static func bmiCategory(_ bmi: Double) -> String {
        switch bmi {
        case ..<18.5: "體重過輕"
        case 18.5..<25: "健康體重範圍"
        case 25..<30: "過重"
        default: "肥胖範圍"
        }
    }

    private static func score(_ input: HealthInput) -> Int {
        var value = 0
        value += min(25, Int(Double(input.weeklyExerciseMinutes) / 150 * 25))
        value += input.sleepHours >= 7 && input.sleepHours <= 9 ? 25 : 12
        value += min(20, input.produceServings * 4)
        value += input.sittingHours <= 8 ? 15 : max(0, 15 - Int(input.sittingHours - 8) * 3)
        value += input.stressLevel <= 5 ? 15 : max(0, 15 - (input.stressLevel - 5) * 3)
        return min(100, max(0, value))
    }
}
