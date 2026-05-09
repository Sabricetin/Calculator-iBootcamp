//
//  ViewController.swift
//  CalculatorExample
//
//  Created by Sabri Çetin on 6.05.2026.
//

import UIKit

class ViewController: UIViewController {

    //MARK: - Outlets
    @IBOutlet weak var displayLabel: UILabel!
    
    //MARK: - Properties
    private var engine = CalculatorEngine()
    
    /// MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        updateDisplay()
    }
    
    /// MARK: - Actions
    @IBAction func numberTapped(_ sender: UIButton) {
        guard let digit = sender.currentTitle else { return }
        engine.inputDigit(digit)
        updateDisplay()
    }
    
    @IBAction func operatorTapped(_ sender: UIButton) {
        guard let op = sender.currentTitle else { return }
        engine.inputOperator(op)
        updateDisplay()
        print("button_tapped")
    }
    
    @IBAction func equalsTapped(_ sender: UIButton) {
        engine.inputEquals()
        updateDisplay()
    }
    
    @IBAction func clearTapped(_ sender: UIButton) {
        engine.inputClear()
        updateDisplay()
    }
    
    @IBAction func signTapped(_ sender: UIButton) {
        engine.inputToggleSign()
        updateDisplay()
    }
    
    @IBAction func percentTapped(_ sender: UIButton) {
        engine.inputPercent()
        updateDisplay()
    }
    
    @IBAction func decimalTapped(_ sender: UIButton) {
        engine.inputDecimal()
        updateDisplay()
    }
    
    private func updateDisplay() {
        displayLabel.text = engine.displayValue
    }
}
