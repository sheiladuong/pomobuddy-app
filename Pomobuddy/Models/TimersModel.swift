import Foundation
import Observation

@Observable
class TimersModel {
    var workDuration = 25
    var shortBreakDuration = 5
    var longBreakDuration = 10
    
    var workTimerMode: TimerMode = .initial
    var shortBreakTimerMode: TimerMode = .initial
    var longBreakTimerMode: TimerMode = .initial
    
    var workTimeRemaining = 25 * 60
    var shortBreakTimeRemaining = 5 * 60
    var longBreakTimeRemaining = 10 * 60
    
    var workTimer: Timer?
    var breakTimer: Timer?
    
    enum TimerMode {
        case initial
        case running
        case paused
    }
    
    func startWorkTimer() {
        // check if there's an exisiting workTimer and stop it
        // make sure multiple timers aren't running at once
        workTimer?.invalidate()
        
        // create new timer that fires every second until it's stopped
        workTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            // check if there's work time remaining
            if self.workTimeRemaining > 0 {
                // if there's work time remaining, decrement timer by 1 second
                self.workTimeRemaining -= 1
            } else {
                // if there's no more work time, stop the timer
                self.workTimer?.invalidate()
                
                // if work timer mode is set to running, set to paused
                if self.workTimerMode == .running {
                    self.workTimerMode = .paused
                }//if
                
            }//if/else
            
        }//Timer.scheduledTimer
        workTimerMode = .running //set work timer mode to running
        
    }//startWorkTimer()

    func startShortBreakTimer() {
        // check if there's an existing breakTimer and stop it
        // make sure multiple timers aren't running at once
        breakTimer?.invalidate()
        
        // create new timer that fires every second until it's stopped
        breakTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            // check if there's short break time remaining
            if self.shortBreakTimeRemaining > 0 {
                // if there's short break time remaining, decrement timer by 1 second
                self.shortBreakTimeRemaining -= 1
            } else {
                // if there's no more break time, stop the timer
                self.breakTimer?.invalidate()
                
                // if short break timer mode is set to running, set to paused
                if self.shortBreakTimerMode == .running {
                    self.shortBreakTimerMode = .paused
                }//if
                
            }//if/else
            
        }//Timer.scheduledTimer
        shortBreakTimerMode = .running //set short break timer mode to running
        
    }//startShortBreakTimer()
    
    func startLongBreakTimer() {
        // check if there's an existing breakTimer and stop it
        // make sure multiple timers aren't running at once
        breakTimer?.invalidate()
        
        // create new timer that fires every second until it's stopped
        breakTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            // check if there's long break time remaining
            if self.longBreakTimeRemaining > 0 {
                // if there's long break time remaining, decrement timer by 1 second
                self.longBreakTimeRemaining -= 1
            } else {
                // if there's no more break time, stop the timer
                self.breakTimer?.invalidate()
                
                // if long break timer mode is set to running, set to paused
                if self.longBreakTimerMode == .running {
                    self.longBreakTimerMode = .paused
                }//if
                
            }//if/else
            
        }//Timer.scheduledTimer
        longBreakTimerMode = .running //set short break timer mode to running
        
    }//startLongBreakTimer()
    
    // stop work and break timers and set all modes to paused
    func pauseTimers() {
        workTimer?.invalidate()
        breakTimer?.invalidate()
        workTimerMode = .paused
        shortBreakTimerMode = .paused
        longBreakTimerMode = .paused
    }
    
    // reset work and break timers
    // set all modes to initial, reset all time remaining values
    func resetTimers() {
        workTimer?.invalidate()
        breakTimer?.invalidate()
        workTimerMode = .initial
        shortBreakTimerMode = .initial
        longBreakTimerMode = .initial
        workTimeRemaining = workDuration * 60
        shortBreakTimeRemaining = shortBreakDuration * 60
        longBreakTimeRemaining = longBreakDuration * 60
    }
    
    // format the time from seconds to minutes:seconds
    func secondsToMinutesandSeconds(_ seconds: Int) -> String {
        let mins = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", mins, secs)
    }
    
}//TimersModel
