//
//  Affrimation.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI
struct AffrimationTypes: Identifiable {
    
    let id = UUID()
   
    let MorningAffrimation: String
    let image: String
}


struct MAffrimationList{
    
    static let Affrim = [
        MorningAffrimation (text: " Morning Affrimation", image: "img1"),
        MorningAffrimation (text: " In Between Affrimation ", image: "img5"),
        MorningAffrimation (text: "NightAffrimation", image: "img4"),
        
    ]
    
}

struct MorningAffrimation: Identifiable {
    
    let id = UUID()
   
    let text: String
    let image: String
}


struct MorningAffrimationsList{
    
    static let Affrim = [
        MorningAffrimation (text: " I am ready to seize the day and make the most of every opportunity.", image: "img1"),
        MorningAffrimation (text: " I am filled with energy and enthusiasm for the day ahead. ", image: "img2"),
        MorningAffrimation (text: "I am grateful for a new day and a fresh start.", image: "img3"),
        MorningAffrimation (text: "I am confident in my abilities and trust in myself to succeed.", image: "img5"),
        MorningAffrimation (text: "I am surrounded by positivity and abundance.", image: "img5"),
        MorningAffrimation (text: "I am focused and determined to achieve my goals.", image: "img5"),
        MorningAffrimation (text: "I am worthy of love, success, and happiness..", image: "img5"),
        MorningAffrimation (text: "I am capable of overcoming any obstacle that comes my way.", image: "img5"),
        MorningAffrimation (text: "I am blessed with endless opportunities for growth and success.", image: "img5"),
        MorningAffrimation (text: "I am grateful for my health, my family, and all the good things in my life.", image: "img5"),
        MorningAffrimation (text: "I am motivated to work hard and achieve my dreams.", image: "img5"),
        MorningAffrimation (text: "I am in control of my thoughts and emotions, and I choose to focus on the positive.", image: "img5"),
        MorningAffrimation (text:" I am confident in myself and my abilities to succeed.", image: "img5"),
        MorningAffrimation (text: "I am surrounded by love, support, and positive energy.", image: "img5")
        
    ]
    
}

struct InBetweenAffrimation: Identifiable {
    
    let id = UUID()
   
    let text: String
    let image: String
}


struct BAffrimationList{
    
    static let Affrim = [
        InBetweenAffrimation (text: " It is designed to help users reduce stress and improve sleep", image: "img1"),
        InBetweenAffrimation (text: " It is designed to help users reduce stress and improve sleep.Gratitude ", image: "img2"),
        InBetweenAffrimation (text: "jgkiuilu", image: "img3"),
        InBetweenAffrimation (text: "jhbkjb", image: "img5")
    ]
    
}
struct NightAffrimation: Identifiable {
    
    let id = UUID()
   
    let text: String
    let image: String
}


struct NAffrimationList{
    
    static let Affrim = [
        NightAffrimation (text: " It is designed to help users reduce stress and improve sleep", image: "img1"),
        NightAffrimation (text: " It is designed to help users reduce stress and improve sleep.Gratitude ", image: "img2"),
        NightAffrimation (text: "jgkiuilu", image: "img3"),
        NightAffrimation (text: "jhbkjb", image: "img5")
    ]
    
}
