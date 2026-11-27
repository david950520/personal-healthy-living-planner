<div align="center">

# 💚 Personal Healthy Living Planner

### Build healthier habits with a plan designed around you.

[![Swift](https://img.shields.io/badge/Swift-6.0-F05138?style=for-the-badge&logo=swift&logoColor=white)](https://www.swift.org/)
[![SwiftUI](https://img.shields.io/badge/SwiftUI-iOS-0A84FF?style=for-the-badge&logo=swift&logoColor=white)](https://developer.apple.com/xcode/swiftui/)
[![Platform](https://img.shields.io/badge/Platform-iPhone%20%7C%20iPad-111111?style=for-the-badge&logo=apple&logoColor=white)](https://developer.apple.com/ios/)
[![Xcode](https://img.shields.io/badge/Xcode-27-147EFB?style=for-the-badge&logo=xcode&logoColor=white)](https://developer.apple.com/xcode/)

**[🇺🇸 English](#english)** · **[🇹🇼 中文](#中文)**

</div>

---

<a id="english"></a>

## 🇺🇸 English

### 🌟 Overview

**Personal Healthy Living Planner** is a SwiftUI wellness app that transforms body data and daily habits into a clear, personalized health plan. Enter your profile, activity, sleep, hydration, diet, and goals to receive practical indicators and lifestyle suggestions.

> ⚕️ This project is intended for learning and general wellness reference. It does not replace professional medical or nutritional advice.

### ✨ Features

- 📊 Calculates **BMI**, **BMR**, and **TDEE**
- ⚖️ Estimates a healthy weight range
- 🎯 Adjusts recommended calories for fat loss, maintenance, or weight gain
- 💯 Produces a lifestyle score based on exercise, sleep, diet, sitting time, and stress
- 💧 Suggests hydration improvements based on body weight
- 🥗 Generates personalized nutrition and activity recommendations
- 🗓️ Lets users select multiple planned workout dates
- 🖼️ Supports profile photo selection from the photo library
- 🎨 Allows customization of the result highlight color
- 📋 Provides a context menu to copy or clear the generated report
- 🚨 Uses alerts for validation, errors, and completion feedback

### 🧩 SwiftUI Components

| Component | Purpose |
|---|---|
| TextField | Name or nickname input |
| Slider | Height, weight, sleep, sitting time, and stress |
| Toggle | Step-goal and sugary-drink preferences |
| Picker | Biological sex, activity level, goal, and diet |
| DatePicker | Birth date and age calculation |
| MultiDatePicker | Planned workout dates |
| Stepper | Water, steps, exercise, meals, and produce servings |
| TextEditor | Allergies, conditions, injuries, and notes |
| contextMenu | Copy or clear the generated report |
| alert | Input validation and status messages |
| PhotosPicker | Profile photo selection |
| ColorPicker | Result highlight color |

### 🔄 How It Works

    Enter personal and body data
                  ↓
    Choose habits, diet, and health goal
                  ↓
    Plan workout dates and add health notes
                  ↓
    Validate the information
                  ↓
    Calculate BMI · BMR · TDEE · Lifestyle Score
                  ↓
    Display personalized recommendations

### 🧮 Health Indicators

| Indicator | Description |
|---|---|
| **BMI** | Body Mass Index and weight category |
| **BMR** | Estimated calories used by the body at rest |
| **TDEE** | Estimated total daily energy expenditure |
| **Target Calories** | Suggested daily calories based on the selected goal |
| **Healthy Weight Range** | Estimated range based on height |
| **Lifestyle Score** | Score based on exercise, sleep, produce, sitting time, and stress |

### 🛠️ Tech Stack

- **Language:** Swift
- **UI framework:** SwiftUI
- **Photo framework:** PhotosUI
- **Data flow:** @State and @Binding
- **Navigation:** NavigationStack
- **Layout:** Form and reusable section views
- **Supported devices:** iPhone and iPad

### ▶️ Run the App

1. Clone or download this repository.
2. Open the Xcode project.
3. Select the **App6** scheme.
4. Choose an iPhone or iPad simulator.
5. Press **Run** (⌘R).
6. Complete the form and tap **Generate Healthy Living Plan**.

### 🗂️ Project Structure

    App6/
    ├── MyApp.swift        # SwiftUI app entry point
    ├── ContentView.swift  # Form, components, calculations, and results
    └── Assets.xcassets    # App icons and visual assets

<div align="right">

**[⬆ Back to language menu](#personal-healthy-living-planner)**

</div>

---

<a id="中文"></a>

## 🇹🇼 中文

### 🌟 專案簡介

**個人健康生活計畫**是一款使用 SwiftUI 製作的健康規劃 App。使用者輸入身體資料、活動量、睡眠、喝水、飲食習慣及健康目標後，系統會整理出清楚的健康指標與個人化生活建議。

> ⚕️ 本專案用於程式學習與一般健康參考，不能取代醫師、營養師或其他專業人員的建議。

### ✨ 主要功能

- 📊 計算 **BMI、BMR 與 TDEE**
- ⚖️ 估算健康體重範圍
- 🎯 依照減脂、維持或增重目標調整建議熱量
- 💯 根據運動、睡眠、飲食、久坐與壓力計算生活分數
- 💧 依照體重提供飲水量改善建議
- 🥗 產生個人化飲食與活動建議
- 🗓️ 一次選擇多個預計運動日期
- 🖼️ 從照片圖庫選擇個人照片
- 🎨 自訂健康結果的重點顏色
- 📋 長按健康報告即可複製或清除結果
- 🚨 使用 Alert 顯示輸入錯誤與完成提示

### 🧩 使用的 SwiftUI 元件

| 元件 | 用途 |
|---|---|
| TextField | 輸入姓名或暱稱 |
| Slider | 設定身高、體重、睡眠、久坐及壓力 |
| Toggle | 開關步數目標與減少含糖飲料選項 |
| Picker | 選擇生理性別、活動量、健康目標及飲食偏好 |
| DatePicker | 選擇出生日期並計算年齡 |
| MultiDatePicker | 選擇多個預計運動日期 |
| Stepper | 調整喝水量、步數、運動、餐數及蔬果份數 |
| TextEditor | 輸入過敏、疾病、受傷與其他健康備註 |
| contextMenu | 複製或清除健康報告 |
| alert | 顯示資料檢查與狀態訊息 |
| PhotosPicker | 選擇個人照片 |
| ColorPicker | 自訂結果重點顏色 |

### 🔄 使用流程

    輸入個人與身體資料
              ↓
    選擇生活習慣、飲食與健康目標
              ↓
    安排運動日期並填寫健康備註
              ↓
    檢查輸入內容
              ↓
    計算 BMI · BMR · TDEE · 生活分數
              ↓
    顯示個人化健康建議

### 🧮 健康指標

| 指標 | 說明 |
|---|---|
| **BMI** | 身體質量指數與體位分類 |
| **BMR** | 身體在休息狀態下的基礎熱量消耗 |
| **TDEE** | 每日總熱量消耗估算 |
| **目標熱量** | 根據健康目標調整的每日建議熱量 |
| **健康體重範圍** | 根據身高估算的體重範圍 |
| **生活分數** | 綜合運動、睡眠、蔬果、久坐及壓力的分數 |

### 🛠️ 使用技術

- **程式語言：** Swift
- **介面框架：** SwiftUI
- **照片框架：** PhotosUI
- **資料綁定：** @State、@Binding
- **導覽架構：** NavigationStack
- **畫面配置：** Form 與可重複使用的 Section View
- **支援裝置：** iPhone、iPad

### ▶️ 執行方式

1. Clone 或下載此 Repository。
2. 使用 Xcode 開啟專案。
3. 選擇 **App6** Scheme。
4. 選擇 iPhone 或 iPad 模擬器。
5. 按下 **Run**（⌘R）。
6. 完成表單後，點擊「產生健康生活計畫」。

### 🗂️ 專案結構

    App6/
    ├── MyApp.swift        # SwiftUI App 進入點
    ├── ContentView.swift  # 表單、元件、健康計算與結果
    └── Assets.xcassets    # App 圖示與視覺資源

<div align="center">

Made with 💚, Swift, and SwiftUI.

**[⬆ 回到語言選單](#personal-healthy-living-planner)**

</div>
