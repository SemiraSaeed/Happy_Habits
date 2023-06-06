//
//  MorningAffrimationPage.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI

struct MorningAffrimationPage: View {
    var Affrimation: [MorningAffrimation] = MorningAffrimationsList.Affrim
    let text: String
    let image: String
    
    let backgroundImages = [ "img6", "img3", "img4", "img8"]
    @State private var currentTextIndex = Int.random(in: 0..<19)
    
    @State private var currentImageIndex = Int.random(in: 0..<3)
    let texts = [
        "I am ready to seize the day and make the most of every opportunity.",
        "I am filled with energy and enthusiasm for the day ahead.",
        "I am grateful for a new day and a fresh start.",
        "I am confident in my abilities and trust in myself to succeed.",
        "I am surrounded by positivity and abundance.",
        "I am focused and determined to achieve my goals.",
        "I am worthy of love, success, and happiness.",
        "I am capable of overcoming any obstacle that comes my way.",
        "I am blessed with endless opportunities for growth and success.",
        "I am grateful for my health, my family, and all the good things in my life.",
        "I am motivated to work hard and achieve my dreams.",
        "I am in control of my thoughts and emotions, and I choose to focus on the positive.",
        "I am confident in myself and my abilities to succeed.",
        "I am surrounded by love, support, and positive energy.",
        "I am grateful for the present moment and all the blessings it brings.",
        "I am strong, resilient, and capable of facing any challenge.",
        "I am worthy of all the good things that come my way.",
        "I am grateful for my talents, skills, and abilities.",
        "I am open to new ideas, experiences, and opportunities.",
        "I am excited to see what the day has in store for me, and I am ready to make the most of it."
    
    
    ]
    var body: some View {
        ZStack {
            Image(backgroundImages[currentImageIndex]).resizable().aspectRatio( contentMode: .fill).blur(radius: 1)
                .edgesIgnoringSafeArea(.all)
            TabView {
                
                ForEach(Affrimation, id: \.id) { Affrimation in
                    VStack {
                        Rectangle().frame(width: 341, height: 602).foregroundColor(.white.opacity(0.8)).shadow(radius: 4).cornerRadius(10).overlay(
                            //                        Image(Affrimation.image)
                            //                            .resizable()
                            //                            .aspectRatio(contentMode: .fit)
                            //                            .padding(.horizontal, 20)
//Affrimation.text
                            Text(texts[currentTextIndex])
                                .font(.title)
                                .fontWeight(.semibold)
                                .foregroundColor(Color("green").opacity(0.8))
                                .padding())
                        .onAppear(){
                                        self.currentTextIndex = Int.random(in: 0..<19)
                                    }
                        
                        
                        
                    }
                    .padding()
                    
                    //                    .background(Color.brown.opacity(0.3))
                    .cornerRadius(10)
                    .shadow(radius: 5)
                }
            }
            .tabViewStyle(PageTabViewStyle())
            .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .interactive))
            
        }.onAppear {
            self.currentImageIndex = Int.random(in: 0..<5)
            self.currentTextIndex = Int.random(in: 0..<5)
            
        }
        
        
        
        
    }
}
struct MorningAffrimationPage_Previews: PreviewProvider {
    static var previews: some View {
        MorningAffrimationPage(text: "", image: "")
    }
}

