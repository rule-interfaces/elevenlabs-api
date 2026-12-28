public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConversationResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var status: ElevenLabs.GetConversationResponseModel.Status
        public var metadata: ElevenLabs.ConversationHistoryMetadataCommonModel
        public var conversationId: String
        public var hasAudio: Bool
        public var hasUserAudio: Bool
        public var hasResponseAudio: Bool
        public var hasAuxiliaryAudio: Bool
        public var transcript: [ElevenLabs.ConversationHistoryTranscriptResponseModel]
        public var agentName: String?
        public var conversationProduct: String?
        public var userId: String?
        public var branchId: String?
        public var versionId: String?
        public var analysis: ElevenLabs.ConversationHistoryAnalysisCommonModel?
        public var userMessageCount: Int64?
        public var agentMessageCount: Int64?
        public var visitedAgents: [ElevenLabs.VisitedAgentRef]?
        public var conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestOutput?
        public var environment: String?
        public var tagIds: [String]?
        public var otlpTraces: JSON?

        @inline(never)
        public init(
            agentId: String,
            status: ElevenLabs.GetConversationResponseModel.Status,
            metadata: ElevenLabs.ConversationHistoryMetadataCommonModel,
            conversationId: String,
            hasAudio: Bool,
            hasUserAudio: Bool,
            hasResponseAudio: Bool,
            hasAuxiliaryAudio: Bool,
            transcript: [ElevenLabs.ConversationHistoryTranscriptResponseModel],
            agentName: String? = nil,
            conversationProduct: String? = nil,
            userId: String? = nil,
            branchId: String? = nil,
            versionId: String? = nil,
            analysis: ElevenLabs.ConversationHistoryAnalysisCommonModel? = nil,
            userMessageCount: Int64? = nil,
            agentMessageCount: Int64? = nil,
            visitedAgents: [ElevenLabs.VisitedAgentRef]? = nil,
            conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestOutput? = nil,
            environment: String? = nil,
            tagIds: [String]? = nil,
            otlpTraces: JSON? = nil
        ) {
            self.agentId = agentId
            self.status = status
            self.metadata = metadata
            self.conversationId = conversationId
            self.hasAudio = hasAudio
            self.hasUserAudio = hasUserAudio
            self.hasResponseAudio = hasResponseAudio
            self.hasAuxiliaryAudio = hasAuxiliaryAudio
            self.transcript = transcript
            self.agentName = agentName
            self.conversationProduct = conversationProduct
            self.userId = userId
            self.branchId = branchId
            self.versionId = versionId
            self.analysis = analysis
            self.userMessageCount = userMessageCount
            self.agentMessageCount = agentMessageCount
            self.visitedAgents = visitedAgents
            self.conversationInitiationClientData = conversationInitiationClientData
            self.environment = environment
            self.tagIds = tagIds
            self.otlpTraces = otlpTraces
        }
    }
}

extension ElevenLabs.GetConversationResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initiated": .initiated
            case "in-progress": .inProgress
            case "processing": .processing
            case "done": .done
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initiated: "initiated"
        case .inProgress: "in-progress"
        case .processing: "processing"
        case .done: "done"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetConversationResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case inProgress
        case processing
        case done
        case failed
        case other(String)
    }
}
