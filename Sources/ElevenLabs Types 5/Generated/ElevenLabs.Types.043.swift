public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAnalysisItemAttachmentsResponseModel: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.UpdateAnalysisItemAttachmentsResponseModel.Results]

        public init(results: [ElevenLabs.UpdateAnalysisItemAttachmentsResponseModel.Results]) {
            self.results = results
        }
    }
}

extension ElevenLabs.UpdateAnalysisItemAttachmentsResponseModel.Results {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("failure") { return .batchFailureResponseModel(try ElevenLabs.BatchFailureResponseModel.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("success") {
                    return .batchSuccessResponseModelAnalysisItemAttachmentResultData(try ElevenLabs.BatchSuccessResponseModelAnalysisItemAttachmentResultData.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .batchSuccessResponseModelAnalysisItemAttachmentResultData(let value): try ElevenLabs.BatchSuccessResponseModelAnalysisItemAttachmentResultData.coder.json(value)
                case .batchFailureResponseModel(let value): try ElevenLabs.BatchFailureResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.UpdateAnalysisItemAttachmentsResponseModel {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case batchSuccessResponseModelAnalysisItemAttachmentResultData(ElevenLabs.BatchSuccessResponseModelAnalysisItemAttachmentResultData)
        indirect case batchFailureResponseModel(ElevenLabs.BatchFailureResponseModel)
        case other(JSON)
    }
}
