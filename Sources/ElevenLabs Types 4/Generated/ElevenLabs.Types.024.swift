public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientToolResultItem: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ClientToolResultItem.TypeValue
        public var toolCallId: String
        public var result: String
        public var isError: Bool
        public var errorType: ElevenLabs.ClientToolResultItem.ErrorType?
        public var files: [ElevenLabs.FileContentPart]?

        public init(toolCallId: String, result: String, isError: Bool, errorType: ElevenLabs.ClientToolResultItem.ErrorType? = nil, files: [ElevenLabs.FileContentPart]? = nil) {
            self.toolCallId = toolCallId
            self.result = result
            self.isError = isError
            self.errorType = errorType
            self.files = files
            self.type = .clientToolResult
        }

        private init(
            type: ElevenLabs.ClientToolResultItem.TypeValue,
            toolCallId: String,
            result: String,
            isError: Bool,
            errorType: ElevenLabs.ClientToolResultItem.ErrorType?,
            files: [ElevenLabs.FileContentPart]?
        ) {
            self.type = type
            self.toolCallId = toolCallId
            self.result = result
            self.isError = isError
            self.errorType = errorType
            self.files = files
        }
    }
}

extension ElevenLabs.ClientToolResultItem.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ClientToolResultItem.ErrorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user_rejected": .userRejected
            case "external_server": .externalServer
            case "external_client": .externalClient
            case "customer_auth": .customerAuth
            case "client_timeout": .clientTimeout
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userRejected: "user_rejected"
        case .externalServer: "external_server"
        case .externalClient: "external_client"
        case .customerAuth: "customer_auth"
        case .clientTimeout: "client_timeout"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ClientToolResultItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientToolResult = "client_tool_result"
    }
}

extension ElevenLabs.ClientToolResultItem {
    public enum ErrorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userRejected
        case externalServer
        case externalClient
        case customerAuth
        case clientTimeout
        case unknown
        case other(String)
    }
}
