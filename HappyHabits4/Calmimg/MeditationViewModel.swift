//
//  MeditationViewModel.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import Foundation

final class MeditationViewModel: ObservableObject{
    
    private(set) var meditation: Meditation
    
    init(meditation: Meditation) {
        self.meditation = meditation
    }
    
}
struct Meditation{
    
    let id = UUID()
    let title: String
    let description: String
    let duration: TimeInterval
    let track: String
    let image: String
    
    static let data =  Meditation(title: "1 Minute Relaxing Meditation", description: "Clear your mind and slumber into nothingness.", duration: 70, track: "soft-rain", image: "waterwave2")
               
}


