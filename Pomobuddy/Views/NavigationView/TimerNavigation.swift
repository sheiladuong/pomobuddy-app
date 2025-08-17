import SwiftUI

enum TimerTab {
    case pomodoroTimer
    case shortBreak
    case longBreak
}

struct TimerNavigation: View {
    @Binding var selectedTab: TimerTab //binding to tab chosen in PomodoroView

    var body: some View {
        HStack {
            tabButton(title: "pomodoro", tab: .pomodoroTimer)
            Spacer()
            tabButton(title: "short break", tab: .shortBreak)
            Spacer()
            tabButton(title: "long break", tab: .longBreak)
        }//HStack
        .padding(.vertical, 20)
        .padding(.horizontal, 30)
        .background(Color(.systemBackground))
    
    }//body

    // custom tabButton to customize font and style
    func tabButton(title: String, tab: TimerTab) -> some View {
        Button(action: { selectedTab = tab }) {
            Text(title)
                .font(Font.custom("Jua-Regular", size: 18))
                .foregroundColor(selectedTab == tab ? .black : .gray)
            
        }//Button
    }//tabButton
    
}//View

#Preview {
    TimerNavigation(selectedTab: .constant(.pomodoroTimer))
}
