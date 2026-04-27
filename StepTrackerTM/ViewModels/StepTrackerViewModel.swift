//
//  StepTrackerViewModel.swift
//  StepTrackerTM
//
//  Created by Tatiana6mo on 4/26/26.
//

import Foundation
import Combine
@MainActor

final class StepTrackerViewModel: ObservableObject {
    
    @Published var stepsToday: Int = 0
    @Published var histroy: [StepData] = []
    private let pedometerService = StepsService()
    func startTracking() {
        pedometerService.startUpdates { [weak self] steps in
            self?.stepsToday = steps
        }
        loadHistrony()
    }
    func stopTracking() {
        pedometerService.stopUpdates()
    }
    func loadHistrony(days: Int = 7) {
        for i in 0..<days {
            let date = Calendar.current.date(byAdding: .day, value: -i, to: Date())!
            pedometerService.getSteps(for: date) { steps in
                self.histroy.append(StepData(date: date, steps: steps))
                self.histroy.sort {$0.date < $1.date }
            }
        }
    }
    
}
