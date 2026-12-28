public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeakerSeparationResponseModel: Hashable, Sendable, JSON.Coded {
        public var voiceId: String
        public var sampleId: String
        public var status: ElevenLabs.SpeakerSeparationResponseModel.Status
        public var speakers: [String: ElevenLabs.SpeakerResponseModel]?
        public var selectedSpeakerIds: [String]?

        public init(
            voiceId: String,
            sampleId: String,
            status: ElevenLabs.SpeakerSeparationResponseModel.Status,
            speakers: [String: ElevenLabs.SpeakerResponseModel]? = nil,
            selectedSpeakerIds: [String]? = nil
        ) {
            self.voiceId = voiceId
            self.sampleId = sampleId
            self.status = status
            self.speakers = speakers
            self.selectedSpeakerIds = selectedSpeakerIds
        }
    }
}

extension ElevenLabs.SpeakerSeparationResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_started": .notStarted
            case "pending": .pending
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notStarted: "not_started"
        case .pending: "pending"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SpeakerSeparationResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notStarted
        case pending
        case completed
        case failed
        case other(String)
    }
}
