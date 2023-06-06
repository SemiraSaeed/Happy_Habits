//
//  NightAffrimationPage.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI

struct NightAffrimationPage: View {
    var Affrimation: [MorningAffrimation] = MorningAffrimationsList.Affrim
    let text: String
    let image: String
    
    let backgroundImages = [ "img6", "img3", "img5", "img7", "img8","img7"]
    @State private var currentTextIndex = Int.random(in: 0..<19)
    
    @State private var currentImageIndex = Int.random(in: 0..<5)
    let texts = [
        "I am thankful for all the good things that happened to me today.",
        "I release any stress or tension from the day and welcome peace and relaxation.",
        "I am proud of the progress I made today towards my goals.",
        "I am grateful for the people in my life who support and love me.",
        "I am at peace with the events of the day and ready for a good night's sleep.",
        "I am grateful for the opportunities that came my way today.",
        "I am confident in my ability to handle any challenges that may arise tomorrow.",
        "I am worthy of rest and relaxation, and I prioritize self-care in my life.",
        "I am grateful for the lessons I learned today, and I use them to grow and improve.",
        "I am surrounded by positivity and good energy, even in the evening.",
        "I am grateful for the blessings that I have in my life, big and small.",
        "I am at peace with myself and the world around me.",
        "I am grateful for the progress I made towards my personal and professional goals.",
        "I am loved and valued by the people in my life.",
        "I am grateful for the opportunities to learn and grow that came my way today.",
        "I am at ease with myself and my accomplishments for the day.",
        "I am grateful for the moments of joy and happiness that I experienced today.",
        "I am thankful for the healthy choices I made for my mind, body, and soul today.",
        "I am grateful for the opportunity to rest and rejuvenate my mind and body.",
        "I am ready to let go of any negative thoughts or emotions from the day and embrace a peaceful and restful evening.",
    
    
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
struct NightAffrimationPage_Previews: PreviewProvider {
    static var previews: some View {
        NightAffrimationPage(text: "", image: "")
    }
}
