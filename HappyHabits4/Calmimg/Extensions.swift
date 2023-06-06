//
//  Extensions.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import Foundation

extension DateComponentsFormatter{
    
    static let abberviated: DateComponentsFormatter = {
        print("Intializing DateComponentsFormatter.abberviated")
        let formatter = DateComponentsFormatter()
        
        formatter.allowedUnits = [.hour, .minute, .second]
        formatter.unitsStyle = .abbreviated
        
        return formatter
    }()
    static let positional: DateComponentsFormatter = {
        print("Intializing DateComponentsFormatter.positional")
        let formatter = DateComponentsFormatter()
        
        formatter.allowedUnits = [.minute, .second]
        formatter.unitsStyle = .positional
        formatter.zeroFormattingBehavior = .pad
        
        return formatter
    }()
    
    
    
}
