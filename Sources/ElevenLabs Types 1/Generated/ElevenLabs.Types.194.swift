public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachedSystemEvaluationRef: Hashable, Sendable, JSON.Coded {
        public let source: ElevenLabs.AttachedSystemEvaluationRef.Source
        public var analysisItemId: ElevenLabs.AttachedSystemEvaluationRef.AnalysisItemId
        public var scope: ElevenLabs.AttachedSystemEvaluationRef.Scope?
        public var weight: Double?

        public init(analysisItemId: ElevenLabs.AttachedSystemEvaluationRef.AnalysisItemId, scope: ElevenLabs.AttachedSystemEvaluationRef.Scope? = nil, weight: Double? = nil) {
            self.analysisItemId = analysisItemId
            self.scope = scope
            self.weight = weight
            self.source = .system
        }

        private init(
            source: ElevenLabs.AttachedSystemEvaluationRef.Source,
            analysisItemId: ElevenLabs.AttachedSystemEvaluationRef.AnalysisItemId,
            scope: ElevenLabs.AttachedSystemEvaluationRef.Scope?,
            weight: Double?
        ) {
            self.source = source
            self.analysisItemId = analysisItemId
            self.scope = scope
            self.weight = weight
        }
    }
}

extension ElevenLabs.AttachedSystemEvaluationRef.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.AttachedSystemEvaluationRef.AnalysisItemId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "__system_eval_criteria_sentiment": .systemEvalCriteriaSentiment
            case "__system_eval_criteria_frustration": .systemEvalCriteriaFrustration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .systemEvalCriteriaSentiment: "__system_eval_criteria_sentiment"
        case .systemEvalCriteriaFrustration: "__system_eval_criteria_frustration"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AttachedSystemEvaluationRef.Scope {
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

extension ElevenLabs.AttachedSystemEvaluationRef {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension ElevenLabs.AttachedSystemEvaluationRef {
    public enum AnalysisItemId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case systemEvalCriteriaSentiment
        case systemEvalCriteriaFrustration
        case other(String)
    }
}

extension ElevenLabs.AttachedSystemEvaluationRef {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversation
        case agent
        case other(String)
    }
}
