//
//  ContentView.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 09.11.2026.
//

import SwiftUI
import OpenAPIRuntime
import OpenAPIURLSession


//MARK: - MainViewNavigationList

enum MainViewNavigationList: Hashable {
    case destinationView
    case scheduleView
    case userAgreementView
    case stationView
}

//MARK: - ContentView

struct ContentView: View {
    
    //MARK: - Environment properties
    
    @Environment(\.colorScheme) private var colorScheme
    
    //MARK: - State properties
    
    @State private var isServerError: Bool = false
    @State private var isButtonClick: Bool = false
    @State private var direction: String = ""
    @State private var path: NavigationPath = NavigationPath()
    @State private var showModal = false
    @State private var currentStory: [StoryModel] = []
    @State private var isFrom: Bool = true
    
    //MARK: - State objects
    
    @StateObject private var storyCollectionViewModel = StoryViewModel()
    @StateObject private var contentViewModel = ContentViewModel()
    @StateObject private var stationViewModel = StationViewModel()
    @StateObject private var destinationViewModel = DestinationViewModel()
    @StateObject private var scheduleViewModel = ScheduleViewModel()
    @StateObject private var scheduleFilterViewModel = ScheduleFilterViewModel()
    @StateObject private var networkMonitor = NetworkMonitor()
    
    //MARK: - Private properties
    
    private var fromButtonPlaceholder = "Откуда"
    private var toButtonPlaceholder = "Куда"
    private let client = try? Client(
        serverURL: Servers.Server1.url(),
        transport: URLSessionTransport()
    )
    
    //MARK: - Body
    
    var body: some View {
        let rows = [
            GridItem(.fixed(140))
        ]
        NavigationStack(path: $path) {
            ZStack {
                TabView {
                    VStack {
                        if networkMonitor.isConnected && !isServerError {
                            VStack (spacing: 16) {
                                ScrollView (.horizontal, showsIndicators: false) {
                                    LazyHGrid(rows: rows , alignment: .center, spacing: 12) {
                                        ForEach($storyCollectionViewModel.storiesCollection) { $stories in
                                            StoryCell(storyCollectionModel: stories)
                                                .onTapGesture {
                                                    currentStory = stories.story
                                                    showModal = true
                                                    stories.isShowed = true
                                                }
                                                .fullScreenCover(isPresented: $showModal) {
                                                    StoriesFeedView(showModal: $showModal, stories: $currentStory)
                                                }
                                        }
                                    }
                                }
                                .padding(.bottom, 44)
                                
                                ZStack() {
                                    RoundedRectangle(cornerRadius: 20)
                                        .foregroundStyle(.ypBlueIOS)
                                    
                                    HStack() {
                                        VStack() {
                                            TextField("", text: $contentViewModel.fromTextField, prompt: Text(isButtonClick ? toButtonPlaceholder : fromButtonPlaceholder).foregroundStyle(.ypGrayIOS))
                                                .multilineTextAlignment(.leading)
                                                .padding()
                                                .font(.system(size: 17, weight: .regular))
                                                .foregroundStyle(.ypBlackIOS)
                                                .disabled(true)
                                                .contentShape(Rectangle())
                                                .onTapGesture {
                                                    isFrom = true
                                                    path.append(MainViewNavigationList.destinationView)
                                                }
                                            TextField("", text: $contentViewModel.toTextField, prompt: Text(isButtonClick ? fromButtonPlaceholder : toButtonPlaceholder).foregroundStyle(.ypGrayIOS))
                                                .multilineTextAlignment(.leading)
                                                .padding()
                                                .font(.system(size: 17, weight: .regular))
                                                .foregroundStyle(.ypBlackIOS)
                                                .disabled(true)
                                                .contentShape(Rectangle())
                                                .onTapGesture {
                                                    isFrom = false
                                                    path.append(MainViewNavigationList.destinationView)
                                                }
                                        }
                                        .background(.ypWhiteIOS)
                                        .clipShape(RoundedRectangle(cornerRadius: 20))
                                        
                                        Button(action: {
                                            isButtonClick.toggle()
                                            let temp = contentViewModel.toTextField
                                            contentViewModel.toTextField = contentViewModel.fromTextField
                                            contentViewModel.fromTextField = temp
                                            
                                            let replaceStationCodes = contentViewModel.toStationCode
                                            contentViewModel.toStationCode = contentViewModel.fromStationCode
                                            contentViewModel.fromStationCode = replaceStationCodes
                                            
                                        }) {
                                            
                                            Image(.changeButton)
                                                .resizable()
                                                .frame(width: 36, height: 36)
                                                .padding(.trailing, 6)
                                                .padding(.leading, 16)
                                                .padding(.top, 30)
                                                .padding(.bottom, 30)
                                        }
                                    }
                                    .padding(.leading, 16)
                                    .padding(.trailing, 16)
                                    .padding(.top, 16)
                                    .padding(.bottom, 16)
                                }
                                .padding(.trailing, 16)
                                .background(.ypWhiteIOSDark)
                                
                                Button(action: {
                                    self.direction = "\(contentViewModel.fromTextField) → \(contentViewModel.toTextField)"
                                    scheduleViewModel.fromStationCode = contentViewModel.fromStationCode
                                    scheduleViewModel.toStationCode = contentViewModel.toStationCode
                                    scheduleViewModel.isLoading = true
                                    scheduleViewModel.intervals.removeAll()
                                    scheduleFilterViewModel.resetFilter()
                                    path.append(MainViewNavigationList.scheduleView)
                                }) {
                                    Text("Найти")
                                        .frame(width: 150, height: 60)
                                        .font(.system(size: 17, weight: .bold))
                                        .foregroundStyle(.ypWhiteIOS)
                                        .background(.ypBlueIOS)
                                        .cornerRadius(16)
                                        .contentShape(Rectangle())
                                }
                                
                                .opacity(!contentViewModel.fromTextField.isEmpty && !contentViewModel.toTextField.isEmpty ? 1 : 0)
                            }
                            .padding(.top, 24)
                            .padding(.leading, 16)
                            .padding(.bottom, 273)
                            .background(.ypWhiteIOSDark)
                        }else {
                            VStack{
                                Spacer()
                                if !networkMonitor.isConnected {
                                    InternetErrorView()
                                } else {
                                    ServerErrorView()
                                }
                                Spacer()
                            }
                        }
                    }
                    .tabItem {
                        Image(colorScheme == .dark ? .tabBarMainDark : .tabBarMainLight)
                    }
                    VStack() {
                        Spacer()
                        HStack{
                            Spacer()
                            SettingsView(path: $path, networkMonitor: networkMonitor)
                            Spacer()
                        }
                        Spacer()
                    }
                    .background(.ypWhiteIOSDark)
                    .tabItem {
                        Image(.tabBarSettings)
                    }
                }
                if colorScheme == .light {
                    Divider()
                        .frame(height: 1)
                        .background(.ypGrayIOS)
                        .padding(.top, 651)
                }
            }
            .navigationDestination(for: MainViewNavigationList.self) { view in
                switch view {
                case . destinationView:
                    DestinationView(viewModel: destinationViewModel, stationViewModel: stationViewModel, contentViewModel: contentViewModel, networkMonitor: networkMonitor, path: $path, isFrom: $isFrom)
                case .scheduleView:
                    ScheduleView(scheduleViewModel: scheduleViewModel, scheduleFilterViewModel: scheduleFilterViewModel, networkMonitor: networkMonitor, direction: $direction,  path: $path)
                case .userAgreementView:
                    UserAgreementView(networkMonitor: networkMonitor)
                case .stationView:
                    StationView(stationViewModel: stationViewModel, contentViewModel: contentViewModel, networkMonitor: networkMonitor, path: $path, isFrom: $isFrom)
                }
            }
            .navigationTitle("")
        }
        .accentColor(colorScheme == .light ? .ypBlackIOS : .ypWhiteIOS)
        .task {
            await networkMonitor.isOnline()
        }
    }
}

//MARK: - Preview

#Preview {
    ContentView()
}
