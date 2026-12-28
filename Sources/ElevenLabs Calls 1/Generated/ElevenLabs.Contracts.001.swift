import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_2
public import ElevenLabs_Contracts_3
public import ElevenLabs_Contracts_4
public import ElevenLabs_Contracts_5
public import ElevenLabs_Contracts_6
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var history: ElevenLabsContracts3.V1.History { get }
            var soundGeneration: ElevenLabsContracts3.V1.SoundGeneration { get }
            var audioIsolation: ElevenLabsContracts3.V1.AudioIsolation { get }
            var audioEffects: ElevenLabsContracts3.V1.AudioEffects { get }
            var voices: ElevenLabsContracts3.V1.Voices { get }
            var textToSpeech: ElevenLabsContracts3.V1.TextToSpeech { get }
            var textToDialogue: ElevenLabsContracts3.V1.TextToDialogue { get }
            var voiceChanger: ElevenLabsContracts3.V1.VoiceChanger { get }
            var textToVoice: ElevenLabsContracts3.V1.TextToVoice { get }
            var user: ElevenLabsContracts3.V1.User { get }
            var studio: ElevenLabsContracts3.V1.Studio { get }
            var audioNative: ElevenLabsContracts3.V1.AudioNative { get }
            var dubbing: ElevenLabsContracts3.V1.Dubbing { get }
            var lipsync: ElevenLabsContracts4.V1.Lipsync { get }
            var models: ElevenLabsContracts4.V1.Models { get }
            var contentProvenance: ElevenLabsContracts4.V1.ContentProvenance { get }
            var similarVoices: ElevenLabsContracts4.V1.SimilarVoices { get }
            var sharedVoices: ElevenLabsContracts4.V1.SharedVoices { get }
            var usage: ElevenLabsContracts4.V1.Usage { get }
            var pronunciationDictionaries: ElevenLabsContracts4.V1.PronunciationDictionaries { get }
            var workspaces: ElevenLabsContracts4.V1.Workspaces { get }
            var serviceAccounts: ElevenLabsContracts4.V1.ServiceAccounts { get }
            var workspace: ElevenLabsContracts4.V1.Workspace { get }
            var speechToText: ElevenLabsContracts4.V1.SpeechToText { get }
            var singleUseToken: ElevenLabsContracts4.V1.SingleUseToken { get }
            var forcedAlignment: ElevenLabsContracts4.V1.ForcedAlignment { get }
            var convai: ElevenLabsContracts6.V1.Convai { get }
            var speechEngine: ElevenLabsContracts4.V1.SpeechEngine { get }
            var support: ElevenLabsContracts4.V1.Support { get }
            var music: ElevenLabsContracts4.V1.Music { get }
            var productions: ElevenLabsContracts4.V1.Productions { get }
            var flows: ElevenLabsContracts5.V1.Flows { get }
            var assets: ElevenLabsContracts5.V1.Assets { get }
            var reception: ElevenLabsContracts5.V1.Reception { get }
        }
    }
}

extension ElevenLabsContracts.API.V1: HTTP.Interface {}

extension ElevenLabsContracts.API.V1 {
    public typealias History = ElevenLabsContracts3.V1.History
}

extension ElevenLabsContracts.API.V1 {
    public typealias SoundGeneration = ElevenLabsContracts3.V1.SoundGeneration
}

extension ElevenLabsContracts.API.V1 {
    public typealias AudioIsolation = ElevenLabsContracts3.V1.AudioIsolation
}

extension ElevenLabsContracts.API.V1 {
    public typealias AudioEffects = ElevenLabsContracts3.V1.AudioEffects
}

extension ElevenLabsContracts.API.V1 {
    public typealias Voices = ElevenLabsContracts3.V1.Voices
}

extension ElevenLabsContracts.API.V1 {
    public typealias TextToSpeech = ElevenLabsContracts3.V1.TextToSpeech
}

extension ElevenLabsContracts.API.V1 {
    public typealias TextToDialogue = ElevenLabsContracts3.V1.TextToDialogue
}

extension ElevenLabsContracts.API.V1 {
    public typealias VoiceChanger = ElevenLabsContracts3.V1.VoiceChanger
}

extension ElevenLabsContracts.API.V1 {
    public typealias TextToVoice = ElevenLabsContracts3.V1.TextToVoice
}

extension ElevenLabsContracts.API.V1 {
    public typealias User = ElevenLabsContracts3.V1.User
}

extension ElevenLabsContracts.API.V1 {
    public typealias Studio = ElevenLabsContracts3.V1.Studio
}

extension ElevenLabsContracts.API.V1 {
    public typealias AudioNative = ElevenLabsContracts3.V1.AudioNative
}

extension ElevenLabsContracts.API.V1 {
    public typealias Dubbing = ElevenLabsContracts3.V1.Dubbing
}

extension ElevenLabsContracts.API.V1 {
    public typealias Lipsync = ElevenLabsContracts4.V1.Lipsync
}

extension ElevenLabsContracts.API.V1 {
    public typealias Models = ElevenLabsContracts4.V1.Models
}

extension ElevenLabsContracts.API.V1 {
    public typealias ContentProvenance = ElevenLabsContracts4.V1.ContentProvenance
}

extension ElevenLabsContracts.API.V1 {
    public typealias SimilarVoices = ElevenLabsContracts4.V1.SimilarVoices
}

extension ElevenLabsContracts.API.V1 {
    public typealias SharedVoices = ElevenLabsContracts4.V1.SharedVoices
}

extension ElevenLabsContracts.API.V1 {
    public typealias Usage = ElevenLabsContracts4.V1.Usage
}

extension ElevenLabsContracts.API.V1 {
    public typealias PronunciationDictionaries = ElevenLabsContracts4.V1.PronunciationDictionaries
}

extension ElevenLabsContracts.API.V1 {
    public typealias Workspaces = ElevenLabsContracts4.V1.Workspaces
}

extension ElevenLabsContracts.API.V1 {
    public typealias ServiceAccounts = ElevenLabsContracts4.V1.ServiceAccounts
}

extension ElevenLabsContracts.API.V1 {
    public typealias Workspace = ElevenLabsContracts4.V1.Workspace
}

extension ElevenLabsContracts.API.V1 {
    public typealias SpeechToText = ElevenLabsContracts4.V1.SpeechToText
}

extension ElevenLabsContracts.API.V1 {
    public typealias SingleUseToken = ElevenLabsContracts4.V1.SingleUseToken
}

extension ElevenLabsContracts.API.V1 {
    public typealias ForcedAlignment = ElevenLabsContracts4.V1.ForcedAlignment
}

extension ElevenLabsContracts.API.V1 {
    public typealias Convai = ElevenLabsContracts6.V1.Convai
}

extension ElevenLabsContracts.API.V1 {
    public typealias SpeechEngine = ElevenLabsContracts4.V1.SpeechEngine
}

extension ElevenLabsContracts.API.V1 {
    public typealias Support = ElevenLabsContracts4.V1.Support
}

extension ElevenLabsContracts.API.V1 {
    public typealias Music = ElevenLabsContracts4.V1.Music
}

extension ElevenLabsContracts.API.V1 {
    public typealias Productions = ElevenLabsContracts4.V1.Productions
}

extension ElevenLabsContracts.API.V1 {
    public typealias Flows = ElevenLabsContracts5.V1.Flows
}

extension ElevenLabsContracts.API.V1 {
    public typealias Assets = ElevenLabsContracts5.V1.Assets
}

extension ElevenLabsContracts.API.V1 {
    public typealias Reception = ElevenLabsContracts5.V1.Reception
}
