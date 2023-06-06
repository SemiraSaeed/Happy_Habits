////
////  AffrimationPage.swift
////  HappyHabits4
////
////  Created by Samira Omer on 25/04/2023.
////
//
//import SwiftUI
//
//struct AffrimationPage: View {
//
//    var Affrimation1: [MorningAffrimation] = MAffrimationList.Affrim
//
//    @State var show = false
//    var body: some View {
//        ZStack {
//            Color("Background")
//                .edgesIgnoringSafeArea(.all)
//
//                ScrollView(.horizontal){
//                    HStack{
//                    ForEach(Affrimation1, id: \.id) { item in
//                        ListItemA(image: item.image, text: item.text)
//
//                            .sheet(isPresented: $show, content: {
////                                SoundPage()
//                                
//                                //                                .presentationDetents([.height(500)])
//
//                            }).onTapGesture{
//                                show.toggle()
//                            }
//
//                    }
//
//                    }.padding()
//
//            }
//
//        }
//    }
//}
//struct ListItemA: View{
//    var image: String
//    var text: String
//    var body: some View {
//
//        VStack{
//            ZStack{
////                Rectangle()
////                    .frame(width: 159, height: 185)
////                    .foregroundColor(.white).cornerRadius(19)
//                VStack(spacing: 1){
//                    Image(image)
//                        .resizable() .cornerRadius(20).frame(width: 155, height: 155)
//                    Spacer()
//                    Text(text).font(.title2).fontWeight(.bold)
//
//                }
//            }
//
//        }
//
//    }
//}
//
//struct AffrimationPage_Previews: PreviewProvider {
//    static var previews: some View {
//        AffrimationPage()
//    }
//}
