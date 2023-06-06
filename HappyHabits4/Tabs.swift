//
//  TabView.swift
//  Happy Habits
//
//  Created by Samira Omer on 14/04/2023.
//

import SwiftUI
import UIKit
@available(iOS 16.0, *)
struct Tabs: View {
    
    var meditationVM: MeditationViewModel
    
    init(meditationVM: MeditationViewModel) {
           self.meditationVM = meditationVM
    
           // Set the background color of the tab bar
           let appearance = UITabBarAppearance()
           appearance.backgroundColor = UIColor.white
           UITabBar.appearance().standardAppearance = appearance
       }
    
    var body: some View {
        
        
              
           
            TabView
            {
                
                MainPage()
                    .tabItem {
                        Label("", systemImage: "sun.max")
                    }
                GridView()
                    .tabItem {
                        Label("", systemImage: "figure.mind.and.body")
                        
                        
                    }
//                AffrimationPage()
//                    .tabItem {
//                        Label("", systemImage: "brain.head.profile")
//                    }
//                EventsListView()
//                    .tabItem {
//                    Label("", systemImage: "list.star")
//                }
                EventsCalendarView()
                    .tabItem {
                        Label("", systemImage: "calendar.badge.clock")
                    }
                
            }.accentColor(Color("green")).shadow(radius: 22)
        
        
        
        
//            .overlay(
//            Rectangle()
//                .frame(width: .infinity, height: 7)
//                .foregroundColor(.white).opacity(0.5).cornerRadius(197).padding(.top, 635))
//
           
           
            
        
        
    }
}

@available(iOS 16.0, *)
struct Tabs_Previews: PreviewProvider {
    static let meditationVM = MeditationViewModel(meditation: Meditation.data)

    static var previews: some View {
        NavigationView{
            
            Tabs(meditationVM: meditationVM)
        }
        
    }
}
