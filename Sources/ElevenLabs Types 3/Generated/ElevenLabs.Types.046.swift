public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseBulkDeleteSuccessfulResponseModel: Hashable, Sendable, JSON.Coded {
        public let status: ElevenLabs.KnowledgeBaseBulkDeleteSuccessfulResponseModel.Status
        public var data: ElevenLabs.KnowledgeBaseDeletedResponseModel

        public init(data: ElevenLabs.KnowledgeBaseDeletedResponseModel) {
            self.data = data
            self.status = .success
        }

        private init(status: ElevenLabs.KnowledgeBaseBulkDeleteSuccessfulResponseModel.Status, data: ElevenLabs.KnowledgeBaseDeletedResponseModel) {
            self.status = status
            self.data = data
        }
    }
}

extension ElevenLabs.KnowledgeBaseBulkDeleteSuccessfulResponseModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.KnowledgeBaseBulkDeleteSuccessfulResponseModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
