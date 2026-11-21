<div align="center">

# 🫀 Personal Healthy Living Planner

### Turn everyday habits into a clear, personalized wellness plan.

[![Swift](https://img.shields.io/badge/Swift-6.0-F05138?style=for-the-badge&logo=swift&logoColor=white)](https://www.swift.org/)
[![UIKit](https://img.shields.io/badge/UIKit-iOS-0A84FF?style=for-the-badge&logo=apple&logoColor=white)](https://developer.apple.com/documentation/uikit)
[![Platform](https://img.shields.io/badge/Platform-iPhone%20%7C%20iPad-111111?style=for-the-badge&logo=apple&logoColor=white)](https://developer.apple.com/ios/)
[![Xcode](https://img.shields.io/badge/Xcode-27-147EFB?style=for-the-badge&logo=xcode&logoColor=white)](https://developer.apple.com/xcode/)

**[🇺🇸 English](#english)** · **[🇹🇼 中文](#中文)**

</div>

---

<a id="english"></a>

## 🇺🇸 English

### ✨ About

**Personal Healthy Living Planner** is a UIKit-based iOS app that turns body data and daily habits into an easy-to-read wellness report. Users enter their profile, activity, sleep, hydration, diet, and goals; the app then calculates key indicators and provides practical suggestions.

> This app is intended for learning and general wellness reference. It is not a substitute for professional medical advice.

### 🚀 Highlights

- 📊 Calculates **BMI**, **BMR**, and **TDEE**
- ⚖️ Shows a suggested healthy weight range
- 🎯 Adjusts recommended calories for weight loss, maintenance, or weight gain
- 💯 Produces a lifestyle score from exercise, sleep, diet, sitting time, and stress
- 🥗 Generates personalized hydration, activity, sleep, and nutrition suggestions
- ✅ Validates user input and presents clear alerts
- 📱 Supports both iPhone and iPad with a scrollable, programmatic UIKit layout

### 🧩 UIKit Components

| Component | Usage |
|---|---|
| `UITextField` | Name or nickname input |
| `UIDatePicker` | Birth date and age calculation |
| `UISlider` | Height, weight, sleep, sitting time, and stress |
| `UIStepper` | Water intake, steps, exercise, meals, and produce servings |
| `UISwitch` | Step-goal and sugary-drink preferences |
| `UISegmentedControl` | Biological sex and health goal |
| `UITextView` | Allergies, conditions, injuries, and notes |
| `UIButton` | Generates the health plan |
| `UIButton` + `UIMenu` | Activity-level pull-down and diet pop-up menus |
| `UIAlertController` | Validation and completion feedback |
| `UIScrollView` + `UIStackView` | Responsive form layout |

### 🔄 How It Works

```text
Enter health data
        ↓
Choose habits and goals
        ↓
Validate the input
        ↓
Calculate BMI · BMR · TDEE · Lifestyle Score
        ↓
Display personalized recommendations
```

### 🛠️ Tech Stack

- **Language:** Swift
- **UI framework:** UIKit
- **Layout:** Programmatic Auto Layout, `UIScrollView`, and `UIStackView`
- **Architecture:** `UIViewController` with separate health input, result, and calculator models
- **Supported devices:** iPhone and iPad

### ▶️ Run the Project

1. Open the project in Xcode.
2. Select the **App6** scheme.
3. Choose an iPhone or iPad simulator.
4. Press **Run** (`⌘R`).
5. Complete the form and tap **Generate Healthy Living Plan**.

### 🗂️ Main Files

```text
App6/
├── MyApp.swift        # App and scene lifecycle
├── ContentView.swift  # UIKit screen, events, and health calculations
└── Assets.xcassets    # App assets
```

<div align="right">

**[⬆ Back to language menu](#personal-healthy-living-planner)**

</div>

---

<a id="中文"></a>

## 🇹🇼 中文

### ✨ 專案簡介

**個人健康生活計畫**是一款以 UIKit 製作的 iOS App。使用者輸入身體資料、活動量、睡眠、喝水、飲食習慣與健康目標後，系統會整理成容易閱讀的健康報告，並提供個人化生活建議。

> 本 App 用於程式學習與一般健康參考，不能取代醫師或其他專業醫療建議。

### 🚀 主要功能

- 📊 計算 **BMI、BMR 與 TDEE**
- ⚖️ 顯示建議健康體重範圍
- 🎯 依照減脂、維持或增重目標調整建議熱量
- 💯 根據運動、睡眠、飲食、久坐及壓力計算生活分數
- 🥗 產生喝水、活動、睡眠與飲食的個人化建議
- ✅ 檢查輸入資料，並以 Alert 顯示錯誤或完成訊息
- 📱 使用可捲動的 UIKit 程式化介面，同時支援 iPhone 與 iPad

### 🧩 使用的 UIKit 元件

| 元件 | 用途 |
|---|---|
| `UITextField` | 輸入姓名或暱稱 |
| `UIDatePicker` | 選擇出生日期並計算年齡 |
| `UISlider` | 設定身高、體重、睡眠、久坐及壓力 |
| `UIStepper` | 調整喝水量、步數、運動、餐數及蔬果份數 |
| `UISwitch` | 開關步數目標與減少含糖飲料選項 |
| `UISegmentedControl` | 選擇生理性別與健康目標 |
| `UITextView` | 填寫過敏、疾病、受傷及其他備註 |
| `UIButton` | 產生健康生活計畫 |
| `UIButton` + `UIMenu` | 活動量 Pull Down 與飲食 Pop Up 選單 |
| `UIAlertController` | 顯示輸入錯誤與完成提示 |
| `UIScrollView` + `UIStackView` | 建立可捲動且自動排列的表單 |

### 🔄 使用流程

```text
輸入健康資料
      ↓
選擇生活習慣與目標
      ↓
檢查輸入內容
      ↓
計算 BMI · BMR · TDEE · 生活分數
      ↓
顯示個人化健康建議
```

### 🛠️ 使用技術

- **程式語言：** Swift
- **介面框架：** UIKit
- **版面配置：** Programmatic Auto Layout、`UIScrollView`、`UIStackView`
- **程式結構：** `UIViewController` 搭配健康輸入、結果與計算模型
- **支援裝置：** iPhone、iPad

### ▶️ 執行方式

1. 使用 Xcode 開啟專案。
2. 選擇 **App6** Scheme。
3. 選擇 iPhone 或 iPad 模擬器。
4. 按下 **Run**（`⌘R`）。
5. 填寫表單並點擊「產生健康生活計畫」。

### 🗂️ 主要檔案

```text
App6/
├── MyApp.swift        # App 與 Scene 生命週期
├── ContentView.swift  # UIKit 畫面、事件與健康計算
└── Assets.xcassets    # App 圖像資源
```

<div align="center">

Made with ❤️, Swift, and UIKit.

**[⬆ 回到語言選單](#personal-healthy-living-planner)**

</div>
