import SwiftUI

struct SoundscapesView: View {
    @Environment(AudioManager.self) private var audioManager
    @State private var selectedAudio: Audio?
    
    // lo-fi beats array
    let lofiAudios: [Audio] = [
        Audio(title: "little cafe", filename: "lofi-little-cafe"),
        Audio(title: "memories", filename: "lofi-memories"),
        Audio(title: "in my room", filename: "lofi-in-my-room"),
        Audio(title: "cozy coffee", filename: "lofi-cozy-coffee"),
        Audio(title: "chill evening", filename: "lofi-chill-evening"),
        Audio(title: "slow night", filename: "lofi-slow-night"),
    ]
    
    // ambient sounds array
    let ambientAudios: [Audio] = [
        Audio(title: "gentle", filename: "ambient-gentle"),
        Audio(title: "atmospheric", filename: "ambient-atmospheric"),
        Audio(title: "clouds", filename: "ambient-clouds"),
        Audio(title: "waves", filename: "ambient-waves"),
        Audio(title: "flower fields", filename: "ambient-flower-fields"),
    ]
    
    // classical music array
    let classicalAudios: [Audio] = [
        Audio(title: "clair de lune", filename: "classical-clair-de-lune"),
        Audio(title: "for love", filename: "classical-for-love"),
        Audio(title: "twilight dance", filename: "classical-twilight-dance"),
        Audio(title: "fur elise", filename: "classical-fur-elise"),
        Audio(title: "waltz in a minor", filename: "classical-waltz-in-a-minor"),
        Audio(title: "shooting stars", filename: "classical-shooting-stars"),
    ]
    
    var body: some View {
        // scrollview to make page scrollable
        ScrollView {
            // soundscapes title
            VStack {
                Text("soundscapes")
                    .font(Font.custom("Jua-Regular", size: 36))
                    .padding()
                
                // lo-fi beats hstack
                HStack {
                    VStack {
                        Text("lo-fi beats")
                            .font(Font.custom("Jua-Regular", size: 28))
                            .padding(.leading, 25)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        // extracted view for lazyvgrid to reuse
                        AudiosLazyVGridView(audiosList: lofiAudios,
                                            selectedAudio: $selectedAudio,
                                            onAudioSelect: handleAudioSelection)
                    }//VStack
                }//HStack
                .padding(.bottom, 30)
                
                // ambient sounds hstack
                HStack {
                    VStack {
                        Text("ambient sounds")
                            .font(Font.custom("Jua-Regular", size: 28))
                            .padding(.leading, 25)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        // extracted view for lazyvgrid to reuse
                        AudiosLazyVGridView(audiosList: ambientAudios,
                                            selectedAudio: $selectedAudio,
                                            onAudioSelect: handleAudioSelection)
                    }//VStack
                }//HStack
                .padding(.bottom, 30)
                
                // classical music hstack
                HStack {
                    VStack {
                        Text("classical music")
                            .font(Font.custom("Jua-Regular", size: 28))
                            .padding(.leading, 25)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        // extracted view for lazyvgrid to reuse
                        AudiosLazyVGridView(audiosList: classicalAudios,
                                            selectedAudio: $selectedAudio,
                                            onAudioSelect: handleAudioSelection)
                    }//VStack
                }//HStack
                .padding(.bottom, 30)
                
                Spacer(minLength: 50)

            }//ScrollView
        }//VStack
    }//body
    
    // handle if audio is playing or not for the play/pause symbol
    func handleAudioSelection(audio: Audio) {
        if audioManager.isPlaying && audioManager.currentAudio?.filename == audio.filename {
            audioManager.pauseAudio()
        } else {
            selectedAudio = audio
            audioManager.playAudio(filename: audio.filename)
        }
    }
}//View

#Preview {
    SoundscapesView().environment(AudioManager())
}

// custom lazyvgrid for audios
struct AudiosLazyVGridView: View {
    @Environment(AudioManager.self) private var audioManager
    var audiosList: [Audio]
    @Binding var selectedAudio: Audio?
    var onAudioSelect: (Audio) -> Void
    
    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 15) {
            ForEach(audiosList, id: \.title) { audio in
                VStack {
                    Button {
                        onAudioSelect(audio)
                    } label: {
                        ZStack {
                            // audio image icon has same filename as the audio file
                            Image(audio.filename)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 100, height: 100)
                                .cornerRadius(15)
                                .shadow(radius: 3)
                            
                            // if audio is playing and current audio is the same as the audio clicked
                            // show a pause symbol, else show a play symbol
                            Image(systemName: audioManager.isPlaying && audioManager.currentAudio?.filename == audio.filename ? "pause.fill" : "play.fill")
                                .foregroundColor(.white)
                                .font(.system(size: 40))
                                .opacity(0.7)
                            
                        }//ZStack
                    }//Button
                    // title of the audio
                    Text(audio.title)
                        .font(Font.custom("Jua-Regular", size: 18))
                        .padding(.vertical, 1)
                    
                }//VStack
                .frame(maxHeight: .infinity, alignment: .top) //make sure icons (grid items) are aligned by their top (longer titles won't affect icon alignment)
                
            }//ForEach
        }//LazyVGrid
        .padding(.horizontal, 15)
        
    }//body
}//View
