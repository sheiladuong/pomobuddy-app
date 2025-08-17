import SwiftUI
import Observation

@MainActor
struct ShortBreakView: View {
    @State private var timersModel = TimersModel()
    @State private var tapped = false
    
    var body: some View {
        VStack {
            Text(timersModel.secondsToMinutesandSeconds(timersModel.shortBreakTimeRemaining))
                .font(Font.custom("Jua-Regular", size: 90))
                .foregroundStyle(.black)
            
            // start button when timer mode is initial
            if timersModel.shortBreakTimerMode == .initial {
                Button {
                    timersModel.startShortBreakTimer()
                    tapped.toggle()
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 15)
                            .frame(width: 150, height: 50)
                            .foregroundColor(.black)
                        
                        Text("start break")
                            .font(Font.custom("Jua-Regular", size: 20))
                            .foregroundColor(.white)
                    }//ZStack
                }//Button
            }//if timer mode == initial
            
            // reset, pause/play buttons when timer mode is running or paused
            HStack(alignment: .center, spacing: 50) {
                // if timer is running or paused
                // display reset button and pause button
                if timersModel.shortBreakTimerMode == .running || timersModel.shortBreakTimerMode == .paused {
                    Button {
                        timersModel.resetTimers()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundColor(.black)
                            .bold()
                            .font(.system(size: 30))
                    }//reset button
                    
                    // if timer is running, display pause button
                    Button {
                        if timersModel.shortBreakTimerMode == .running {
                            timersModel.pauseTimers()
                        } else {
                            timersModel.startShortBreakTimer()
                            tapped.toggle()
                        }
                    } label: {
                        ZStack {
                            Circle()
                                .frame(width: 50, height: 50)
                                .foregroundColor(.black)
                            // if timer is running, display pause symbol
                            // else display play symbol
                            Image(systemName: timersModel.shortBreakTimerMode == .running ? "pause.fill" : "play.fill")
                                .foregroundColor(.white)
                                .font(.system(size: 30))
                        }//ZStack
                    }//pause/play button
                }//if timer mode == running or paused
            }//HStack
        }//VStack
        
    }//body
}//View

#Preview {
    ShortBreakView()
}
