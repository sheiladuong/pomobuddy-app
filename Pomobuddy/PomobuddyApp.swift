import SwiftUI

@main
struct PomobuddyApp: App {
    @State private var audioManager = AudioManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView().environment(audioManager)
        }
    }
}
