//
//  DaysEventsListView.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI

@available(iOS 16.0, *)
struct DaysEventsListView: View {
    @EnvironmentObject var eventStore: EventStore
    @Binding var dateSelected: DateComponents?
    @State private var formType: EventFormType?
    
    var body: some View {
        ZStack {
            
            NavigationView {
                Group {
                    if let dateSelected {
                        let foundEvents = eventStore.events
                            .filter {$0.date.startOfDay == dateSelected.date!.startOfDay}
                        List {
                            ForEach(foundEvents) { event in
                                ListViewRow(event: event, formType: $formType)
                                    .swipeActions {
                                        Button(role: .destructive) {
                                            eventStore.delete(event)
                                        } label: {
                                            Image(systemName: "trash")
                                        }
                                    }
                                    .sheet(item: $formType) { $0 }
                            }
                        }.listStyle(.plain).background(Color("Background").opacity(0.5))
                    }
                }
                .navigationTitle(dateSelected?.date?.formatted(date: .long, time: .omitted) ?? "")
            }
            
        }
    }
}

@available(iOS 16.0, *)
struct DaysEventsListView_Previews: PreviewProvider {
    static var dateComponents: DateComponents {
        var dateComponents = Calendar.current.dateComponents(
            [.month,
             .day,
             .year,
             .hour,
             .minute],
            from: Date())
        dateComponents.timeZone = TimeZone.current
        dateComponents.calendar = Calendar(identifier: .gregorian)
        return dateComponents
    }
static var previews: some View {
        DaysEventsListView(dateSelected: .constant(dateComponents))
            .environmentObject(EventStore(preview: true)
            ).accentColor(Color("green"))
    }
}
