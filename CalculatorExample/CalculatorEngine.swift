//
//  CalculatorEngine.swift
//  ıCommunityCalculator
//
//  Created by Sabri Çetin on 28.04.2026.
//

import Foundation

struct CalculatorEngine {
    
    // MARK: - State
    private var currentInput : String = "0"
    private var previousNumber : Double = 0
    private var selectedOperator : String? = nil
    private var shouldResetInput : Bool = false
    
    /// Ekranda gösterilecek değer
    var displayValue : String {
        return currentInput
    }
    
    /// Rakam basıldı (0-9)
    mutating func inputDigit(_ digit : String){
        if shouldResetInput || currentInput == "0" {
            currentInput = digit
            shouldResetInput = false
        } else {
            currentInput += digit
        }
    }
    
    /// Virgül basıldı
    mutating func inputDecimal () {
        if shouldResetInput {
            currentInput = "0,"
            shouldResetInput = false
            return
        }
        //Zaten virgul varsa yok say
        if !currentInput.contains(","){
            currentInput += ","
        }
    }
    
    /// Operatör basıldı (+, -, ×, ÷)
    mutating func inputOperator (_ op: String) {
        if selectedOperator != nil && !shouldResetInput {
            calculate()
        } else {
            previousNumber = toDouble(currentInput)
        }
        selectedOperator = op
        shouldResetInput = true
    }
    
    /// Eşittir basıldı
    mutating func inputEquals() {
        calculate()
        selectedOperator = nil
        shouldResetInput = true
    }
    
    /// AC basıldı
    mutating func inputClear () {
        currentInput = "0"
        previousNumber = 0
        selectedOperator = nil
        shouldResetInput = false
    }
    
    /// +/- basıldı
    mutating func inputToggleSign () {
        if currentInput == "0" {return}
        if currentInput.hasPrefix("-") {
            currentInput.removeFirst()
        } else {
            currentInput = "-" + currentInput
        }
    }
    
    /// % basıldı
    mutating func inputPercent () {
        let value = toDouble(currentInput) / 100
        currentInput = fromDouble(value)
    }
    
    /// İşlemi yap , sonucu currentInputa'a yaz
    private mutating func calculate() {
        let current = toDouble(currentInput)
        let result : Double
        switch selectedOperator {
        case "+" : result = previousNumber + current
        case "-" : result = previousNumber - current
        case "×" : result = previousNumber * current
        case "÷" : result = current == 0 ? 0 : previousNumber / current
        default: return
        }
        currentInput = fromDouble(result)
        previousNumber = result
    }
    
    /// Türkiye stili stringi ("3,14") → Double
        private func toDouble(_ string: String) -> Double {
            let normalized = string.replacingOccurrences(of: ",", with: ".")
            return Double(normalized) ?? 0
        }
    
    /// Double → Türkiye stili string
    private func fromDouble(_ value: Double) -> String {
        // Tam sayıysa (5.0 gibi) "5" döndür , virgül gösterme
        if value == value.rounded() && abs(value) < 1e15 {
            return String(Int(value))
        }
        // Ondalıklıysa nokta yerine virgül
        return String(value).replacingOccurrences(of: ".", with: ",")
    }
}
