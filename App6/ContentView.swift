import SwiftUI
import PhotosUI

struct ContentView: View {
    @State private var name = ""
    @State private var birthDate = Calendar.current.date(byAdding: .year, value: -30, to: Date()) ?? Date()
    @State private var biologicalSex = BiologicalSex.female
    @State private var height = 165.0
    @State private var weight = 60.0

    @State private var activityLevel = ActivityLevel.light
    @State private var sleepHours = 7.0
    @State private var waterAmount = 2_000
    @State private var usesStepGoal = true
    @State private var dailySteps = 8_000
    @State private var exerciseMinutes = 90
    @State private var sittingHours = 8.0
    @State private var stressLevel = 5.0
    @State private var exerciseDates: Set<DateComponents> = []

    @State private var healthGoal = HealthGoal.maintain
    @State private var dietPreference = DietPreference.balanced
    @State private var mealsPerDay = 3
    @State private var produceServings = 4
    @State private var avoidsSugaryDrinks = true
    @State private var notes = ""

    @State private var selectedPhoto: PhotosPickerItem?
    @State private var profileImage: Image?
    @State private var accentColor = Color.green

    @State private var result: HealthResult?
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var isShowingAlert = false

    var body: some View {
        NavigationStack {
            Form {
                ProfileSection(
                    name: $name,
                    birthDate: $birthDate,
                    biologicalSex: $biologicalSex,
                    selectedPhoto: $selectedPhoto,
                    profileImage: profileImage
                )

                BodyDataSection(
                    height: $height,
                    weight: $weight
                )

                LifestyleSection(
                    activityLevel: $activityLevel,
                    sleepHours: $sleepHours,
                    waterAmount: $waterAmount,
                    usesStepGoal: $usesStepGoal,
                    dailySteps: $dailySteps,
                    exerciseMinutes: $exerciseMinutes,
                    sittingHours: $sittingHours,
                    stressLevel: $stressLevel,
                    exerciseDates: $exerciseDates
                )

                NutritionSection(
                    healthGoal: $healthGoal,
                    dietPreference: $dietPreference,
                    mealsPerDay: $mealsPerDay,
                    produceServings: $produceServings,
                    avoidsSugaryDrinks: $avoidsSugaryDrinks,
                    notes: $notes
                )

                AppearanceSection(accentColor: $accentColor)

                Button {
                    generatePlan()
                } label: {
                    Label("產生健康生活計畫", systemImage: "heart.text.clipboard.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(accentColor)

                if let result {
                    HealthResultSection(
                        result: result,
                        accentColor: accentColor,
                        clearResult: {
                            self.result = nil
                        }
                    )
                }
            }
            .navigationTitle("個人健康生活計畫")
            .task(id: selectedPhoto) {
                await loadSelectedPhoto()
            }
            .alert(alertTitle, isPresented: $isShowingAlert) {
                Button("了解", role: .cancel) {}
            } message: {
                Text(alertMessage)
            }
        }
    }

    private func generatePlan() {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedName.isEmpty else {
            showAlert(title: "資料尚未完成", message: "請先輸入姓名或暱稱。")
            return
        }

        let age = Calendar.current.dateComponents(
            [.year],
            from: birthDate,
            to: Date()
        ).year ?? 0

        guard age >= 20 else {
            showAlert(
                title: "不適用成人公式",
                message: "目前的 BMI 分類與熱量公式僅適用於 20 歲以上成人。"
            )
            return
        }

        let input = HealthInput(
            name: trimmedName,
            age: age,
            biologicalSex: biologicalSex,
            height: height,
            weight: weight,
            activityLevel: activityLevel,
            sleepHours: sleepHours,
            waterAmount: waterAmount,
            usesStepGoal: usesStepGoal,
            dailySteps: dailySteps,
            exerciseMinutes: exerciseMinutes,
            sittingHours: sittingHours,
            stressLevel: Int(stressLevel.rounded()),
            plannedExerciseDays: exerciseDates.count,
            healthGoal: healthGoal,
            dietPreference: dietPreference,
            mealsPerDay: mealsPerDay,
            produceServings: produceServings,
            avoidsSugaryDrinks: avoidsSugaryDrinks,
            notes: notes.trimmingCharacters(in: .whitespacesAndNewlines)
        )

        let newResult = HealthCalculator.calculate(input)
        result = newResult
        showAlert(
            title: "健康計畫已產生",
            message: "\(trimmedName)，你的生活分數是 \(newResult.lifestyleScore) 分，完整建議顯示在頁面下方。"
        )
    }

    private func loadSelectedPhoto() async {
        guard let selectedPhoto else {
            profileImage = nil
            return
        }

        guard let data = try? await selectedPhoto.loadTransferable(type: Data.self),
              let uiImage = UIImage(data: data) else {
            showAlert(title: "照片讀取失敗", message: "請重新選擇一張照片。")
            return
        }

        profileImage = Image(uiImage: uiImage)
    }

    private func showAlert(title: String, message: String) {
        alertTitle = title
        alertMessage = message
        isShowingAlert = true
    }
}

private struct ProfileSection: View {
    @Binding var name: String
    @Binding var birthDate: Date
    @Binding var biologicalSex: BiologicalSex
    @Binding var selectedPhoto: PhotosPickerItem?
    let profileImage: Image?

    var body: some View {
        Section("基本資料") {
            TextField("姓名或暱稱", text: $name)
                .textContentType(.name)

            DatePicker(
                "出生日期",
                selection: $birthDate,
                in: ...Date(),
                displayedComponents: .date
            )

            Picker("生理性別", selection: $biologicalSex) {
                ForEach(BiologicalSex.allCases) { sex in
                    Text(sex.title).tag(sex)
                }
            }
            .pickerStyle(.segmented)

            PhotosPicker(selection: $selectedPhoto, matching: .images) {
                Label(
                    profileImage == nil ? "選擇個人照片" : "更換個人照片",
                    systemImage: "photo.on.rectangle"
                )
            }

            if let profileImage {
                profileImage
                    .resizable()
                    .scaledToFill()
                    .frame(width: 88, height: 88)
                    .clipShape(Circle())
                    .accessibilityLabel("已選擇的個人照片")
            }
        }
    }
}

private struct BodyDataSection: View {
    @Binding var height: Double
    @Binding var weight: Double

    var body: some View {
        Section("身體資料") {
            LabeledContent("身高", value: "\(height.formatted(.number.precision(.fractionLength(0)))) cm")
            Slider(value: $height, in: 120...220, step: 1)

            LabeledContent("體重", value: "\(weight.formatted(.number.precision(.fractionLength(1)))) kg")
            Slider(value: $weight, in: 30...200, step: 0.5)
        }
    }
}

private struct LifestyleSection: View {
    @Binding var activityLevel: ActivityLevel
    @Binding var sleepHours: Double
    @Binding var waterAmount: Int
    @Binding var usesStepGoal: Bool
    @Binding var dailySteps: Int
    @Binding var exerciseMinutes: Int
    @Binding var sittingHours: Double
    @Binding var stressLevel: Double
    @Binding var exerciseDates: Set<DateComponents>

    var body: some View {
        Section("活動與休息") {
            Picker("平常活動量", selection: $activityLevel) {
                ForEach(ActivityLevel.allCases) { level in
                    Text(level.title).tag(level)
                }
            }

            LabeledContent("每日睡眠", value: "\(sleepHours.formatted(.number.precision(.fractionLength(1)))) 小時")
            Slider(value: $sleepHours, in: 4...12, step: 0.5)

            Stepper(
                "每日喝水：\(waterAmount) cc",
                value: $waterAmount,
                in: 500...5_000,
                step: 100
            )

            Toggle("設定每日步數目標", isOn: $usesStepGoal)

            if usesStepGoal {
                Stepper(
                    "每日步數：\(dailySteps) 步",
                    value: $dailySteps,
                    in: 2_000...20_000,
                    step: 500
                )
            }

            Stepper(
                "每週運動：\(exerciseMinutes) 分鐘",
                value: $exerciseMinutes,
                in: 0...600,
                step: 15
            )

            LabeledContent("每日久坐", value: "\(sittingHours.formatted(.number.precision(.fractionLength(1)))) 小時")
            Slider(value: $sittingHours, in: 1...16, step: 0.5)

            LabeledContent("壓力程度", value: "\(stressLevel.formatted(.number.precision(.fractionLength(0)))) / 10")
            Slider(value: $stressLevel, in: 1...10, step: 1)

            MultiDatePicker(
                "選擇預計運動日期",
                selection: $exerciseDates,
                in: Date()...
            )

            Text("已選擇 \(exerciseDates.count) 個運動日")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

private struct NutritionSection: View {
    @Binding var healthGoal: HealthGoal
    @Binding var dietPreference: DietPreference
    @Binding var mealsPerDay: Int
    @Binding var produceServings: Int
    @Binding var avoidsSugaryDrinks: Bool
    @Binding var notes: String

    var body: some View {
        Section("飲食與目標") {
            Picker("主要目標", selection: $healthGoal) {
                ForEach(HealthGoal.allCases) { goal in
                    Text(goal.title).tag(goal)
                }
            }
            .pickerStyle(.segmented)

            Picker("飲食偏好", selection: $dietPreference) {
                ForEach(DietPreference.allCases) { diet in
                    Text(diet.title).tag(diet)
                }
            }

            Stepper("每日餐數：\(mealsPerDay) 餐", value: $mealsPerDay, in: 2...6)
            Stepper("每日蔬果：\(produceServings) 份", value: $produceServings, in: 0...12)
            Toggle("減少含糖飲料", isOn: $avoidsSugaryDrinks)

            Text("健康備註")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            TextEditor(text: $notes)
                .frame(minHeight: 100)
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(.separator, lineWidth: 0.5)
                }
        }
    }
}

private struct AppearanceSection: View {
    @Binding var accentColor: Color

    var body: some View {
        Section("顯示設定") {
            ColorPicker("結果重點色", selection: $accentColor, supportsOpacity: false)
        }
    }
}

private struct HealthResultSection: View {
    let result: HealthResult
    let accentColor: Color
    let clearResult: () -> Void

    var body: some View {
        Section("計畫結果") {
            Label("健康指標", systemImage: "checkmark.seal.fill")
                .font(.headline)
                .foregroundStyle(accentColor)

            Text(result.fullText)
                .textSelection(.enabled)
                .contextMenu {
                    Button {
                        UIPasteboard.general.string = result.fullText
                    } label: {
                        Label("複製結果", systemImage: "doc.on.doc")
                    }

                    Button(role: .destructive, action: clearResult) {
                        Label("清除結果", systemImage: "trash")
                    }
                }

            Text("長按結果可複製或清除")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

private enum BiologicalSex: String, CaseIterable, Identifiable {
    case female
    case male

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .female: "女性"
        case .male: "男性"
        }
    }
}

private enum ActivityLevel: String, CaseIterable, Identifiable {
    case sedentary
    case light
    case moderate
    case active

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .sedentary: "久坐，較少運動"
        case .light: "每週輕度活動 1–3 天"
        case .moderate: "每週運動 3–5 天"
        case .active: "每週高強度活動 6–7 天"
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

private enum HealthGoal: String, CaseIterable, Identifiable {
    case lose
    case maintain
    case gain

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .lose: "減脂"
        case .maintain: "維持"
        case .gain: "增重"
        }
    }

    var calorieAdjustment: Double {
        switch self {
        case .lose: -350
        case .maintain: 0
        case .gain: 300
        }
    }
}

private enum DietPreference: String, CaseIterable, Identifiable {
    case balanced
    case vegetarian
    case highProtein
    case lowSodium

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .balanced: "均衡飲食"
        case .vegetarian: "蔬食"
        case .highProtein: "高蛋白"
        case .lowSodium: "低鈉"
        }
    }

    var suggestion: String {
        switch self {
        case .balanced:
            "每餐安排全穀、蛋白質與不同顏色的蔬果。"
        case .vegetarian:
            "留意豆類、堅果、蛋、乳製品或其他來源的蛋白質與維生素 B12。"
        case .highProtein:
            "平均分配蛋白質到各餐，同時保留足夠蔬果與全穀類。"
        case .lowSodium:
            "少用加工食品與醬料，優先以天然香料增加風味。"
        }
    }
}

private struct HealthInput {
    let name: String
    let age: Int
    let biologicalSex: BiologicalSex
    let height: Double
    let weight: Double
    let activityLevel: ActivityLevel
    let sleepHours: Double
    let waterAmount: Int
    let usesStepGoal: Bool
    let dailySteps: Int
    let exerciseMinutes: Int
    let sittingHours: Double
    let stressLevel: Int
    let plannedExerciseDays: Int
    let healthGoal: HealthGoal
    let dietPreference: DietPreference
    let mealsPerDay: Int
    let produceServings: Int
    let avoidsSugaryDrinks: Bool
    let notes: String
}

private struct HealthResult {
    let lifestyleScore: Int
    let fullText: String
}

private enum HealthCalculator {
    static func calculate(_ input: HealthInput) -> HealthResult {
        let heightInMeters = input.height / 100
        let bmi = input.weight / (heightInMeters * heightInMeters)
        let sexAdjustment = input.biologicalSex == .male ? 5.0 : -161.0
        let bmr = 10 * input.weight + 6.25 * input.height - 5 * Double(input.age) + sexAdjustment
        let tdee = bmr * input.activityLevel.multiplier
        let targetCalories = tdee + input.healthGoal.calorieAdjustment
        let minimumHealthyWeight = 18.5 * heightInMeters * heightInMeters
        let maximumHealthyWeight = 24 * heightInMeters * heightInMeters
        let score = lifestyleScore(input)

        var suggestions = [
            input.dietPreference.suggestion,
            input.sleepHours < 7
                ? "目前睡眠較少，建議逐步調整到每晚 7–9 小時。"
                : "睡眠時間在建議範圍附近，請維持固定作息。",
            input.waterAmount < Int(input.weight * 30)
                ? "可將每日飲水量逐步提高，並依活動量與天氣調整。"
                : "目前設定的飲水量充足，運動或炎熱天氣可再彈性增加。",
            input.exerciseMinutes < 150
                ? "可逐步接近每週至少 150 分鐘的中等強度活動。"
                : "每週運動量已達一般成人建議，記得安排恢復時間。"
        ]

        if input.usesStepGoal {
            suggestions.append("每日步數目標為 \(input.dailySteps) 步，可分散在通勤與飯後散步完成。")
        }

        if input.plannedExerciseDays > 0 {
            suggestions.append("你已選擇 \(input.plannedExerciseDays) 個預計運動日，可在行事曆安排固定時段。")
        }

        if input.sittingHours > 8 {
            suggestions.append("久坐時間偏長，建議每 30–60 分鐘起身活動。")
        }

        if input.stressLevel >= 7 {
            suggestions.append("壓力程度偏高，可安排短暫散步、伸展或呼吸練習。")
        }

        if input.produceServings < 5 {
            suggestions.append("可逐步增加蔬果種類與份量，目標每日約 5 份。")
        }

        if input.avoidsSugaryDrinks {
            suggestions.append("以白開水或無糖飲品取代含糖飲料，有助控制額外熱量。")
        }

        if !input.notes.isEmpty {
            suggestions.append("健康備註：\(input.notes)。如涉及疾病、受傷或過敏，請諮詢專業人員。")
        }

        let numberedSuggestions = suggestions.enumerated()
            .map { "\($0.offset + 1). \($0.element)" }
            .joined(separator: "\n")

        let text = """
        \(input.name) 的健康摘要

        BMI：\(bmi.formatted(.number.precision(.fractionLength(1))))（\(bmiCategory(bmi))）
        BMR：\(Int(bmr.rounded())) kcal／日
        TDEE：\(Int(tdee.rounded())) kcal／日
        目標熱量：約 \(Int(targetCalories.rounded())) kcal／日
        健康體重範圍：約 \(minimumHealthyWeight.formatted(.number.precision(.fractionLength(1))))–\(maximumHealthyWeight.formatted(.number.precision(.fractionLength(1)))) kg
        生活分數：\(score)／100
        每日餐數：\(input.mealsPerDay) 餐

        個人化建議
        \(numberedSuggestions)

        本結果僅供一般健康參考，不能取代醫師或營養師的專業建議。
        """

        return HealthResult(lifestyleScore: score, fullText: text)
    }

    private static func bmiCategory(_ bmi: Double) -> String {
        switch bmi {
        case ..<18.5: "體重過輕"
        case 18.5..<24: "健康範圍"
        case 24..<27: "過重"
        case 27..<30: "輕度肥胖"
        case 30..<35: "中度肥胖"
        default: "重度肥胖"
        }
    }

    private static func lifestyleScore(_ input: HealthInput) -> Int {
        var score = 0
        score += min(25, Int(Double(input.exerciseMinutes) / 150 * 25))
        score += input.sleepHours >= 7 && input.sleepHours <= 9 ? 25 : 12
        score += min(20, input.produceServings * 4)
        score += input.sittingHours <= 8 ? 15 : max(0, 15 - Int(input.sittingHours - 8) * 3)
        score += input.stressLevel <= 5 ? 15 : max(0, 15 - (input.stressLevel - 5) * 3)
        return min(100, max(0, score))
    }
}

#Preview {
    ContentView()
}
