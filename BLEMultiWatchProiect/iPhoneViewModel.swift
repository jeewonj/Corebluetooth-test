//
//  iPhoneViewModel.swift
//  BLEMultiWatchProiect
//
//  Created by jeegarden on 5/28/26.
//
import Foundation
import Observation

@Observable
final class iPhoneViewModel {
    var isAdvertising: Bool = false
    var bluetoothStateText: String = "Unknown"
    var answers: [UUID: Bool] = [: ]
    var logs: [String] = []
    
    
    
    func receiveAnswer(from id: UUID, value: Bool){
        answers[id] = value
        logs.insert("\(id.uuidString.prefix(8))) -> \(value ? "죽이기": "살리기")", at: 0)
    }
    
    
    
    func addLog(_ text: String) {
        logs.insert(text, at: 0)
    }
    
}
