import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceSampleVisualWaveformResponseModel: Hashable, Sendable, JSON.Coded {
        public var sampleId: String
        public var visualWaveform: [Double]

        public init(sampleId: String, visualWaveform: [Double]) {
            self.sampleId = sampleId
            self.visualWaveform = visualWaveform
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeakerAudioResponseModel: Hashable, Sendable, JSON.Coded {
        @Named("audio_base_64")
        public var audioBase64: String
        public var mediaType: String
        public var durationSecs: Double

        public init(audioBase64: String, mediaType: String, durationSecs: Double) {
            self.audioBase64 = audioBase64
            self.mediaType = mediaType
            self.durationSecs = durationSecs
        }
    }
}
