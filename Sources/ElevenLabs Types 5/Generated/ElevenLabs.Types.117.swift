public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisItemVersionResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var versionNumber: Int64
        public var createdAtUnixSecs: Int64
        public var definition: ElevenLabs.AnalysisItemVersionResponseModel.Definition

        public init(id: String, versionNumber: Int64, createdAtUnixSecs: Int64, definition: ElevenLabs.AnalysisItemVersionResponseModel.Definition) {
            self.id = id
            self.versionNumber = versionNumber
            self.createdAtUnixSecs = createdAtUnixSecs
            self.definition = definition
        }
    }
}

extension ElevenLabs.AnalysisItemVersionResponseModel.Definition {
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

extension ElevenLabs.AnalysisItemVersionResponseModel {
    public enum Definition: Hashable, Sendable, JSON.Coded {
        indirect case userEvaluationAnalysisItem(ElevenLabs.UserEvaluationAnalysisItem)
        indirect case userDataCollectionAnalysisItemOutput(ElevenLabs.UserDataCollectionAnalysisItemOutput)
        case other(JSON)
    }
}
