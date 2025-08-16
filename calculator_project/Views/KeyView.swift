//
//  KeyView.swift
//  calculator_project
//
//  Created by Getepay 2022 on 16/02/25.
//

import SwiftUI

struct KeyView: View {
    
    @State var value = "0"
    @State var runningNumber: Double = 0.0 // Use Double instead of Int
    @State var currentOperation: Operation = .none
    @State private var changeColor = false
    
    let buttons : [ [ Keys ] ] = [
        [.clear,.negative , .percent , .divide],
        [.seven , .eight , .nine , .multiply],
        [.four , .five , .six , .subtract],
        [.one , .two , .three , .add],
        [.zero , .decimal ,.equal]
    
    ]
    
    var body: some View {
        VStack {
            Spacer()
            HStack {
                RoundedRectangle(cornerRadius: 15).foregroundColor(changeColor ? Color("num").opacity(0.4) : Color.pink.opacity(0.2)).scaleEffect(changeColor ? 1.5 : 1.0).frame(width: 350,height: 280).animation(Animation.easeInOut.speed(0.17).repeatForever(),value: changeColor).onAppear(perform: {
                    self.changeColor.toggle()
                }).overlay(Text(value).bold().font(.system(size: 100))).foregroundColor(.black)
            }.padding()
            
            ForEach(buttons, id: \.self) { row in
                HStack(spacing : 10) {
                    ForEach(row,id: \.self) { elem in
                        Button(
                            
                            action: {
                                self.didTap(button: elem)
                            },
                            
                            
                            label: {
                                Text(elem.rawValue).font(.system(size: 30)).frame(width: self.getWidth(elem: elem), height: self.getHeight(elem: elem)).background(elem.buttonColor).foregroundColor(.black).cornerRadius(self.getWidth(elem: elem)/2).shadow(color: .purple.opacity(0.8), radius: 30)
                        })
                    }
                }.padding(.bottom,4)
            }
        }
    }
    
    func getHeight(elem : Keys ) -> CGFloat {
        return (UIScreen.main.bounds.width - (5 * 10)) / 5

    }
    func getWidth (elem : Keys) -> CGFloat {
        if elem == .zero {
            return (UIScreen.main.bounds.width - (5 * 10)) / 2

        }
        return (UIScreen.main.bounds.width - (5 * 10 )) / 4
    }
    
    func didTap(button: Keys) {
            switch button {
            case .add, .subtract, .divide, .multiply, .equal:
                if button == .add {
                    self.currentOperation = .add
                    self.runningNumber = Double(self.value) ?? 0.0
                } else if button == .subtract {
                    self.currentOperation = .subtract
                    self.runningNumber = Double(self.value) ?? 0.0
                } else if button == .divide {
                    self.currentOperation = .divide
                    self.runningNumber = Double(self.value) ?? 0.0
                } else if button == .multiply {
                    self.currentOperation = .multiply
                    self.runningNumber = Double(self.value) ?? 0.0
                    
                } else if button == .equal {
                    let runningValue = self.runningNumber
                    let currentValue = Double(self.value) ?? 0.0
                    
                    switch self.currentOperation {
                    case .add:
                        self.value = "\(Double(runningValue) + Double(currentValue))"
                    case .subtract:
                        self.value = "\(Double(runningValue) - Double(currentValue))"
                    case .divide:
                        self.value = currentValue == 0 ? "Error" : "\(Double(runningValue) / Double(currentValue))"
                    case .multiply:
                        self.value = "\(Double(runningValue) * Double(currentValue))"
                    case .none:
                        break
                    }

                }
                if button != .equal {
                    self.value = "0"
                }
                
            case .clear:
                self.value = "0"
                
            case .decimal:
                if !self.value.contains(".") {
                    self.value.append(".")
                }
            case .negative:
                    if let doubleValue = Double(self.value) {
                        self.value = formatNumber(-doubleValue)
                    }
                    
                case .percent:
                    if let doubleValue = Double(self.value) {
                        self.value = formatNumber(doubleValue / 100)
                    }
                
//            case .negative:
//                if let doubleValue = Double(self.value) {
//                    self.value = "\(doubleValue * -1)"
//                }
//                
//            case .percent:
//                if let doubleValue = Double(self.value) {
//                    self.value = "\(doubleValue / 100)"
//                }
//                
            default:
                let number = button.rawValue
                if self.value == "0" {
                    self.value = number
                } else {
                    self.value += number
                }
            }
        }
    func formatNumber(_ number: Double) -> String {
        if number.truncatingRemainder(dividingBy: 1) == 0 {
            return String(format: "%.0f", number) // Remove decimal if whole number
        } else {
            return String(format: "%.2f", number) // Keep 2 decimal places
        }
    }

    }


#Preview {
    KeyView()
    
}

// decimal , negative is not working it is your hw
