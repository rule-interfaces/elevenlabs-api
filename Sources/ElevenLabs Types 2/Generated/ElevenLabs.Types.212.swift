public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentAnalysisItemsOutput: Hashable, Sendable, JSON.Coded {
        public var evaluationCriteria: [ElevenLabs.AgentAnalysisItemsOutput.EvaluationCriteria]?
        public var dataCollection: [ElevenLabs.AgentAnalysisItemsOutput.DataCollection]?

        public init(evaluationCriteria: [ElevenLabs.AgentAnalysisItemsOutput.EvaluationCriteria]? = nil, dataCollection: [ElevenLabs.AgentAnalysisItemsOutput.DataCollection]? = nil) {
            self.evaluationCriteria = evaluationCriteria
            self.dataCollection = dataCollection
        }
    }
}

extension ElevenLabs.AgentAnalysisItemsOutput.EvaluationCriteria {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source"] == .string("user") { return .attachedUserEvaluationRef(try ElevenLabs.AttachedUserEvaluationRef.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("system") { return .attachedSystemEvaluationRef(try ElevenLabs.AttachedSystemEvaluationRef.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .attachedUserEvaluationRef(let value): try ElevenLabs.AttachedUserEvaluationRef.coder.json(value)
                case .attachedSystemEvaluationRef(let value): try ElevenLabs.AttachedSystemEvaluationRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AgentAnalysisItemsOutput.DataCollection {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source"] == .string("system") && json["analysis_item_id"] == .string("__system_data_collection_topic") {
                    return .attachedSystemDataCollectionRef(try ElevenLabs.AttachedSystemDataCollectionRef.coder.parse(json: json))
                }
                if json.isObject && json["source"] == .string("user") { return .attachedUserDataCollectionRef(try ElevenLabs.AttachedUserDataCollectionRef.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .attachedUserDataCollectionRef(let value): try ElevenLabs.AttachedUserDataCollectionRef.coder.json(value)
                case .attachedSystemDataCollectionRef(let value): try ElevenLabs.AttachedSystemDataCollectionRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AgentAnalysisItemsOutput {
    public enum EvaluationCriteria: Hashable, Sendable, JSON.Coded {
        indirect case attachedUserEvaluationRef(ElevenLabs.AttachedUserEvaluationRef)
        indirect case attachedSystemEvaluationRef(ElevenLabs.AttachedSystemEvaluationRef)
        case other(JSON)
    }
}

extension ElevenLabs.AgentAnalysisItemsOutput {
    public enum DataCollection: Hashable, Sendable, JSON.Coded {
        indirect case attachedUserDataCollectionRef(ElevenLabs.AttachedUserDataCollectionRef)
        indirect case attachedSystemDataCollectionRef(ElevenLabs.AttachedSystemDataCollectionRef)
        case other(JSON)
    }
}
