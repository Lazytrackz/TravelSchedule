import SwiftUI
import Combine

//MARK: - StoriesFeedView

struct StoriesFeedView: View {
    
    //MARK: - Configuration
    
    struct Configuration {
        let timerTickInternal: TimeInterval
        let progressPerTick: CGFloat
        
        init(
            storiesCount: Int,
            secondsPerStory: TimeInterval = 10,
            timerTickInternal: TimeInterval = 0.05
        ) {
            self.timerTickInternal = timerTickInternal
            self.progressPerTick = 1.0 / CGFloat(storiesCount) / secondsPerStory * timerTickInternal
        }
    }
    
    
    //MARK: - Private properties
    
    private var currentStory: StoryModel { stories[currentStoryIndex] }
    private var currentStoryIndex: Int { Int(progress * CGFloat(stories.count))
    }
    
    //MARK: - Dtate
    
    @State private var configuration: Configuration = .init(storiesCount: 0)
    @State private var progress: CGFloat = 0
    @State private var timer: Timer.TimerPublisher = .init(interval: 0, runLoop: .current, mode: .default)
    @State private var cancellable: Cancellable?
    @State private var viewWidth: CGFloat = 0
    
    //MARK: - Binding
    
    @Binding var showModal: Bool
    @Binding var stories: [StoryModel]
    
    //MARK: - Body
    
    var body: some View {
        GeometryReader { width in
            ZStack(alignment: .topTrailing) {
                StoryView(story: currentStory)
                   
                ProgressBar(numberOfSections: stories.count, progress: progress)
                    .padding(.leading, 12)
                    .padding(.trailing, 12)
                    .padding(.top, 28)
                CloseButton(action: { showModal = false })
                    .padding(.top, 57)
                    .padding(.trailing, 12)
            }
            .onAppear {
                configuration = Configuration(storiesCount: stories.count)
                timer = Self.createTimer(configuration: configuration)
                cancellable = timer.connect()
                viewWidth = width.size.width
            }
            .onDisappear {
                cancellable?.cancel()
            }
            .onReceive(timer) { _ in
                timerTick()
            }
            .onTapGesture { location in
                if location.x > viewWidth/2 {
                    nextStory()
                    resetTimer()
                } else {
                    previousStory()
                    resetTimer()
                }
            }
            .gesture(DragGesture(minimumDistance: 0, coordinateSpace: .local)
                .onEnded { value in
                    if value.translation.width < 0 {
                        nextStory()
                        resetTimer()
                    } else if value.translation.width > 0 {
                        previousStory()
                        resetTimer()
                    }
                    else if value.translation.height > 0 {
                        showModal = false
                    }
                })
        }
    }
    
    //MARK: - Private methods
    
    private func timerTick() {
        let nextProgress = progress + configuration.progressPerTick
        nextProgress >= 1 ? (showModal = false) : (progress = nextProgress)
    }
    
    private func previousStory() {
        let storiesCount = stories.count
        let currentStoryIndex = Int(progress * CGFloat(storiesCount))
        let previousStoryIndex = currentStoryIndex - 1 >= 0 ? currentStoryIndex - 1 : storiesCount - 1
        withAnimation {
            progress = CGFloat(previousStoryIndex) / CGFloat(storiesCount)
        }
    }
    
    private func nextStory() {
        let storiesCount = stories.count
        let currentStoryIndex = Int(progress * CGFloat(storiesCount))
        let nextStoryIndex = currentStoryIndex + 1 < storiesCount ? currentStoryIndex + 1 : 0
        withAnimation {
            progress = CGFloat(nextStoryIndex) / CGFloat(storiesCount)
        }
    }
    
    private func resetTimer() {
        cancellable?.cancel()
        timer = Self.createTimer(configuration: configuration)
        cancellable = timer.connect()
    }
    
    private static func createTimer(configuration: Configuration) -> Timer.TimerPublisher {
        Timer.publish(every: configuration.timerTickInternal, on: .main, in: .common)
    }
}

//MARK: - Preview

#Preview {
    StoriesFeedView(showModal: .constant(false), stories: .constant( [StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "5big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "6big"), StoryModel(title: "Text Text Text Text Text Text Text Text Text Text", description: "Text Text Text Text Text Text Text Text Text Text", storyImage: "7big")]))
}
