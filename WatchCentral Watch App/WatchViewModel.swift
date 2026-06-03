//
//  WatchViewModel.swift
//  BLEMultiWatchProiect
//
//  Created by jeegarden on 5/28/26.
//
import Foundation
import Observation

@Observable
final class WatchViewModel{
    var status: String = "Idle"
    var logs: [String] = []
    
    func addLog(_ text: String){
        logs.insert(text, at: 0)
    }
}
