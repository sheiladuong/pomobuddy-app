import SwiftUI

enum Tab {
    case soundscapes
    case pomodoro
    case insights
}

struct PageNavigation: View {
    // default tab is pomodoro
    @State private var selectedTab: Tab = .pomodoro

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                switch selectedTab {
                case .soundscapes:
                    SoundscapesView()
                case .pomodoro:
                    PomodoroView()
                case .insights:
                    InsightsView()
                }//switch
            }//ZStack
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            Divider()
            
            HStack {
                tabButton(title: "soundscapes", image: "soundscapes-icon", tab: .soundscapes)
                Spacer()
                Spacer()
                tabButton(title: "pomodoro", image: "pomodoro-icon", tab: .pomodoro)
                Spacer()
                tabButton(title: "insights", image: "insights-icon", tab: .insights)
            }//HStack
            .padding(.horizontal)
            .padding(.top, 8)
            .background(Color(.systemBackground))
            
        }//VStack
    }//body

    // custom tabButton to customize font and style
    func tabButton(title: String, image: String, tab: Tab) -> some View {
        Button(action: { selectedTab = tab }) {
            VStack(spacing: 4) {
                 if image == "soundscapes-icon" {
                    Image(image)
                        .resizable()
                        .frame(width: 30, height: 30)
                        .padding(.bottom, 1.8)
                } else if image == "pomodoro-icon" {
                    Image(image)
                        .resizable()
                        .frame(width: 38, height: 34)
                } else {
                    Image(image)
                        .resizable()
                        .frame(width: 38, height: 30)
                        .padding(.bottom, 1.8)
                }//if image
                
                Text(title)
                    .font(Font.custom("Jua-Regular", size: 14))
                    .foregroundColor(selectedTab == tab ? .black : .gray)
                
            }//VStack
            .padding(.vertical, 6)
            .frame(maxWidth: .infinity)
            
        }//Button
    }//tabButton
    
}//View

#Preview {
    PageNavigation()
}
