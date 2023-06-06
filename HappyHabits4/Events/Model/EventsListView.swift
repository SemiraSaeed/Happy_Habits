//
//  EventsListView.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI

@available(iOS 16.0, *)
struct EventsListView: View {
    @EnvironmentObject var myEvents: EventStore
    @State private var formType: EventFormType?
    var body: some View {
        ZStack{
            Color("Background")
                .edgesIgnoringSafeArea(.all)
            NavigationView {
                VStack{
                    Text("My Events")
                    List {
                        ForEach(myEvents.events.sorted {$0.date < $1.date }) { event in
                            ListViewRow(event: event, formType: $formType)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        myEvents.delete(event)
                                    } label: {
                                        Image(systemName: "trash")
                                    }
                                }
                        }
                    }
                    
                }
                
                .sheet(item: $formType) { $0 }
//                .toolbar {
//                    ToolbarItem(placement: .navigationBarTrailing) {
//                        Button {
//                            formType = .new
//                        } label: {
//                            Image(systemName: "plus.circle.fill")
//                                .imageScale(.medium)
//                        }
//                    }
//                }
            }
            
        }
    }
}

@available(iOS 16.0, *)
struct EventsListView_Previews: PreviewProvider {
    static var previews: some View {
        EventsListView()
            .environmentObject(EventStore(preview: true)).accentColor(Color("green")).navigationTitle("Calendar Events")
    }
}
