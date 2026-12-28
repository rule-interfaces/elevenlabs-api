public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachedSystemDataCollectionRef: Hashable, Sendable, JSON.Coded {
        public let source: ElevenLabs.AttachedSystemDataCollectionRef.Source
        public let analysisItemId: ElevenLabs.AttachedSystemDataCollectionRef.AnalysisItemId
        public var scope: ElevenLabs.AttachedSystemDataCollectionRef.Scope?

        public init(scope: ElevenLabs.AttachedSystemDataCollectionRef.Scope? = nil) {
            self.scope = scope
            self.source = .system
            self.analysisItemId = .systemDataCollectionTopic
        }

        private init(
            source: ElevenLabs.AttachedSystemDataCollectionRef.Source,
            analysisItemId: ElevenLabs.AttachedSystemDataCollectionRef.AnalysisItemId,
            scope: ElevenLabs.AttachedSystemDataCollectionRef.Scope?
        ) {
            self.source = source
            self.analysisItemId = analysisItemId
            self.scope = scope
        }
    }
}

extension ElevenLabs.AttachedSystemDataCollectionRef.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.AttachedSystemDataCollectionRef.AnalysisItemId {
    public var description: String { rawValue }
}

extension ElevenLabs.AttachedSystemDataCollectionRef.Scope {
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

extension ElevenLabs.AttachedSystemDataCollectionRef {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension ElevenLabs.AttachedSystemDataCollectionRef {
    public enum AnalysisItemId: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case systemDataCollectionTopic = "__system_data_collection_topic"
    }
}

extension ElevenLabs.AttachedSystemDataCollectionRef {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case agent
        case other(String)
    }
}
