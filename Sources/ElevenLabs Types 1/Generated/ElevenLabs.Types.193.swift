public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachedUserEvaluationRef: Hashable, Sendable, JSON.Coded {
        public let source: ElevenLabs.AttachedUserEvaluationRef.Source
        public var analysisItemId: String
        public var versionId: String?
        public var additionalVersionIds: [String]?
        public var scope: ElevenLabs.AttachedUserEvaluationRef.Scope?
        public var weight: Double?

        public init(analysisItemId: String, versionId: String? = nil, additionalVersionIds: [String]? = nil, scope: ElevenLabs.AttachedUserEvaluationRef.Scope? = nil, weight: Double? = nil) {
            self.analysisItemId = analysisItemId
            self.versionId = versionId
            self.additionalVersionIds = additionalVersionIds
            self.scope = scope
            self.weight = weight
            self.source = .user
        }

        private init(
            source: ElevenLabs.AttachedUserEvaluationRef.Source,
            analysisItemId: String,
            versionId: String?,
            additionalVersionIds: [String]?,
            scope: ElevenLabs.AttachedUserEvaluationRef.Scope?,
            weight: Double?
        ) {
            self.source = source
            self.analysisItemId = analysisItemId
            self.versionId = versionId
            self.additionalVersionIds = additionalVersionIds
            self.scope = scope
            self.weight = weight
        }
    }
}

extension ElevenLabs.AttachedUserEvaluationRef.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.AttachedUserEvaluationRef.Scope {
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

extension ElevenLabs.AttachedUserEvaluationRef {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension ElevenLabs.AttachedUserEvaluationRef {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case agent
        case other(String)
    }
}
