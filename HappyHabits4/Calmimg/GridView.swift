//
//  GridView.swift
//  HappyHabits4
//
//  Created by Samira Omer on 13/05/2023.
//

import SwiftUI
import AVFAudio


struct GridView: View {
    @StateObject var audioManager = AudioManager(player: AVAudioPlayer())
    let meditations = [
        Meditation(title: "1 Minute Relaxing Meditation", description: "Clear your mind and slumber into nothingness. Waterfalls or running water: The sound of flowing water can be very calming and create a serene atmosphere.", duration: 70, track: "waterstream", image: "waterfall"),
        Meditation(title: "5 mintue Relaxing Running Water", description: "The sound of rain can be very relaxing and help to create a peaceful atmosphere. It can also be helpful for masking other sounds, such as traffic or other urban noise. Find inner peace and focus.", duration: 300, track: "soft-rain", image: "waterwave2"),
        Meditation(title: "5 Minute Sleep Meditation Fireplace Crackling", description: "Fall into deep sleep and sweet dreams.", duration: 300, track: "fireplace-crackling", image: "firePlace2"),
        Meditation(title: "1 Minute Relaxing Whitenoise Meditation", description: "The sound of waves crashing on the shore can be very soothing and calming. Scan your body and release tension.", duration: 600, track: "whitenoise", image: "forestRain"),
        Meditation(title: "10 Minute Relaxing Whitenoise Meditation", description: "While not technically a nature sound, white noise can be very effective for relaxation and creating a peaceful atmosphere. Practice love and compassion towards yourself and others.", duration: 900, track: "whitenoise", image: "image4"),
        Meditation(title: ".Birds Singing in a Forest.20 Minute Yoga Nidra Meditation", description: "Experience deep relaxation and restful sleep. The sounds of birds chirping, leaves rustling is calming and creates a sense of tranquility.", duration: 1200, track: "ocean", image: "image5")
        //White noise: While not technically a nature sound, white noise can be very effective for relaxation and creating a peaceful atmosphere.
        //Waterfalls or running water: The sound of flowing water can be very calming and create a serene atmosphere.
        //Ocean waves: The sound of waves crashing on the shore can be very soothing and calming, and is often used in guided meditations and relaxation exercises.
       // Rain: The sound of rain can be very relaxing and help to create a peaceful atmosphere. It can also be helpful for masking other sounds, such as traffic or other urban noise.
       // Forest or nature sounds: The sounds of birds chirping, leaves rustling, and other natural sounds can be very calming and create a sense of tranquility.
    ]
    
    struct MeditationID: Hashable, Identifiable, Equatable {
        let id = UUID()
        let meditation: Meditation
        func hash(into hasher: inout Hasher) {
                hasher.combine(id)
            }
        static func ==(lhs: MeditationID, rhs: MeditationID) -> Bool {
            return lhs.id == rhs.id
        }
    }
    
    var meditationIDs: [MeditationID] {
        meditations.map { MeditationID(meditation: $0) }
    }
    
    let gridItemSize = (UIScreen.main.bounds.width - 30) / 2 // 30 = padding (10) + spacing (10) * 2
    
    var body: some View {
        ZStack{
            
            Color("Background")
                .edgesIgnoringSafeArea(.all)
//            NavigationView {
                LazyVGrid(columns: Array(repeating: .init(.fixed(gridItemSize)), count: 2), spacing: 10) {
                    ForEach(meditationIDs) { meditationID in
                        NavigationLink(destination: MeditationView(meditationVM: MeditationViewModel(meditation: meditationID.meditation)).environmentObject(audioManager)) {
                            ZStack {
                                Image(meditationID.meditation.image)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: gridItemSize, height: gridItemSize)
                                    .cornerRadius(24).blur(radius: 0.8)
                                
                                Text(meditationID.meditation.title)
                                    .font(.title3)
                                    .fontWeight(.semibold).foregroundColor(.white).environmentObject(audioManager)
                            }
                        }
                    }
                }
                .padding(10)
                .navigationTitle("Meditations")
//            }
            
        }
    }
}
struct GridView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView{
            GridView()
                .environmentObject(AudioManager(player: AVAudioPlayer()))
            
        }
    }
}
