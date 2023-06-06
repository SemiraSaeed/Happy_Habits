//
//  EventFormView.swift
//  HappyHabits4
//
//  Created by Samira Omer on 25/04/2023.
//

import SwiftUI

@available(iOS 16.0, *)
struct EventFormView: View {
    @EnvironmentObject var eventStore: EventStore
    @StateObject var viewModel: EventFormViewModel
    @Environment(\.dismiss) var dismiss
    @FocusState private var focus: Bool?
    
    
    var body: some View {
        ZStack {
            Color("Background")
                .edgesIgnoringSafeArea(.all)
            NavigationView {
                VStack {
                    Form {
                        DatePicker(selection: $viewModel.date) {
                            Text("Date and Time")
                        }
//                        .listRowBackground(Color.white.opacity(0.8))
                        
                        TextField("Note", text: $viewModel.note , axis: .vertical)
                        
                        .focused($focus, equals: true)
//                        .listRowBackground(Color.white.opacity(0.8))
                        
                        Picker("Event Type", selection: $viewModel.eventType) {
                            ForEach(Event.EventType.allCases) {eventType in
                                Text(eventType.icon + " " + eventType.rawValue.capitalized)
                                    .tag(eventType)
                            }
                            
                        }.padding()
//                            .overlay(
//                            // Add the outline
//                            RoundedRectangle(cornerRadius: 8)
//                                .background(RoundedRectangle(cornerRadius: 2))
//                                .foregroundColor(.white).opacity(0.1)
//                                .frame(width: 349, height: 111)
//                       ).listRowSeparator(.hidden)
//
                        Section(footer:
                                    HStack {
                            Spacer()
                            Button {
                                if viewModel.updating {
                                    // update this event
                                    let event = Event(id: viewModel.id!,
                                                      eventType: viewModel.eventType,
                                                      date: viewModel.date,
                                                      note: viewModel.note)
                                    eventStore.update(event)
                                } else {
                                    // create new event
                                    let newEvent = Event(eventType: viewModel.eventType,
                                                         date: viewModel.date,
                                                         note: viewModel.note)
                                    eventStore.add(newEvent)
                                }
                                dismiss()
                            }
                        label: {
                            Text(viewModel.updating ? "Update Event" : "Add Event")
                        }
                        .buttonStyle(.borderedProminent).foregroundColor(.black)
                        .disabled(viewModel.incomplete)
                            Spacer()
                        }
                        ) {
                            EmptyView()
                        }
                    }.accentColor(.white).scrollContentBackground(.hidden)
//                        .foregroundColor(.black)
                        .listRowSeparator(.hidden).background(Color("Background"))
                        
                }
                .navigationTitle(viewModel.updating ? "Update" : "New Event")
                .onAppear {
                    focus = true
                }
            }
            
        }
    }
    
}

@available(iOS 16.0, *)
struct EventFormView_Previews: PreviewProvider {
    static var previews: some View {
        EventFormView(viewModel: EventFormViewModel())
            .environmentObject(EventStore()).accentColor(Color("green"))
    }
}
