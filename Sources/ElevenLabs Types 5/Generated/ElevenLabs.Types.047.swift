public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisItemResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var definition: ElevenLabs.AnalysisItemResponseModel.Definition
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64
        public var currentVersionId: String
        public var legacySourceId: String?

        public init(
            id: String,
            definition: ElevenLabs.AnalysisItemResponseModel.Definition,
            accessInfo: ElevenLabs.ResourceAccessInfo,
            createdAtUnixSecs: Int64,
            updatedAtUnixSecs: Int64,
            currentVersionId: String,
            legacySourceId: String? = nil
        ) {
            self.id = id
            self.definition = definition
            self.accessInfo = accessInfo
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.currentVersionId = currentVersionId
            self.legacySourceId = legacySourceId
        }
    }
}

extension ElevenLabs.AnalysisItemResponseModel.Definition {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("evaluation") && json["source"] == .string("user") {
                    return .userEvaluationAnalysisItem(try ElevenLabs.UserEvaluationAnalysisItem.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("data_collection") && json["source"] == .string("user") {
                    return .userDataCollectionAnalysisItemOutput(try ElevenLabs.UserDataCollectionAnalysisItemOutput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userEvaluationAnalysisItem(let value): try ElevenLabs.UserEvaluationAnalysisItem.coder.json(value)
                case .userDataCollectionAnalysisItemOutput(let value): try ElevenLabs.UserDataCollectionAnalysisItemOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AnalysisItemResponseModel {
    public enum Definition: Hashable, Sendable, JSON.Coded {
        indirect case userEvaluationAnalysisItem(ElevenLabs.UserEvaluationAnalysisItem)
        indirect case userDataCollectionAnalysisItemOutput(ElevenLabs.UserDataCollectionAnalysisItemOutput)
        case other(JSON)
    }
}
