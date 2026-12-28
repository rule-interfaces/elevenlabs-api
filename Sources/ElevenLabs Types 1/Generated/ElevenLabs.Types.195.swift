public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachedUserDataCollectionRef: Hashable, Sendable, JSON.Coded {
        public let source: ElevenLabs.AttachedUserDataCollectionRef.Source
        public var analysisItemId: String
        public var versionId: String?
        public var scope: ElevenLabs.AttachedUserDataCollectionRef.Scope?

        public init(analysisItemId: String, versionId: String? = nil, scope: ElevenLabs.AttachedUserDataCollectionRef.Scope? = nil) {
            self.analysisItemId = analysisItemId
            self.versionId = versionId
            self.scope = scope
            self.source = .user
        }

        private init(source: ElevenLabs.AttachedUserDataCollectionRef.Source, analysisItemId: String, versionId: String?, scope: ElevenLabs.AttachedUserDataCollectionRef.Scope?) {
            self.source = source
            self.analysisItemId = analysisItemId
            self.versionId = versionId
            self.scope = scope
        }
    }
}

extension ElevenLabs.AttachedUserDataCollectionRef.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.AttachedUserDataCollectionRef.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation": .conversation
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversation: "conversation"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AttachedUserDataCollectionRef {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension ElevenLabs.AttachedUserDataCollectionRef {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case agent
        case other(String)
    }
}
