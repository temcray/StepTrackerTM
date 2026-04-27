//
//  StepData.swift
//  StepTrackerTM
//
//  Created by Tatiana6mo on 4/26/26.
//

import Foundation
struct StepData: Identifiable {
    
    let id = UUID()
    let date: Date
    let steps: Int
}
