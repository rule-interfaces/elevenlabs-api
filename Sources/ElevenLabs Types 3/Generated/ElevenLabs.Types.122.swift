public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptOtherToolsResultCommonModel: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var toolName: String
        public var resultValue: String
        public var isError: Bool
        public var toolHasBeenCalled: Bool
        public var toolId: String?
        public var isBlocked: Bool?
        public var toolLatencySecs: Double?
        public var errorType: String?
        public var rawErrorMessage: String?
        public var dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]?
        public var type: ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel.TypeValue?

        public init(
            requestId: String,
            toolName: String,
            resultValue: String,
            isError: Bool,
            toolHasBeenCalled: Bool,
            toolId: String? = nil,
            isBlocked: Bool? = nil,
            toolLatencySecs: Double? = nil,
            errorType: String? = nil,
            rawErrorMessage: String? = nil,
            dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]? = nil,
            type: ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel.TypeValue? = nil
        ) {
            self.requestId = requestId
            self.toolName = toolName
            self.resultValue = resultValue
            self.isError = isError
            self.toolHasBeenCalled = toolHasBeenCalled
            self.toolId = toolId
            self.isBlocked = isBlocked
            self.toolLatencySecs = toolLatencySecs
            self.errorType = errorType
            self.rawErrorMessage = rawErrorMessage
            self.dynamicVariableUpdates = dynamicVariableUpdates
            self.type = type
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "webhook": .webhook
            case "mcp": .mcp
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .webhook: "webhook"
        case .mcp: "mcp"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptOtherToolsResultCommonModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case webhook
        case mcp
        case code
        case other(String)
    }
}
