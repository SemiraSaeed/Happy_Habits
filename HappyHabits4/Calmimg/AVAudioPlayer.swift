////
////  AVAudioPlayer.swift
////  HappyHabits4
////
////  Created by Samira Omer on 24/05/2023.
////
//
//import SwiftUI
//
//
//
//import AVFoundation
//
//struct AudioPlayerView: UIViewRepresentable {
//    let audioPlayer: AVAudioPlayer
//    let slider = UISlider()
//
//    func makeUIView(context: Context) -> UISlider {
//        slider.addTarget(self, action: #selector(sliderValueChanged(_:)), for: .valueChanged)
//        return slider
//    }
//
//    func updateUIView(_ uiView: UISlider, context: Context) {
//        uiView.value = Float(audioPlayer.currentTime)
//        uiView.maximumValue = Float(audioPlayer.duration)
//    }
//
//    func makeCoordinator() -> Coordinator {
//        Coordinator(audioPlayer: audioPlayer, slider: slider)
//    }
//
//    @objc func sliderValueChanged(_ sender: UISlider) {
//        audioPlayer.currentTime = TimeInterval(sender.value)
//    }
//
//    class Coordinator: NSObject {
//        let audioPlayer: AVAudioPlayer
//        let slider: UISlider
//
//        init(audioPlayer: AVAudioPlayer, slider: UISlider) {
//            self.audioPlayer = audioPlayer
//            self.slider = slider
//        }
//
//        func updateSlider() {
//            slider.value = Float(audioPlayer.currentTime)
//        }
//    }
//}
////struct AVAudioPlayer_Previews: PreviewProvider {
////    static var previews: some View {
////        AVAudioPlayer()
////    }
////}
