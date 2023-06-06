//
//  NewJournal.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI

@available(iOS 16.0, *)
struct NewJournal: View {
    @Environment(\.dismiss) var dismiss
    @State var words1: String
    @State var words2: String
    var body: some View {
        ZStack (alignment: .topLeading){
            Color("Background")
                .edgesIgnoringSafeArea(.all)
            
            VStack{
                Text("3 Things you're gratful for today about yourself...").opacity(0.7)
                
                TextField("", text: $words1, axis: .vertical)
                
                // Add the outline
                Spacer()
                Text("Remember that beating self-criticism is a process, and it may take time and effort to overcome. Be kind to yourself and keep working towards a more positive and self-compassionate mindset.").opacity(0.7)
                NavigationLink(
                    destination: SelfCriticism())
                {
                    ZStack{
                        Rectangle().foregroundColor(.white).opacity(0.8)
                            .frame(width: 259, height: 100)
                            .cornerRadius(15).shadow(radius: 3)
                        Text("To read more on ways to avoid self-criticism ")
                            .foregroundColor(.black)
                            .font(.callout).fontWeight(.regular).padding()
                        
                    }.frame(width: 205, height: 130).padding(.bottom, 21)
                    
                }
                
                
               
            }.padding()
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            dismiss()
                        } label: {
                            Text ("Done").font(.callout).fontWeight(.semibold)
                        }
                    }}
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button {
                            dismiss()
                        } label: {
                            Text ("Cancel").font(.callout).fontWeight(.semibold)
                        }
                    }}
            
        }.navigationBarBackButtonHidden(true).navigationTitle("Gratitude")
    }
}

@available(iOS 16.0, *)
struct NewJournal_Previews: PreviewProvider {
    static var previews: some View {
        NewJournal(words1: "...", words2: "...")
    }
}
