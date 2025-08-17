import SwiftUI

struct ContentView: View {
    @Environment(AudioManager.self) private var audioManager
    
    var body: some View {
        
        // custom nav bar view instead of using TabView
        // so i could customize font and style
        PageNavigation()
        
    }//body
}//View

#Preview {
    ContentView().environment(AudioManager())
}
