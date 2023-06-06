//
//  InBetweenAffrimationPage.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI

struct InBetweenAffrimationPage: View {
    var Affrimation: [MorningAffrimation] = MorningAffrimationsList.Affrim
    let text: String
    let image: String
    
    let backgroundImages = [ "img6", "img3", "img4", "img5", "img7", "img8"]
    @State private var currentTextIndex = Int.random(in: 0..<19)
    
    @State private var currentImageIndex = Int.random(in: 0..<5)
    let texts = [
        "I am focused and productive, and I accomplish my tasks with ease.",
        "I am capable of handling any challenge that comes my way.",
        "I am confident in my abilities to succeed at work.",
        "I am grateful for my job and the opportunities it provides.",
        "I am organized and efficient in my work.",
        "I am motivated to do my best and achieve my goals.",
        "I am a valuable member of my team and contribute to its success.",
        "I am calm and centered, even in high-pressure situations. I am capable of overcoming any obstacle that comes my way.",
        "I am open to learning and growing in my role.I am blessed with endless opportunities for growth and success.",
        "I am creative and innovative in my approach to work.",
        "I am respected and appreciated by my colleagues and superiors.",
        "I am committed to excellence in all that I do. I am in control of my thoughts ",
        "I am able to prioritize my work and manage my time effectively.",
        "I am confident in my ability to handle any feedback or criticism.",
        "I am able to maintain a positive attitude even in difficult circumstances.",
        "I am constantly improving and developing my skills and knowledge. I am strong, resilient, and capable of facing any challenge.",
        "I am proactive and take initiative in my work.",
        "I am worthy of all the good things that come my way.",
        "I am able to balance my work and personal life effectively.",
        "I am grateful for my talents, skills, and abilities.",
        "I am grateful for the support and encouragement of my colleagues.",
        "I am proud of my accomplishments at work and excited for what the future holds.",
        "I am focused and productive, and I accomplish my tasks with ease."
    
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
                                .fontWeight(.medium)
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
struct InBetweenAffrimationPage_Previews: PreviewProvider {
    static var previews: some View {
        InBetweenAffrimationPage(text: "", image: "")
    }
}
