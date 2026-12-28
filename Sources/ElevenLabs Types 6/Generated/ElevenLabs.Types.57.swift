public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryMetadataCommonModel: Hashable, Sendable, JSON.Coded {
        public var startTimeUnixSecs: Int64
        public var callDurationSecs: Int64
        public var acceptedTimeUnixSecs: Int64?
        public var queueWaitSecs: Double?
        public var cost: Int64?
        public var deletionSettings: ElevenLabs.ConversationDeletionSettings?
        public var feedback: ElevenLabs.ConversationHistoryFeedbackCommonModel?
        public var authorizationMethod: ElevenLabs.ConversationHistoryMetadataCommonModel.AuthorizationMethod?
        public var charging: ElevenLabs.ConversationChargingCommonModel?
        public var phoneCall: ElevenLabs.ConversationHistoryMetadataCommonModel.PhoneCall?
        public var batchCall: ElevenLabs.ConversationHistoryBatchCallModel?
        public var campaign: ElevenLabs.BatchCallingCampaignInformation?
        public var terminationReason: String?
        public var error: ElevenLabs.ConversationHistoryErrorCommonModel?
        public var warnings: [String]?
        public var mainLanguage: String?
        public var ragUsage: ElevenLabs.ConversationHistoryRagUsageCommonModel?
        public var textOnly: Bool?
        public var featuresUsage: ElevenLabs.FeaturesUsageCommonModel?
        public var elevenAssistant: ElevenLabs.ConversationHistoryElevenAssistantCommonModel?
        public var initiatorId: String?
        public var conversationInitiationSource: ElevenLabs.ConversationHistoryMetadataCommonModel.ConversationInitiationSource?
        public var conversationInitiationSourceVersion: String?
        public var timezone: String?
        public var asyncMetadata: ElevenLabs.AsyncConversationMetadata?
        public var whatsapp: ElevenLabs.WhatsAppConversationInfo?
        public var sms: ElevenLabs.SMSConversationInfo?
        public var agentCreatedFrom: ElevenLabs.ConversationHistoryMetadataCommonModel.AgentCreatedFrom?
        public var agentLastUpdatedFrom: ElevenLabs.ConversationHistoryMetadataCommonModel.AgentLastUpdatedFrom?
        public var voiceRewards: [ElevenLabs.ConversationVoiceRewardModel]?
        public var postCallWebhooks: [String: ElevenLabs.PostCallWebhookDelivery]?
        public var costFiat: Double?

        @inline(never)
        public init(
            startTimeUnixSecs: Int64,
            callDurationSecs: Int64,
            acceptedTimeUnixSecs: Int64? = nil,
            queueWaitSecs: Double? = nil,
            cost: Int64? = nil,
            deletionSettings: ElevenLabs.ConversationDeletionSettings? = nil,
            feedback: ElevenLabs.ConversationHistoryFeedbackCommonModel? = nil,
            authorizationMethod: ElevenLabs.ConversationHistoryMetadataCommonModel.AuthorizationMethod? = nil,
            charging: ElevenLabs.ConversationChargingCommonModel? = nil,
            phoneCall: ElevenLabs.ConversationHistoryMetadataCommonModel.PhoneCall? = nil,
            batchCall: ElevenLabs.ConversationHistoryBatchCallModel? = nil,
            campaign: ElevenLabs.BatchCallingCampaignInformation? = nil,
            terminationReason: String? = nil,
            error: ElevenLabs.ConversationHistoryErrorCommonModel? = nil,
            warnings: [String]? = nil,
            mainLanguage: String? = nil,
            ragUsage: ElevenLabs.ConversationHistoryRagUsageCommonModel? = nil,
            textOnly: Bool? = nil,
            featuresUsage: ElevenLabs.FeaturesUsageCommonModel? = nil,
            elevenAssistant: ElevenLabs.ConversationHistoryElevenAssistantCommonModel? = nil,
            initiatorId: String? = nil,
            conversationInitiationSource: ElevenLabs.ConversationHistoryMetadataCommonModel.ConversationInitiationSource? = nil,
            conversationInitiationSourceVersion: String? = nil,
            timezone: String? = nil,
            asyncMetadata: ElevenLabs.AsyncConversationMetadata? = nil,
            whatsapp: ElevenLabs.WhatsAppConversationInfo? = nil,
            sms: ElevenLabs.SMSConversationInfo? = nil,
            agentCreatedFrom: ElevenLabs.ConversationHistoryMetadataCommonModel.AgentCreatedFrom? = nil,
            agentLastUpdatedFrom: ElevenLabs.ConversationHistoryMetadataCommonModel.AgentLastUpdatedFrom? = nil,
            voiceRewards: [ElevenLabs.ConversationVoiceRewardModel]? = nil,
            postCallWebhooks: [String: ElevenLabs.PostCallWebhookDelivery]? = nil,
            costFiat: Double? = nil
        ) {
            self.startTimeUnixSecs = startTimeUnixSecs
            self.callDurationSecs = callDurationSecs
            self.acceptedTimeUnixSecs = acceptedTimeUnixSecs
            self.queueWaitSecs = queueWaitSecs
            self.cost = cost
            self.deletionSettings = deletionSettings
            self.feedback = feedback
            self.authorizationMethod = authorizationMethod
            self.charging = charging
            self.phoneCall = phoneCall
            self.batchCall = batchCall
            self.campaign = campaign
            self.terminationReason = terminationReason
            self.error = error
            self.warnings = warnings
            self.mainLanguage = mainLanguage
            self.ragUsage = ragUsage
            self.textOnly = textOnly
            self.featuresUsage = featuresUsage
            self.elevenAssistant = elevenAssistant
            self.initiatorId = initiatorId
            self.conversationInitiationSource = conversationInitiationSource
            self.conversationInitiationSourceVersion = conversationInitiationSourceVersion
            self.timezone = timezone
            self.asyncMetadata = asyncMetadata
            self.whatsapp = whatsapp
            self.sms = sms
            self.agentCreatedFrom = agentCreatedFrom
            self.agentLastUpdatedFrom = agentLastUpdatedFrom
            self.voiceRewards = voiceRewards
            self.postCallWebhooks = postCallWebhooks
            self.costFiat = costFiat
        }
    }
}

extension ElevenLabs.ConversationHistoryMetadataCommonModel.AuthorizationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid": .invalid
            case "public": .`public`
            case "authorization_header": .authorizationHeader
            case "signed_url": .signedUrl
            case "shareable_link": .shareableLink
            case "livekit_token": .livekitToken
            case "livekit_token_website": .livekitTokenWebsite
            case "genesys_api_key": .genesysApiKey
            case "avaya_api_key": .avayaApiKey
            case "audiocodes_api_key": .audiocodesApiKey
            case "whatsapp": .whatsapp
            case "sms": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalid: "invalid"
        case .`public`: "public"
        case .authorizationHeader: "authorization_header"
        case .signedUrl: "signed_url"
        case .shareableLink: "shareable_link"
        case .livekitToken: "livekit_token"
        case .livekitTokenWebsite: "livekit_token_website"
        case .genesysApiKey: "genesys_api_key"
        case .avayaApiKey: "avaya_api_key"
        case .audiocodesApiKey: "audiocodes_api_key"
        case .whatsapp: "whatsapp"
        case .sms: "sms"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryMetadataCommonModel.PhoneCall {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("twilio") {
                    return .conversationHistoryTwilioPhoneCallModel(try ElevenLabs.ConversationHistoryTwilioPhoneCallModel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("exotel") {
                    return .conversationHistoryExotelPhoneCallModel(try ElevenLabs.ConversationHistoryExotelPhoneCallModel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sip_trunking") {
                    return .conversationHistorySipTrunkingPhoneCallModel(try ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conversationHistoryTwilioPhoneCallModel(let value): try ElevenLabs.ConversationHistoryTwilioPhoneCallModel.coder.json(value)
                case .conversationHistoryExotelPhoneCallModel(let value): try ElevenLabs.ConversationHistoryExotelPhoneCallModel.coder.json(value)
                case .conversationHistorySipTrunkingPhoneCallModel(let value): try ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ConversationHistoryMetadataCommonModel.ConversationInitiationSource {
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

extension ElevenLabs.ConversationHistoryMetadataCommonModel.AgentCreatedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cli": .cli
            case "ui": .ui
            case "api": .api
            case "template": .template
            case "architect": .architect
            case "mcp": .mcp
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cli: "cli"
        case .ui: "ui"
        case .api: "api"
        case .template: "template"
        case .architect: "architect"
        case .mcp: "mcp"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryMetadataCommonModel.AgentLastUpdatedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cli": .cli
            case "ui": .ui
            case "api": .api
            case "template": .template
            case "architect": .architect
            case "mcp": .mcp
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cli: "cli"
        case .ui: "ui"
        case .api: "api"
        case .template: "template"
        case .architect: "architect"
        case .mcp: "mcp"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationHistoryMetadataCommonModel {
    public enum AuthorizationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalid
        case `public`
        case authorizationHeader
        case signedUrl
        case shareableLink
        case livekitToken
        case livekitTokenWebsite
        case genesysApiKey
        case avayaApiKey
        case audiocodesApiKey
        case whatsapp
        case sms
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryMetadataCommonModel {
    public enum PhoneCall: Hashable, Sendable, JSON.Coded {
        indirect case conversationHistoryTwilioPhoneCallModel(ElevenLabs.ConversationHistoryTwilioPhoneCallModel)
        indirect case conversationHistoryExotelPhoneCallModel(ElevenLabs.ConversationHistoryExotelPhoneCallModel)
        indirect case conversationHistorySipTrunkingPhoneCallModel(ElevenLabs.ConversationHistorySIPTrunkingPhoneCallModel)
        case other(JSON)
    }
}

extension ElevenLabs.ConversationHistoryMetadataCommonModel {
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

extension ElevenLabs.ConversationHistoryMetadataCommonModel {
    public enum AgentCreatedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cli
        case ui
        case api
        case template
        case architect
        case mcp
        case unknown
        case other(String)
    }
}

extension ElevenLabs.ConversationHistoryMetadataCommonModel {
    public enum AgentLastUpdatedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cli
        case ui
        case api
        case template
        case architect
        case mcp
        case unknown
        case other(String)
    }
}
