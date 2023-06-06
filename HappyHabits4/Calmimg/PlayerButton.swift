//
//  PlayerButton.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI

struct PlayerButton: View {
    var systemName: String = "play"
    var fontSize: CGFloat = 24
    var color: Color = .white
    var action: () -> Void
    
    var body: some View {
        
        Button{
            action ()
        } label: {
            Image (systemName: systemName)
                .font (.system(size: fontSize))
                .foregroundColor (color)
        }
        
        
    }
}

struct PlayerButton_Previews: PreviewProvider {
    static var previews: some View {
        PlayerButton(action: {}).preferredColorScheme(.dark)
    }
}
