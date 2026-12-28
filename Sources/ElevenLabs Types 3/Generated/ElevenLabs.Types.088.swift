public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationSummaryResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var conversationId: String
        public var startTimeUnixSecs: Int64
        public var callDurationSecs: Int64
        public var messageCount: Int64
        public var status: ElevenLabs.ConversationSummaryResponseModel.Status
        public var callSuccessful: ElevenLabs.ConversationSummaryResponseModel.CallSuccessful
        public var branchId: String?
        public var versionId: String?
        public var agentName: String?
        public var cost: Int64?
        public var costFiat: Double?
        public var userMessageCount: Int64?
        public var agentMessageCount: Int64?
        public var terminationReason: String?
        public var callSuccessScore: Double?
        public var transcriptSummary: String?
        public var callSummaryTitle: String?
        public var mainLanguage: String?
        public var conversationInitiationSource: ElevenLabs.ConversationSummaryResponseModel.ConversationInitiationSource?
        public var toolNames: [String]?
        public var direction: ElevenLabs.ConversationSummaryResponseModel.Direction?
        public var userPhoneNumber: String?
        public var agentPhoneNumber: String?
        public var rating: Double?
        public var sentimentAnalysis: ElevenLabs.ConversationSentimentAnalysis?
        public var dataCollectionResults: JSON?
        public var evaluationCriteriaResults: [String: ElevenLabs.EvaluationCriteriaSummaryResult]?
        public var tagIds: [String]?

        public init(
            agentId: String,
            conversationId: String,
            startTimeUnixSecs: Int64,
            callDurationSecs: Int64,
            messageCount: Int64,
            status: ElevenLabs.ConversationSummaryResponseModel.Status,
            callSuccessful: ElevenLabs.ConversationSummaryResponseModel.CallSuccessful,
            branchId: String? = nil,
            versionId: String? = nil,
            agentName: String? = nil,
            cost: Int64? = nil,
            costFiat: Double? = nil,
            userMessageCount: Int64? = nil,
            agentMessageCount: Int64? = nil,
            terminationReason: String? = nil,
            callSuccessScore: Double? = nil,
            transcriptSummary: String? = nil,
            callSummaryTitle: String? = nil,
            mainLanguage: String? = nil,
            conversationInitiationSource: ElevenLabs.ConversationSummaryResponseModel.ConversationInitiationSource? = nil,
            toolNames: [String]? = nil,
            direction: ElevenLabs.ConversationSummaryResponseModel.Direction? = nil,
            userPhoneNumber: String? = nil,
            agentPhoneNumber: String? = nil,
            rating: Double? = nil,
            sentimentAnalysis: ElevenLabs.ConversationSentimentAnalysis? = nil,
            dataCollectionResults: JSON? = nil,
            evaluationCriteriaResults: [String: ElevenLabs.EvaluationCriteriaSummaryResult]? = nil,
            tagIds: [String]? = nil
        ) {
            self.agentId = agentId
            self.conversationId = conversationId
            self.startTimeUnixSecs = startTimeUnixSecs
            self.callDurationSecs = callDurationSecs
            self.messageCount = messageCount
            self.status = status
            self.callSuccessful = callSuccessful
            self.branchId = branchId
            self.versionId = versionId
            self.agentName = agentName
            self.cost = cost
            self.costFiat = costFiat
            self.userMessageCount = userMessageCount
            self.agentMessageCount = agentMessageCount
            self.terminationReason = terminationReason
            self.callSuccessScore = callSuccessScore
            self.transcriptSummary = transcriptSummary
            self.callSummaryTitle = callSummaryTitle
            self.mainLanguage = mainLanguage
            self.conversationInitiationSource = conversationInitiationSource
            self.toolNames = toolNames
            self.direction = direction
            self.userPhoneNumber = userPhoneNumber
            self.agentPhoneNumber = agentPhoneNumber
            self.rating = rating
            self.sentimentAnalysis = sentimentAnalysis
            self.dataCollectionResults = dataCollectionResults
            self.evaluationCriteriaResults = evaluationCriteriaResults
            self.tagIds = tagIds
        }
    }
}

extension ElevenLabs.ConversationSummaryResponseModel.Status {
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

extension ElevenLabs.ConversationSummaryResponseModel.CallSuccessful {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationSummaryResponseModel.ConversationInitiationSource {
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

extension ElevenLabs.ConversationSummaryResponseModel.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationSummaryResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case inProgress
        case processing
        case done
        case failed
        case other(String)
    }
}

extension ElevenLabs.ConversationSummaryResponseModel {
    public enum CallSuccessful: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case unknown
        case other(String)
    }
}

extension ElevenLabs.ConversationSummaryResponseModel {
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

extension ElevenLabs.ConversationSummaryResponseModel {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}
