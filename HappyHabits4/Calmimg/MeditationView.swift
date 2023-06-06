//
//  SwiftUIView.swift
//
//
//  Created by Samira Omer on 17/04/2023.
//

import SwiftUI
import AVFAudio

struct MeditationView: View {
    //    for content view
    
    //    MeditationView(meditationVM: MeditationViewModel(meditation: Meditation.data))
    @StateObject var meditationVM: MeditationViewModel
    @State private var showPlayer = false
    var body: some View {
        
        VStack(spacing: 0){
            //MARK: Image
            
            Image(meditationVM.meditation.image)
                .resizable()
                .scaledToFill()
                .frame(height: UIScreen.main.bounds.height / 3 )
            
            //            MARK: Mediation Details
            
            ZStack{
                //                MARK: Background
                Color("Background1")
                
                VStack(alignment: .leading, spacing: 24)  {
                    //                    MARK: Duration & type
                    VStack(alignment: .leading, spacing: 8){
                        Text("Music")
                        Text(DateComponentsFormatter.abberviated.string(from: meditationVM.meditation.duration) ??
                             meditationVM.meditation.duration.formatted() + "S")
                        
                    }.font(.subheadline)
                        .textCase(.uppercase)
                        .opacity(0.7)
                    
                    //                MARK: Title
                    Text(meditationVM.meditation.title).font(.title)
                    
                    Button {
                        showPlayer = true
                    } label: {
                        Label("Play", systemImage: "play.fill")
                            .font(.headline)
                            .foregroundColor(Color("Background"))
                            .padding(.vertical,10)
                            .frame(maxWidth: .infinity)
                            .background(Color("green"))
                            .cornerRadius(10)
                    }
                    
                    //                MARK:Description
                    Text(meditationVM.meditation.description)
                    
                    Text("Related").font(.title).fontWeight(.medium).padding(.top)
                    ScrollView(.horizontal, showsIndicators: false){
                        HStack(  spacing: -4){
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
                            
                        }.padding(.leading, -18)
                        
                    }.frame(height: 131)
                    Spacer()
                    
                }
                .foregroundColor(Color("green"))
                .padding(20)
            }.frame(height: UIScreen.main.bounds.height * 2 / 3 )
            
        }.ignoresSafeArea()
            .fullScreenCover(isPresented: $showPlayer) {
                Player(meditationVM: meditationVM)
            }
    }
}

struct MeditationView_Previews: PreviewProvider {
    
    static let meditationVM = MeditationViewModel(meditation: Meditation.data)
    
    static var previews: some View {
        MeditationView(meditationVM: meditationVM).environmentObject(AudioManager(player: AVAudioPlayer()))
    }
}
