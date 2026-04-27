//
//  StepTrackerView.swift
//  StepTrackerTM
//
//  Created by Tatiana6mo on 4/26/26.
//

import SwiftUI
struct StepTrackerView: View {
    @StateObject private var viewModel = StepTrackerViewModel()
    @State private var isTracking = false
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Today's Steps")
                    .font(.headline)
                Text("\(viewModel.stepsToday)")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.blue)
                Button(isTracking ? "Stop Tracking" : "Start Tracking") {
                    isTracking.toggle()
                    if isTracking{
                        viewModel.startTracking()
                    } else {
                        viewModel.stopTracking()
                    }
                    
                }
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(isTracking ? Color.red : Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                List(viewModel.histroy) { item in
                    HStack{
                        Text(item.date, style: .date)
                        Spacer()
                        Text("\(item.steps) steps")
                            .foregroundColor(.gray)
                    }
                    
                }
            }
            .padding()
            .navigationTitle("Step Tracker (Simulated)")
        }
    }
}
