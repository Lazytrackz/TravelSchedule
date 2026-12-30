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
    case whereView
    case fromView
    case scheduleView
    case userAgreementView
}

//MARK: - ContentView

struct ContentView: View {
    
    //MARK: - Environment properties
    
    @Environment(\.colorScheme) var colorScheme
    
    //MARK: - State properties
    
    @State private var isInternetError: Bool = false
    @State private var isServerError: Bool = false
    @State private var whereTextField: String = ""
    @State private var fromTextField: String = ""
    @State private var isButtonClick: Bool = false
    @State private var direction: String = ""
    @State private var path: NavigationPath = NavigationPath()
    @State private var storyCollectionViewModel = StoryViewModel()
    @State private var showModal = false
    @State private var currentStory: [StoryModel] = []
    
    //MARK: - Private properties
    
    private var whereButtonPlaceholder = "Откуда"
    private var fromButtonPlaceholder = "Куда"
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
                        if !isInternetError && !isServerError {
                            VStack {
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
                                            TextField("", text: $whereTextField, prompt: Text(isButtonClick ? fromButtonPlaceholder : whereButtonPlaceholder).foregroundStyle(.ypGrayIOS))
                                                .multilineTextAlignment(.leading)
                                                .padding()
                                                .font(.system(size: 17, weight: .regular))
                                                .foregroundStyle(.ypBlackIOS)
                                                .disabled(true)
                                                .contentShape(Rectangle())
                                                .onTapGesture {
                                                    path.append(MainViewNavigationList.whereView)
                                                }
                                            TextField("", text: $fromTextField, prompt: Text(isButtonClick ? whereButtonPlaceholder : fromButtonPlaceholder).foregroundStyle(.ypGrayIOS))
                                                .multilineTextAlignment(.leading)
                                                .padding()
                                                .font(.system(size: 17, weight: .regular))
                                                .foregroundStyle(.ypBlackIOS)
                                                .disabled(true)
                                                .contentShape(Rectangle())
                                                .onTapGesture {
                                                    path.append(MainViewNavigationList.fromView)
                                                }
                                        }
                                        .background(.ypWhiteIOS)
                                        .clipShape(RoundedRectangle(cornerRadius: 20))
                                        
                                        Button(action: {
                                            isButtonClick.toggle()
                                            let temp = fromTextField
                                            fromTextField = whereTextField
                                            whereTextField = temp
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
                                .background(.ypWhiteIOSDark)
                                
                                if !whereTextField.isEmpty && !fromTextField.isEmpty {
                                    Button(action: {
                                        self.direction = "\(whereTextField) → \(fromTextField)"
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
                                    .padding()
                                }
                            }
                            .padding(.leading, 16)
                            .padding(.trailing, 16)
                            .padding(.bottom, 349)
                            .background(.ypWhiteIOSDark)
                            
                        }else {
                            VStack{
                                Spacer()
                                if isInternetError {
                                    InternetErrorView()
                                } else {
                                    ServerErrorView()
                                }
                                Spacer()
                            }
                        }
                    }
                    .padding(.top, 24)
                    
                    .tabItem {
                        Image(colorScheme == .dark ? .tabBarMainDark : .tabBarMainLight)
                    }
                    VStack() {
                        Spacer()
                        HStack{
                            Spacer()
                            SettingsView(path: $path)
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
                case .whereView:
                    DestinationView(path: $path, destination: $whereTextField)
                case .fromView:
                    DestinationView(path: $path, destination: $fromTextField)
                case .scheduleView:
                    ScheduleView(direction: $direction,  path: $path)
                case .userAgreementView:
                    UserAgreementView()
                }
            }
            .navigationTitle("")
        }
        .accentColor(colorScheme == .light ? .ypBlackIOS : .ypWhiteIOS)
    }
    
    //MARK: - Methods
    
    func testFetchStations() {
        Task {
            do {
                guard let client = self.client else { return }
                let service = NearestStationsService(
                    client: client,
                    apikey: APIConstants.apikey
                )
                print("Fetching stations...")
                let stations = try await service.getNearestStations(
                    lat: 59.864177,
                    lng: 30.319163,
                    distance: 50
                )
                print("Successfully fetched stations: \(stations)")
            } catch {
                print("Error fetching stations: \(error)")
            }
        }
    }
    
    func testFetchCopyright() {
        Task {
            do {
                guard let client = self.client else { return }
                
                let service = CopyrightService(
                    client: client,
                    apikey: APIConstants.apikey
                )
                print("Fetching copyright...")
                let copyright = try await service.getCopyright()
                
                print("Successfully fetched copyright: \(copyright)")
            } catch {
                
                print("Error fetching stations: \(error)")
            }
        }
    }
    
    func testFetchSearch() {
        Task {
            do {
                guard let client = self.client else { return }
                
                let service = SearchService(
                    client: client,
                    apikey: APIConstants.apikey
                )
                print("Fetching search...")
                let search = try await service.getScheduleBetweenStations(
                    from: "c146",
                    to: "c213"
                )
                
                guard let uid = search.segments.flatMap({$0.first?.thread?.uid}) else { return }
                
                testFetchThread(uid)
                
                print("Successfully fetched search: \(uid)")
            } catch {
                print("Error fetching search: \(error)")
            }
        }
    }
    
    func testFetchSchedule() {
        Task {
            do {
                guard let client = self.client else { return }
                let service = ScheduleService(
                    client: client,
                    apikey: APIConstants.apikey
                )
                print("Fetching schedule...")
                let schedule = try await service.getStationSchedule(station: "s9600213")
                print("Successfully fetched schedule: \(schedule)")
                
            } catch {
                print("Error fetching schedule: \(error)")
            }
        }
    }
    
    func testFetchThread(_ uid: String) {
        Task {
            do {
                guard let client = self.client else { return }
                let service = ThreadService(
                    client: client,
                    apikey: APIConstants.apikey
                )
                print("Fetching thread...")
                let thread = try await service.getRouteStations(uid: uid)
                print("Successfully fetched thread: \(thread)")
            } catch {
                print("Error fetching schedule: \(error)")
            }
        }
    }
    
    func testFetchSettlements() {
        Task {
            do {
                guard let client = self.client else { return }
                let service = NearestSettlementService(
                    client: client,
                    apikey: APIConstants.apikey
                )
                print("Fetching settlements...")
                let settlements = try await service.getNearestCity(
                    lat: 59.864177,
                    lng: 30.319163,
                )
                print("Successfully fetched settlements: \(settlements)")
            } catch {
                print("Error fetching settlements: \(error)")
            }
        }
    }
    
    func testFetchCarrier() {
        Task {
            do {
                guard let client = self.client else { return }
                let service = CarrierService(
                    client: client,
                    apikey: APIConstants.apikey
                )
                print("Fetching carrier...")
                let carrier = try await service.getCarrierInfo(code: "680")
                print("Successfully fetched carrier: \(carrier)")
                
            } catch {
                print("Error fetching carrier: \(error)")
            }
        }
    }
    
    func testFetchStationList() {
        Task {
            do {
                guard let client = self.client else { return }
                
                let service = StationListService(
                    client: client,
                    apikey: APIConstants.apikey
                )
                
                print("Fetching station list...")
                let stationList = try await service.getAllStations()
                
                print("Successfully fetched station list: \(String(describing: stationList.countries?.first))")
            } catch {
                
                print("Error fetching station list: \(error)")
            }
        }
    }
}

//MARK: - Preview

#Preview {
    ContentView()
}
