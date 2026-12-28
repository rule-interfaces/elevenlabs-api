import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateResponseUnitTestRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateResponseUnitTestRequest.TypeValue.llm)
        public let type: ElevenLabs.UpdateResponseUnitTestRequest.TypeValue
        public var name: String
        public var fromConversationMetadata: ElevenLabs.TestFromConversationMetadataInput?
        public var dynamicVariables: JSON?
        public var chatHistory: [ElevenLabs.ConversationHistoryTranscriptCommonModelInput]?
        public var conversationInitiationSource: ElevenLabs.UpdateResponseUnitTestRequest.ConversationInitiationSource?
        public var environment: String?
        public var successCondition: String?
        public var successExamples: [ElevenLabs.AgentSuccessfulResponseExample]?
        public var failureExamples: [ElevenLabs.AgentFailureResponseExample]?
        public var parentFolderId: String?

        public init(
            name: String,
            fromConversationMetadata: ElevenLabs.TestFromConversationMetadataInput? = nil,
            dynamicVariables: JSON? = nil,
            chatHistory: [ElevenLabs.ConversationHistoryTranscriptCommonModelInput]? = nil,
            conversationInitiationSource: ElevenLabs.UpdateResponseUnitTestRequest.ConversationInitiationSource? = nil,
            environment: String? = nil,
            successCondition: String? = nil,
            successExamples: [ElevenLabs.AgentSuccessfulResponseExample]? = nil,
            failureExamples: [ElevenLabs.AgentFailureResponseExample]? = nil,
            parentFolderId: String? = nil
        ) {
            self.name = name
            self.fromConversationMetadata = fromConversationMetadata
            self.dynamicVariables = dynamicVariables
            self.chatHistory = chatHistory
            self.conversationInitiationSource = conversationInitiationSource
            self.environment = environment
            self.successCondition = successCondition
            self.successExamples = successExamples
            self.failureExamples = failureExamples
            self.parentFolderId = parentFolderId
            self.type = .llm
        }

        private init(
            type: ElevenLabs.UpdateResponseUnitTestRequest.TypeValue,
            name: String,
            fromConversationMetadata: ElevenLabs.TestFromConversationMetadataInput?,
            dynamicVariables: JSON?,
            chatHistory: [ElevenLabs.ConversationHistoryTranscriptCommonModelInput]?,
            conversationInitiationSource: ElevenLabs.UpdateResponseUnitTestRequest.ConversationInitiationSource?,
            environment: String?,
            successCondition: String?,
            successExamples: [ElevenLabs.AgentSuccessfulResponseExample]?,
            failureExamples: [ElevenLabs.AgentFailureResponseExample]?,
            parentFolderId: String?
        ) {
            self.type = type
            self.name = name
            self.fromConversationMetadata = fromConversationMetadata
            self.dynamicVariables = dynamicVariables
            self.chatHistory = chatHistory
            self.conversationInitiationSource = conversationInitiationSource
            self.environment = environment
            self.successCondition = successCondition
            self.successExamples = successExamples
            self.failureExamples = failureExamples
            self.parentFolderId = parentFolderId
        }
    }
}

extension ElevenLabs.UpdateResponseUnitTestRequest.ConversationInitiationSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "android_sdk": .androidSdk
            case "node_js_sdk": .nodeJsSdk
            case "react_native_sdk": .reactNativeSdk
            case "react_sdk": .reactSdk
            case "js_sdk": .jsSdk
            case "python_sdk": .pythonSdk
            case "dotnet_sdk": .dotnetSdk
            case "go_sdk": .goSdk
            case "java_sdk": .javaSdk
            case "php_sdk": .phpSdk
            case "ruby_sdk": .rubySdk
            case "rust_sdk": .rustSdk
            case "widget": .widget
            case "sip_trunk": .sipTrunk
            case "twilio": .twilio
            case "exotel": .exotel
            case "genesys": .genesys
            case "avaya": .avaya
            case "audiocodes": .audiocodes
            case "swift_sdk": .swiftSdk
            case "whatsapp": .whatsapp
            case "twilio_sms": .twilioSms
            case "flutter_sdk": .flutterSdk
            case "unity_sdk": .unitySdk
            case "zendesk_integration": .zendeskIntegration
            case "slack_integration": .slackIntegration
            case "telegram_integration": .telegramIntegration
            case "intercom_integration": .intercomIntegration
            case "freshdesk_integration": .freshdeskIntegration
            case "plain_integration": .plainIntegration
            case "salesforce_integration": .salesforceIntegration
            case "template_preview": .templatePreview
            case "genesys_bot_connector": .genesysBotConnector
            case "subagent_tool": .subagentTool
            case "agent_messages_api": .agentMessagesApi
            case "websocket_api": .websocketApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .androidSdk: "android_sdk"
        case .nodeJsSdk: "node_js_sdk"
        case .reactNativeSdk: "react_native_sdk"
        case .reactSdk: "react_sdk"
        case .jsSdk: "js_sdk"
        case .pythonSdk: "python_sdk"
        case .dotnetSdk: "dotnet_sdk"
        case .goSdk: "go_sdk"
        case .javaSdk: "java_sdk"
        case .phpSdk: "php_sdk"
        case .rubySdk: "ruby_sdk"
        case .rustSdk: "rust_sdk"
        case .widget: "widget"
        case .sipTrunk: "sip_trunk"
        case .twilio: "twilio"
        case .exotel: "exotel"
        case .genesys: "genesys"
        case .avaya: "avaya"
        case .audiocodes: "audiocodes"
        case .swiftSdk: "swift_sdk"
        case .whatsapp: "whatsapp"
        case .twilioSms: "twilio_sms"
        case .flutterSdk: "flutter_sdk"
        case .unitySdk: "unity_sdk"
        case .zendeskIntegration: "zendesk_integration"
        case .slackIntegration: "slack_integration"
        case .telegramIntegration: "telegram_integration"
        case .intercomIntegration: "intercom_integration"
        case .freshdeskIntegration: "freshdesk_integration"
        case .plainIntegration: "plain_integration"
        case .salesforceIntegration: "salesforce_integration"
        case .templatePreview: "template_preview"
        case .genesysBotConnector: "genesys_bot_connector"
        case .subagentTool: "subagent_tool"
        case .agentMessagesApi: "agent_messages_api"
        case .websocketApi: "websocket_api"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.UpdateResponseUnitTestRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateResponseUnitTestRequest {
    public enum ConversationInitiationSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case androidSdk
        case nodeJsSdk
        case reactNativeSdk
        case reactSdk
        case jsSdk
        case pythonSdk
        case dotnetSdk
        case goSdk
        case javaSdk
        case phpSdk
        case rubySdk
        case rustSdk
        case widget
        case sipTrunk
        case twilio
        case exotel
        case genesys
        case avaya
        case audiocodes
        case swiftSdk
        case whatsapp
        case twilioSms
        case flutterSdk
        case unitySdk
        case zendeskIntegration
        case slackIntegration
        case telegramIntegration
        case intercomIntegration
        case freshdeskIntegration
        case plainIntegration
        case salesforceIntegration
        case templatePreview
        case genesysBotConnector
        case subagentTool
        case agentMessagesApi
        case websocketApi
        case other(String)
    }
}

extension ElevenLabs.UpdateResponseUnitTestRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llm
    }
}
