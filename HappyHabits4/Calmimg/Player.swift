//
//  Player.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI
import AVFAudio

struct Player: View {
//    @StateObject var audioManager = AudioManager()
    @EnvironmentObject var audioManager: AudioManager
    var meditationVM: MeditationViewModel
    var isPreview: Bool = false
    @State private var value: Double = 0.0
    @State private var isEditing: Bool = false
    @Environment (\.dismiss) var dismiss
    
    //    MARK: This makes the slider slide
    let timer = Timer
        .publish(every: 0.5, on: .main, in: .common)
        .autoconnect()
    var body: some View {
        ZStack{
            //            MARK: Background Image
            
            Image(meditationVM.meditation.image)
                .resizable()
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width )
                .environmentObject(audioManager)
                .ignoresSafeArea()
            Rectangle()
                .background(.thinMaterial)
                .opacity(0.3)
                .ignoresSafeArea()
            VStack(spacing: 80){
                
                
                    Button {
                        audioManager.stop()
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 36))
                            .foregroundColor(.white).padding(.trailing,305)
                    }
                    
//                                                            Spacer()
                
                
                
                //            MARK: Title
                Text(meditationVM.meditation.title)
                    .font(.title)
                    .foregroundColor(.white)
//                Spacer()
//                VStack{
//                    Slider(value: $value, in: 0...160)}.frame(width: 285)
                if let player = audioManager.player {
                    VStack(spacing: 5){
                        Slider (value: $value, in: 0...player.duration ){  editing in
                            
                            print("editing", editing)
                            isEditing = editing
                            if !editing{
                                player.currentTime = value
                                //                                audioManager.player?.currentTime = audioManager.value
                            }
                            
                        }.accentColor(.white)
                        
                        //                            .frame(width: 335)
                        
                        
                        //                            .padding(.horizontal,195)}
                        HStack(spacing: 244){
                            Text (DateComponentsFormatter.positional.string(from: player.currentTime) ?? "0:00")
                            //                        Text("0:00")
                            
                            //                                                    Spacer()
                            Text (DateComponentsFormatter.positional.string(from: player.duration - player.currentTime) ?? "0:00")
//                            Text("1:00")
                        }.font(.caption)
                        .foregroundColor(.white)}.padding()
                    
                 
                    
                    HStack{
                        
                        //                MARK: Repeat button
                        let color: Color = audioManager.isLooping ? .teal : .white
                        PlayerButton(systemName: "repeat", color: color) {
                            audioManager.toggleLoop()
                        }
                        Spacer()
                        //                MARK: backward button
                        PlayerButton(systemName: "gobackward.10") {
                            player.currentTime -= 10
                        }
                        Spacer()
                        //                MARK: play/pause button
                        PlayerButton(systemName: audioManager.isPlaying ? "pause.circle.fill" : "play.circle.fill" , fontSize: 44) {
                            audioManager.playPause()
                        }
                        Spacer()
                        //                MARK: forward button
                        PlayerButton(systemName: "goforward.10") {
                            player.currentTime += 10
                        }
                        Spacer()
                        //                MARK: `Stop` button
                        PlayerButton(systemName: "stop.fill") {
                            audioManager.stop()
                            dismiss()
                        }
                        
                    }
                    .frame(width: 335)}
            }
       }.onAppear{
//            AudioManager.shared.startPlayer(track: meditationVM.meditation.track)
//            audioManager.startPlayer(track: meditationVM.meditation.track, isPreview: isPreview )
            audioManager.startPlayer(track: meditationVM.meditation.track, isPreview: false)
            
        }
        
//    MARK: This makes the slider slide
        .onReceive(timer) { _ in
            guard let player = audioManager.player, isEditing else { return }
            value = player.currentTime
        }
        
    }
    
}

struct Player_Previews: PreviewProvider {
    static let meditationVM = MeditationViewModel(meditation: Meditation.data)

    static var previews: some View {
        Player(meditationVM: meditationVM, isPreview: true )
            .environmentObject(AudioManager(player: AVAudioPlayer()))
    }
    
}
