import SwiftUI
import SpriteKit

struct PomodoroView: View {
    @State private var selectedTab: TimerTab = .pomodoroTimer
    
    // scene for bunny animation
    var scene: SKScene {
        let scene = BunnyAnimation()
        scene.size = CGSize(width: 50, height: 30)
        scene.scaleMode = .fill
        scene.scaleMode = .aspectFit
        return scene
    }
    
    var body: some View {
        // custom nav bar view instead of using TabView
        // so i could customize font and style
        VStack {
            TimerNavigation(selectedTab: $selectedTab)
            
            ScrollView {
                VStack {
                    Spacer()
                        .frame(height: 130)
                    
                    
                    SpriteView(scene: scene)
                        .frame(width: 100, height: 60)
                    
                    
                    switch selectedTab {
                    case .pomodoroTimer:
                        PomodoroTimerView()
                    case .shortBreak:
                        ShortBreakView()
                    case .longBreak:
                        LongBreakView()
                    }//switch selectedTab
                    
                    Spacer()
                        .frame(height: 80)
                    
                    TaskListView()
                    
                }//VStack
            }//ScrollView
        }//VStack
    }//body
}//View

#Preview {
    PomodoroView()
}
