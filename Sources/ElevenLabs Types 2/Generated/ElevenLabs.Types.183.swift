public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetTranscription: Hashable, Sendable, JSON.Coded {
        public var status: ElevenLabs.AssetTranscription.Status
        public var data: ElevenLabs.AssetTranscriptionData?
        public var updatedAtMs: Int64?

        public init(status: ElevenLabs.AssetTranscription.Status, data: ElevenLabs.AssetTranscriptionData? = nil, updatedAtMs: Int64? = nil) {
            self.status = status
            self.data = data
            self.updatedAtMs = updatedAtMs
        }
    }
}

extension ElevenLabs.AssetTranscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processing": .processing
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "processing"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AssetTranscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case completed
        case failed
        case other(String)
    }
}
