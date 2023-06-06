//
//  SwiftUIView.swift
//
//
//  Created by Samira Omer on 15/04/2023.
//

import SwiftUI
import UIKit
import SwiftUI

@available(iOS 16.0, *)



struct EventsCalendarView: View {
    @EnvironmentObject var eventStore: EventStore
    @State private var dateSelected: DateComponents?
    @State private var displayEvents = false
    @State private var formType: EventFormType?
    
    var body: some View {
        NavigationView {
            VStack{
                Text("Task Manager").fontWeight(.semibold).font(.title3)
                Spacer()
//                ScrollView {
                    CalendarView(interval: DateInterval(start: .distantPast, end: .distantFuture),
                                 eventStore: eventStore,
                                 dateSelected: $dateSelected,
                                 displayEvents: $displayEvents).accentColor(.black).frame(width: 375, height: 471).cornerRadius(15).background(RoundedRectangle(cornerRadius: 20)
                                    .fill(Color("brown"))
                                                                                                                                               
                                    .shadow(radius: 16))
                    //                    Image("launchScreen")
                    //                        .resizable()
                    //                        .scaledToFit()
                    //                        .frame(width: 140)
//                }
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            formType = .new
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .foregroundColor(Color("green"))
                                .imageScale(.large).font(.title2)
                        }
                    }}
                
                .navigationBarItems(
                    leading:
                        NavigationLink(
                            destination:EventsListView()){
                                Image(systemName: "list.bullet.circle.fill").foregroundColor(Color("green")).imageScale(.large).font(.title2)
                            })
                
                .sheet(item: $formType) { $0 }
                .sheet(isPresented: $displayEvents) {
                    DaysEventsListView(dateSelected: $dateSelected)
                    
                    //            }.navigationBarItems(
                    //                trailing:
                    //                    NavigationLink(
                    //                        destination:formType = .new){
                    //                            Image(systemName: "plus").foregroundColor(Color("green")).imageScale(.large)
                    //                        })
                    
                    
                        .navigationTitle("Calendar View")
                }
                
            }.padding(69).background(Color("Background"))
        }
    }
    
}


struct EventsCalendarView_Previews: PreviewProvider {
   

    static var previews: some View {
        if #available(iOS 16.0, *) {
            EventsCalendarView()
                .environmentObject(EventStore(preview: true)).accentColor(Color("green"))
        } else {
            // Fallback on earlier versions
        }
    }
}
