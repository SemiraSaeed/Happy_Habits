//
//  HappyHabits4App.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI
import AVFAudio

@available(iOS 16.0, *)
@main
struct MyApp: App {
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .red
        UITabBar.appearance().standardAppearance = appearance
           
    }
    
    @StateObject var audioManager  = AudioManager(player: AVAudioPlayer())
    static let meditationVM = MeditationViewModel(meditation: Meditation.data)

    @StateObject var myEvents = EventStore(preview: true)
    var body: some Scene {
        
        WindowGroup {
            NavigationView{
                
                Tabs(meditationVM: MyApp.meditationVM)
                    .environmentObject(myEvents).environmentObject(audioManager)
                
            }
        }
    }
}
