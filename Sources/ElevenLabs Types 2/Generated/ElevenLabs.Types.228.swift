import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFilter: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ResponseFilter.ContentType.applicationJson)
        public let contentType: ElevenLabs.ResponseFilter.ContentType
        public var mode: ElevenLabs.ResponseFilter.Mode?
        public var filters: [String]?

        public init(mode: ElevenLabs.ResponseFilter.Mode? = nil, filters: [String]? = nil) {
            self.mode = mode
            self.filters = filters
            self.contentType = .applicationJson
        }

        private init(contentType: ElevenLabs.ResponseFilter.ContentType, mode: ElevenLabs.ResponseFilter.Mode?, filters: [String]?) {
            self.contentType = contentType
            self.mode = mode
            self.filters = filters
        }
    }
}

extension ElevenLabs.ResponseFilter.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "allow": .allow
            case "hide_all": .hideAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allow: "allow"
        case .hideAll: "hide_all"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ResponseFilter.ContentType {
    public var description: String { rawValue }
}

extension ElevenLabs.ResponseFilter {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allow
        case hideAll
        case other(String)
    }
}

extension ElevenLabs.ResponseFilter {
    public enum ContentType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationJson = "application/json"
    }
}
