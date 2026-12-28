public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioNativeProjectSettingsResponseModel: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var image: String
        public var author: String
        public var small: Bool
        public var textColor: String
        public var backgroundColor: String
        public var sessionization: Int64
        public var audioPath: String?
        public var audioUrl: String?
        public var status: ElevenLabs.AudioNativeProjectSettingsResponseModel.Status?

        public init(
            title: String,
            image: String,
            author: String,
            small: Bool,
            textColor: String,
            backgroundColor: String,
            sessionization: Int64,
            audioPath: String? = nil,
            audioUrl: String? = nil,
            status: ElevenLabs.AudioNativeProjectSettingsResponseModel.Status? = nil
        ) {
            self.title = title
            self.image = image
            self.author = author
            self.small = small
            self.textColor = textColor
            self.backgroundColor = backgroundColor
            self.sessionization = sessionization
            self.audioPath = audioPath
            self.audioUrl = audioUrl
            self.status = status
        }
    }
}

extension ElevenLabs.AudioNativeProjectSettingsResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processing": .processing
            case "ready": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "processing"
        case .ready: "ready"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AudioNativeProjectSettingsResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case ready
        case other(String)
    }
}
