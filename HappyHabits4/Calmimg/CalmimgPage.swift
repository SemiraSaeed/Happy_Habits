//
//  CalmingPage.swift
//  Happy Habits
//
//  Created by Samira Omer on 14/04/2023.
//

import SwiftUI
import AVFAudio


@available(iOS 16.0, *)
struct CalmingPage: View {
    var meditationVM: MeditationViewModel
    @State var show = false
    
    var body: some View {
        
          
//                ZStack {
//                    Color("Background")
//                        .edgesIgnoringSafeArea(.all)
                    VStack{
//                        ScrollView(showsIndicators: false){
                            
                            NavigationLink(destination: MeditationView(meditationVM: meditationVM))
                            {
                                ListItem(image: "", text: "It is designed to help users reduce stress and improve sleep.")
//                                Image(systemName: "house").font(.title).fontWeight(.black).foregroundColor(.black)
                                
                        
                    
                    }
        
                
            
        } .navigationTitle("Coffee Feed")
    }
}
struct ListItem: View, Identifiable{
    
    let samplePhotos = (1...10).map { Photo(name: "img\($0)") }
        let columns = [
            GridItem(.adaptive(minimum: 40))
        ]
    @State var gridLayout: [GridItem] = [ GridItem() ]
    let id = UUID()
    var image: String
    var text: String
    var body: some View {
        NavigationView {
            ScrollView {
               
                    LazyVGrid(columns: gridLayout, alignment: .center, spacing: 10) {
                        
                        ForEach(samplePhotos.indices, id: \.self) { index in
                            
                            Image(samplePhotos[index].name)
                                .resizable()
                                .scaledToFill()
                                .frame(minWidth: 0, maxWidth: .infinity)
                                .frame(height: 200)
                                .cornerRadius(10)
                                .shadow(color: Color.primary.opacity(0.3), radius: 1)
                            
                        }
                    }
                    .padding(.all, 10)
                }

           
        }
        
        
    }
}
struct Photo: Identifiable {
    var id = UUID()
    var name: String
}

@available(iOS 16.0, *)
struct CalmingPage_Previews: PreviewProvider {
    static let meditationVM = MeditationViewModel(meditation: Meditation.data)
    static var previews: some View {
        NavigationView{
            CalmingPage(meditationVM: meditationVM).environmentObject(AudioManager(player: AVAudioPlayer()))
            
        }
    }
}
struct Calmingage_Previews: PreviewProvider {
    static var previews: some View {
      
        ListItem(image: "", text: "")
        
    }
}
