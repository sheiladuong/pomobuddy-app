import AVFoundation

@Observable
class AudioManager {
    private var audioPlayer: AVAudioPlayer?
    // private(set) allows var to be read externally
    // but writing/setting only internally (in AudioManager)
    private(set) var isPlaying = false //track if audio is playing
    private(set) var currentAudio: Audio? //track the current playing audio
    
    // play audio file by its filename
    func playAudio(filename: String) {
        if let soundURL = Bundle.main.url(forResource: filename, withExtension: "mp3") {
            do {
                audioPlayer = try AVAudioPlayer(contentsOf: soundURL) //create AVAudioPLayer
                audioPlayer?.numberOfLoops = -1 //loop indefinitely
                audioPlayer?.prepareToPlay() //prepare audio
                audioPlayer?.play() //play audio
                
                isPlaying = true //set isPlaying to true
                currentAudio = Audio(title: filename, filename: filename) //store the current audio
                
            } catch {
                print("Error loading audio file: \(error)")
                
            }//do/catch
        } else {
            print("Audio file \(filename) not found.")
            
        }//else
    }//playAudio()
    
    // pause audio
    func pauseAudio() {
        audioPlayer?.pause() //if audio player exists, pause it
        isPlaying = false //set isPlaying to false
    }//pauseAudio()
    
    // stop audio
    func stopAudio() {
        audioPlayer?.stop() //if audio player exists, stop it
        isPlaying = false //set isPlaying to false
        currentAudio = nil //clear current audio
    }//stopAudio()
}
