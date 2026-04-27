//
//  StepsService.swift
//  StepTrackerTM
//
//  Created by Tatiana6mo on 4/26/26.
//

import Foundation

final class StepsService {
    private var timer: Timer?
    private var currentSteps = 0
    private var isRunning = false
    func startUpdates(completion: @escaping (Int) -> Void) {
        guard !isRunning else {
            return
        }
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) {
            _ in
            self.currentSteps += Int.random(in: 5...15)
            completion(self.currentSteps)
        }
        
    }
    
    func stopUpdates() {
        timer?.invalidate()
        timer = nil
        isRunning = false
    }
    
    func getSteps(for date: Date, completion: @escaping (Int) -> Void) {
        let simulated = Int.random(in: 2000...15000)
        completion(simulated)
    }
}

