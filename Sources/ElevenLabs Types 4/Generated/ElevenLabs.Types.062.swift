public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitTestSummaryResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAtUnixSecs: Int64
        public var lastUpdatedAtUnixSecs: Int64
        public var type: ElevenLabs.UnitTestSummaryResponseModel.TypeValue
        public var accessInfo: ElevenLabs.ResourceAccessInfo?
        public var entityType: ElevenLabs.UnitTestSummaryResponseModel.EntityType?
        public var folderParentId: String?
        public var folderPath: [ElevenLabs.AgentTestFolderPathSegmentResponseModel]?
        public var childrenCount: Int64?
        public var conversationInitiationSource: ElevenLabs.UnitTestSummaryResponseModel.ConversationInitiationSource?

        public init(
            id: String,
            name: String,
            createdAtUnixSecs: Int64,
            lastUpdatedAtUnixSecs: Int64,
            type: ElevenLabs.UnitTestSummaryResponseModel.TypeValue,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil,
            entityType: ElevenLabs.UnitTestSummaryResponseModel.EntityType? = nil,
            folderParentId: String? = nil,
            folderPath: [ElevenLabs.AgentTestFolderPathSegmentResponseModel]? = nil,
            childrenCount: Int64? = nil,
            conversationInitiationSource: ElevenLabs.UnitTestSummaryResponseModel.ConversationInitiationSource? = nil
        ) {
            self.id = id
            self.name = name
            self.createdAtUnixSecs = createdAtUnixSecs
            self.lastUpdatedAtUnixSecs = lastUpdatedAtUnixSecs
            self.type = type
            self.accessInfo = accessInfo
            self.entityType = entityType
            self.folderParentId = folderParentId
            self.folderPath = folderPath
            self.childrenCount = childrenCount
            self.conversationInitiationSource = conversationInitiationSource
        }
    }
}

extension ElevenLabs.UnitTestSummaryResponseModel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "llm": .llm
            case "tool": .tool
            case "simulation": .simulation
            case "folder": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .llm: "llm"
        case .tool: "tool"
        case .simulation: "simulation"
        case .folder: "folder"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.UnitTestSummaryResponseModel.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "test": .test
            case "folder": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .test: "test"
        case .folder: "folder"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.UnitTestSummaryResponseModel.ConversationInitiationSource {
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

extension ElevenLabs.UnitTestSummaryResponseModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case llm
        case tool
        case simulation
        case folder
        case other(String)
    }
}

extension ElevenLabs.UnitTestSummaryResponseModel {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case test
        case folder
        case other(String)
    }
}

extension ElevenLabs.UnitTestSummaryResponseModel {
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
