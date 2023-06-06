//
//  MainPage.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI

@available(iOS 16.0, *)
struct MainPage: View {
    
    var body: some View {
        
        ZStack {
            Color("Background")
                .edgesIgnoringSafeArea(.all)
            
            ScrollView{
                VStack(spacing: 29) {
                    
                    //                    HStack{
                    //                        NavigationLink(
                    //                            destination:
                    //                                EventsListView())
                    //                        {
                    //                            Image(systemName: "calendar").imageScale(.large)
                    //
                    //                        }.frame(alignment: .topTrailing)
                    //                        Spacer()
                    Text( Date().formatted(date: .complete, time: .omitted)).foregroundColor(.gray).fontWeight(.semibold)
                    
                    Text("Good To See You!")
                        .font(.title)
                    
                    
                    ZStack(alignment: . topTrailing){
                        
                        
                        Text("The best times to read affrimations are in the morning and in the evening before bed." ).foregroundColor(.accentColor).padding(21).frame(width: 349, height: 130).opacity(0.7)
                            .background(Color("pink").opacity(0.5)).cornerRadius(15)
                        
                    }
                    VStack(alignment: .leading){
                        VStack(alignment: .leading){
                            //                        Image(systemName: "brain.head.profile").foregroundColor(.black)
                            Text("Affrimations")
                                .font(.title2).fontWeight(.semibold)
                            Text("Improve Your Confidence")
                                .font(.caption).fontWeight(.medium).foregroundColor(.gray)
                            
                        }.padding(.leading).padding(.bottom,9)
                        
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack( alignment: .top, spacing: -9){
                                NavigationLink(destination: MorningAffrimationPage(text: "", image: "" ))
                                {
                                    
                                    CategoryView(text: "Morning Affrimations", image: "morning1")
                                    
                                }
                                NavigationLink(destination: InBetweenAffrimationPage(text: "", image: "" ))
                                {
                                    
                                    CategoryView(text: "During the Day ", image: "night")
                                    
                                }
                                NavigationLink(destination: NightAffrimationPage(text: "", image: "" ))
                                {
                                    
                                    CategoryView(text: " Evening Affrimations", image: "img7")
                                    
                                }
                                
                            }.padding(.leading, -4)
                            
                        }.frame(height: 131)
                        
                        
                        VStack(alignment: .leading){
                            Text("Beating Self-Criticism")
                                .font(.title2).fontWeight(.semibold)
                            Text("Dealing With Perfectionism")
                                .font(.caption).fontWeight(.medium).foregroundColor(.gray)
                            
                        }.padding(.leading, 13).padding(.top,55)
                        
                    }
                    
                       NavigationLink(
                            destination: NewJournal(words1: "", words2: ""))
                        {
                            ZStack{
                                Rectangle().foregroundColor(.white).opacity(0.8)
                                    .frame(width: 239, height: 100)
                                    .cornerRadius(15).shadow(radius: 3)
                                Text("Mention 3 things you're Grateful for today about yourself...")
                                    .foregroundColor(.black)
                                    .font(.callout).fontWeight(.medium).padding()
                                
                            }.frame(width: 175, height: 100)
                            
                        
                        
                    }
                }
            }.padding(.top,50)
            
            
        }.navigationBarBackButtonHidden(true)
        
    }
    
}

        
    

struct CategoryView: View{
    let text: String
    let image: String
    var body: some View {
        VStack(alignment: .leading){
            Image(image)
                .resizable() .cornerRadius(15).frame(width: 155, height: 105)
           
            Text(text).font(.callout).fontWeight(.medium).foregroundColor(Color("green"))
            
        }.frame(width: 195, height: 152).padding(.top)
    }
    
}
@available(iOS 16.0, *)
struct JournalingPage_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView{
            MainPage() .environmentObject(EventStore(preview: true))
            
        }
    }
}
