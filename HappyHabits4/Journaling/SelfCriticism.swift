//
//  SelfCriticism.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI
@available(iOS 16.0, *)
struct SelfCriticism: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack (alignment: .topLeading){
            Color("Background")
                .edgesIgnoringSafeArea(.all)
            
            
            ScrollView {
                VStack(spacing: 30){
                    
                    
                    Text("Beating self-criticism can be a difficult and ongoing process, but here are some strategies that may help:").opacity(0.9)
                    
                    VStack(spacing: 20){
                        Text("1. Practice self-compassion: Treat yourself with the same kindness, concern, and support that you would offer to a good friend who is struggling. Be gentle with yourself and acknowledge that it's okay to make mistakes and not be perfect.")
                        Divider()
                        Text("2. Challenge your negative self-talk: When you catch yourself engaging in self-criticism, challenge those negative thoughts by asking yourself if they are based in reality or if there is evidence to support them. Try to reframe those thoughts in a more positive and realistic light.")
                        Divider()
                        Text("3. Focus on your strengths: Make a list of your strengths and accomplishments and refer to it when you are feeling self-critical. Celebrate your successes and remind yourself of the things you do well.")
                        Divider()
                        Text("4. Set realistic expectations: Be realistic about what you can and cannot achieve, and set goals that are challenging but attainable. Avoid setting yourself up for failure by setting unrealistic expectations.")
                        Divider()
                        Text("5. Seek support: Talk to a trusted friend, family member, or mental health professional about your struggles with self-criticism. Sometimes it can be helpful to get an outside perspective and support.")}.font(.callout).opacity(0.7)
                    
                }
                    
                    
                .padding().navigationTitle("Ways to Avoid Self-Criticism")
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button {
                                dismiss()
                            } label: {
                                Text ("Back").font(.callout).fontWeight(.semibold)
                            }
                        }}
//                    .toolbar {
//                        ToolbarItem(placement: .navigationBarLeading) {
//                            Button {
//                                dismiss()
//                            } label: {
//                                Text ("Cancel").font(.callout).fontWeight(.semibold)
//                            }
//                    }}
            }
            
        }.navigationBarBackButtonHidden(true)
    }
}


@available(iOS 16.0, *)
struct SelfCriticism_Previews: PreviewProvider {
    static var previews: some View {
        SelfCriticism()
    }
}
