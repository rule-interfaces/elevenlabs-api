import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSimulationTestResponseModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetSimulationTestResponseModel.TypeValue.simulation)
        public let type: ElevenLabs.GetSimulationTestResponseModel.TypeValue
        public var id: String
        public var name: String
        public var accessInfo: ElevenLabs.ResourceAccessInfo?
        public var fromConversationMetadata: ElevenLabs.TestFromConversationMetadataOutput?
        public var dynamicVariables: JSON?
        public var chatHistory: [ElevenLabs.ConversationHistoryTranscriptCommonModelOutput]?
        public var conversationInitiationSource: ElevenLabs.GetSimulationTestResponseModel.ConversationInitiationSource?
        public var environment: String?
        public var successCondition: String?
        public var successConditions: [String]?
        public var simulationScenario: String?
        public var simulationMaxTurns: Int64?
        public var simulationEnvironment: String?
        public var toolMockConfig: ElevenLabs.SimulationToolMockBehaviorConfig?
        public var toolMockOverrides: [String: [ElevenLabs.ToolResponseMockConfigOutput]]?
        public var evaluationModel: ElevenLabs.GetSimulationTestResponseModel.EvaluationModel?
        public var simulatedUserModel: ElevenLabs.GetSimulationTestResponseModel.SimulatedUserModel?

        public init(
            id: String,
            name: String,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil,
            fromConversationMetadata: ElevenLabs.TestFromConversationMetadataOutput? = nil,
            dynamicVariables: JSON? = nil,
            chatHistory: [ElevenLabs.ConversationHistoryTranscriptCommonModelOutput]? = nil,
            conversationInitiationSource: ElevenLabs.GetSimulationTestResponseModel.ConversationInitiationSource? = nil,
            environment: String? = nil,
            successCondition: String? = nil,
            successConditions: [String]? = nil,
            simulationScenario: String? = nil,
            simulationMaxTurns: Int64? = nil,
            simulationEnvironment: String? = nil,
            toolMockConfig: ElevenLabs.SimulationToolMockBehaviorConfig? = nil,
            toolMockOverrides: [String: [ElevenLabs.ToolResponseMockConfigOutput]]? = nil,
            evaluationModel: ElevenLabs.GetSimulationTestResponseModel.EvaluationModel? = nil,
            simulatedUserModel: ElevenLabs.GetSimulationTestResponseModel.SimulatedUserModel? = nil
        ) {
            self.id = id
            self.name = name
            self.accessInfo = accessInfo
            self.fromConversationMetadata = fromConversationMetadata
            self.dynamicVariables = dynamicVariables
            self.chatHistory = chatHistory
            self.conversationInitiationSource = conversationInitiationSource
            self.environment = environment
            self.successCondition = successCondition
            self.successConditions = successConditions
            self.simulationScenario = simulationScenario
            self.simulationMaxTurns = simulationMaxTurns
            self.simulationEnvironment = simulationEnvironment
            self.toolMockConfig = toolMockConfig
            self.toolMockOverrides = toolMockOverrides
            self.evaluationModel = evaluationModel
            self.simulatedUserModel = simulatedUserModel
            self.type = .simulation
        }

        private init(
            type: ElevenLabs.GetSimulationTestResponseModel.TypeValue,
            id: String,
            name: String,
            accessInfo: ElevenLabs.ResourceAccessInfo?,
            fromConversationMetadata: ElevenLabs.TestFromConversationMetadataOutput?,
            dynamicVariables: JSON?,
            chatHistory: [ElevenLabs.ConversationHistoryTranscriptCommonModelOutput]?,
            conversationInitiationSource: ElevenLabs.GetSimulationTestResponseModel.ConversationInitiationSource?,
            environment: String?,
            successCondition: String?,
            successConditions: [String]?,
            simulationScenario: String?,
            simulationMaxTurns: Int64?,
            simulationEnvironment: String?,
            toolMockConfig: ElevenLabs.SimulationToolMockBehaviorConfig?,
            toolMockOverrides: [String: [ElevenLabs.ToolResponseMockConfigOutput]]?,
            evaluationModel: ElevenLabs.GetSimulationTestResponseModel.EvaluationModel?,
            simulatedUserModel: ElevenLabs.GetSimulationTestResponseModel.SimulatedUserModel?
        ) {
            self.type = type
            self.id = id
            self.name = name
            self.accessInfo = accessInfo
            self.fromConversationMetadata = fromConversationMetadata
            self.dynamicVariables = dynamicVariables
            self.chatHistory = chatHistory
            self.conversationInitiationSource = conversationInitiationSource
            self.environment = environment
            self.successCondition = successCondition
            self.successConditions = successConditions
            self.simulationScenario = simulationScenario
            self.simulationMaxTurns = simulationMaxTurns
            self.simulationEnvironment = simulationEnvironment
            self.toolMockConfig = toolMockConfig
            self.toolMockOverrides = toolMockOverrides
            self.evaluationModel = evaluationModel
            self.simulatedUserModel = simulatedUserModel
        }
    }
}

extension ElevenLabs.GetSimulationTestResponseModel.ConversationInitiationSource {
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

extension ElevenLabs.GetSimulationTestResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GetSimulationTestResponseModel.EvaluationModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-4o-mini": .gpt4OMini
            case "gpt-4o": .gpt4O
            case "gpt-4": .gpt4
            case "gpt-4-turbo": .gpt4Turbo
            case "gpt-4.1": .gpt41
            case "gpt-4.1-mini": .gpt41Mini
            case "gpt-4.1-nano": .gpt41Nano
            case "gpt-5": .gpt5
            case "gpt-5.1": .gpt51
            case "gpt-5.2": .gpt52
            case "gpt-5.2-chat-latest": .gpt52ChatLatest
            case "gpt-5.4": .gpt54
            case "gpt-5.4-mini": .gpt54Mini
            case "gpt-5.4-nano": .gpt54Nano
            case "gpt-5.5": .gpt55
            case "gpt-5.6-sol": .gpt56Sol
            case "gpt-5.6-terra": .gpt56Terra
            case "gpt-5.6-luna": .gpt56Luna
            case "gpt-6-astra": .gpt6Astra
            case "gpt-6-sol": .gpt6Sol
            case "gpt-6-luna": .gpt6Luna
            case "gpt-6.1-sol": .gpt61Sol
            case "gpt-6.1-terra": .gpt61Terra
            case "gpt-6.2-astra": .gpt62Astra
            case "gpt-6.2-sol": .gpt62Sol
            case "gpt-5-mini": .gpt5Mini
            case "gpt-5-nano": .gpt5Nano
            case "gpt-3.5-turbo": .gpt35Turbo
            case "gemini-1.5-pro": .gemini15Pro
            case "gemini-1.5-flash": .gemini15Flash
            case "gemini-2.0-flash": .gemini20Flash
            case "gemini-2.0-flash-lite": .gemini20FlashLite
            case "gemini-2.5-flash-lite": .gemini25FlashLite
            case "gemini-2.5-flash": .gemini25Flash
            case "gemini-3-pro-preview": .gemini3ProPreview
            case "gemini-3-flash-preview": .gemini3FlashPreview
            case "gemini-3.1-pro-preview": .gemini31ProPreview
            case "gemini-3.1-flash-lite-preview": .gemini31FlashLitePreview
            case "gemini-3.1-flash-lite": .gemini31FlashLite
            case "gemini-3.5-flash": .gemini35Flash
            case "gemini-3.5-flash-lite": .gemini35FlashLite
            case "gemini-3.6-flash": .gemini36Flash
            case "gemini-3.7-flash": .gemini37Flash
            case "gemini-3.8-flash": .gemini38Flash
            case "gemini-4-argon": .gemini4Argon
            case "gemini-4-hydrogen": .gemini4Hydrogen
            case "gemini-4-neon": .gemini4Neon
            case "claude-sonnet-4-5": .claudeSonnet45
            case "claude-opus-4-6": .claudeOpus46
            case "claude-opus-4-7": .claudeOpus47
            case "claude-opus-4-8": .claudeOpus48
            case "claude-opus-5": .claudeOpus5
            case "claude-opus-5-5": .claudeOpus55
            case "claude-sonnet-4-6": .claudeSonnet46
            case "claude-sonnet-5": .claudeSonnet5
            case "claude-sonnet-5-5": .claudeSonnet55
            case "claude-sonnet-4": .claudeSonnet4
            case "claude-haiku-4-5": .claudeHaiku45
            case "claude-haiku-5-5": .claudeHaiku55
            case "claude-3-7-sonnet": .claude37Sonnet
            case "claude-3-5-sonnet": .claude35Sonnet
            case "claude-3-5-sonnet-v1": .claude35SonnetV1
            case "claude-3-haiku": .claude3Haiku
            case "custom-llm": .customLlm
            case "qwen3-4b": .qwen34B
            case "qwen3-30b-a3b": .qwen330BA3b
            case "qwen36-35b-a3b": .qwen3635BA3b
            case "qwen35-397b-a17b": .qwen35397BA17b
            case "gpt-oss-20b": .gptOss20B
            case "gpt-oss-120b": .gptOss120B
            case "glm-45-air-fp8": .glm45AirFp8
            case "glm-52": .glm52
            case "deepseek-v41-flash": .deepseekV41Flash
            case "deepseek-v41-flash-1214": .deepseekV41Flash1214
            case "qwen4-35b-a3b": .qwen435BA3b
            case "nemotron-35-super-vl-nvfp4": .nemotron35SuperVlNvfp4
            case "gemini-2.5-flash-preview-09-2025": .gemini25FlashPreview092025
            case "gemini-2.5-flash-lite-preview-09-2025": .gemini25FlashLitePreview092025
            case "gemini-2.5-flash-preview-05-20": .gemini25FlashPreview0520
            case "gemini-2.5-flash-preview-04-17": .gemini25FlashPreview0417
            case "gemini-2.5-flash-lite-preview-06-17": .gemini25FlashLitePreview0617
            case "gemini-2.0-flash-lite-001": .gemini20FlashLite001
            case "gemini-2.0-flash-001": .gemini20Flash001
            case "gemini-1.5-flash-002": .gemini15Flash002
            case "gemini-1.5-flash-001": .gemini15Flash001
            case "gemini-1.5-pro-002": .gemini15Pro002
            case "gemini-1.5-pro-001": .gemini15Pro001
            case "claude-sonnet-4@20250514": .claudeSonnet420250514
            case "claude-sonnet-4-5@20250929": .claudeSonnet4520250929
            case "claude-haiku-4-5@20251001": .claudeHaiku4520251001
            case "claude-3-7-sonnet@20250219": .claude37Sonnet20250219
            case "claude-3-5-sonnet@20240620": .claude35Sonnet20240620
            case "claude-3-5-sonnet-v2@20241022": .claude35SonnetV220241022
            case "claude-3-haiku@20240307": .claude3Haiku20240307
            case "gpt-5-2025-08-07": .gpt520250807
            case "gpt-5.1-2025-11-13": .gpt5120251113
            case "gpt-5.2-2025-12-11": .gpt5220251211
            case "gpt-5.4-2026-03-05": .gpt5420260305
            case "gpt-5.4-mini-2026-03-17": .gpt54Mini20260317
            case "gpt-5.4-nano-2026-03-17": .gpt54Nano20260317
            case "gpt-5.5-2026-04-23": .gpt5520260423
            case "gpt-5-mini-2025-08-07": .gpt5Mini20250807
            case "gpt-5-nano-2025-08-07": .gpt5Nano20250807
            case "gpt-4.1-2025-04-14": .gpt4120250414
            case "gpt-4.1-mini-2025-04-14": .gpt41Mini20250414
            case "gpt-4.1-nano-2025-04-14": .gpt41Nano20250414
            case "gpt-4o-mini-2024-07-18": .gpt4OMini20240718
            case "gpt-4o-2024-11-20": .gpt4O20241120
            case "gpt-4o-2024-08-06": .gpt4O20240806
            case "gpt-4o-2024-05-13": .gpt4O20240513
            case "gpt-4-0613": .gpt40613
            case "gpt-4-0314": .gpt40314
            case "gpt-4-turbo-2024-04-09": .gpt4Turbo20240409
            case "gpt-3.5-turbo-0125": .gpt35Turbo0125
            case "gpt-3.5-turbo-1106": .gpt35Turbo1106
            case "watt-tool-8b": .wattTool8B
            case "watt-tool-70b": .wattTool70B
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gpt4OMini: "gpt-4o-mini"
        case .gpt4O: "gpt-4o"
        case .gpt4: "gpt-4"
        case .gpt4Turbo: "gpt-4-turbo"
        case .gpt41: "gpt-4.1"
        case .gpt41Mini: "gpt-4.1-mini"
        case .gpt41Nano: "gpt-4.1-nano"
        case .gpt5: "gpt-5"
        case .gpt51: "gpt-5.1"
        case .gpt52: "gpt-5.2"
        case .gpt52ChatLatest: "gpt-5.2-chat-latest"
        case .gpt54: "gpt-5.4"
        case .gpt54Mini: "gpt-5.4-mini"
        case .gpt54Nano: "gpt-5.4-nano"
        case .gpt55: "gpt-5.5"
        case .gpt56Sol: "gpt-5.6-sol"
        case .gpt56Terra: "gpt-5.6-terra"
        case .gpt56Luna: "gpt-5.6-luna"
        case .gpt6Astra: "gpt-6-astra"
        case .gpt6Sol: "gpt-6-sol"
        case .gpt6Luna: "gpt-6-luna"
        case .gpt61Sol: "gpt-6.1-sol"
        case .gpt61Terra: "gpt-6.1-terra"
        case .gpt62Astra: "gpt-6.2-astra"
        case .gpt62Sol: "gpt-6.2-sol"
        case .gpt5Mini: "gpt-5-mini"
        case .gpt5Nano: "gpt-5-nano"
        case .gpt35Turbo: "gpt-3.5-turbo"
        case .gemini15Pro: "gemini-1.5-pro"
        case .gemini15Flash: "gemini-1.5-flash"
        case .gemini20Flash: "gemini-2.0-flash"
        case .gemini20FlashLite: "gemini-2.0-flash-lite"
        case .gemini25FlashLite: "gemini-2.5-flash-lite"
        case .gemini25Flash: "gemini-2.5-flash"
        case .gemini3ProPreview: "gemini-3-pro-preview"
        case .gemini3FlashPreview: "gemini-3-flash-preview"
        case .gemini31ProPreview: "gemini-3.1-pro-preview"
        case .gemini31FlashLitePreview: "gemini-3.1-flash-lite-preview"
        case .gemini31FlashLite: "gemini-3.1-flash-lite"
        case .gemini35Flash: "gemini-3.5-flash"
        case .gemini35FlashLite: "gemini-3.5-flash-lite"
        case .gemini36Flash: "gemini-3.6-flash"
        case .gemini37Flash: "gemini-3.7-flash"
        case .gemini38Flash: "gemini-3.8-flash"
        case .gemini4Argon: "gemini-4-argon"
        case .gemini4Hydrogen: "gemini-4-hydrogen"
        case .gemini4Neon: "gemini-4-neon"
        case .claudeSonnet45: "claude-sonnet-4-5"
        case .claudeOpus46: "claude-opus-4-6"
        case .claudeOpus47: "claude-opus-4-7"
        case .claudeOpus48: "claude-opus-4-8"
        case .claudeOpus5: "claude-opus-5"
        case .claudeOpus55: "claude-opus-5-5"
        case .claudeSonnet46: "claude-sonnet-4-6"
        case .claudeSonnet5: "claude-sonnet-5"
        case .claudeSonnet55: "claude-sonnet-5-5"
        case .claudeSonnet4: "claude-sonnet-4"
        case .claudeHaiku45: "claude-haiku-4-5"
        case .claudeHaiku55: "claude-haiku-5-5"
        case .claude37Sonnet: "claude-3-7-sonnet"
        case .claude35Sonnet: "claude-3-5-sonnet"
        case .claude35SonnetV1: "claude-3-5-sonnet-v1"
        case .claude3Haiku: "claude-3-haiku"
        case .customLlm: "custom-llm"
        case .qwen34B: "qwen3-4b"
        case .qwen330BA3b: "qwen3-30b-a3b"
        case .qwen3635BA3b: "qwen36-35b-a3b"
        case .qwen35397BA17b: "qwen35-397b-a17b"
        case .gptOss20B: "gpt-oss-20b"
        case .gptOss120B: "gpt-oss-120b"
        case .glm45AirFp8: "glm-45-air-fp8"
        case .glm52: "glm-52"
        case .deepseekV41Flash: "deepseek-v41-flash"
        case .deepseekV41Flash1214: "deepseek-v41-flash-1214"
        case .qwen435BA3b: "qwen4-35b-a3b"
        case .nemotron35SuperVlNvfp4: "nemotron-35-super-vl-nvfp4"
        case .gemini25FlashPreview092025: "gemini-2.5-flash-preview-09-2025"
        case .gemini25FlashLitePreview092025: "gemini-2.5-flash-lite-preview-09-2025"
        case .gemini25FlashPreview0520: "gemini-2.5-flash-preview-05-20"
        case .gemini25FlashPreview0417: "gemini-2.5-flash-preview-04-17"
        case .gemini25FlashLitePreview0617: "gemini-2.5-flash-lite-preview-06-17"
        case .gemini20FlashLite001: "gemini-2.0-flash-lite-001"
        case .gemini20Flash001: "gemini-2.0-flash-001"
        case .gemini15Flash002: "gemini-1.5-flash-002"
        case .gemini15Flash001: "gemini-1.5-flash-001"
        case .gemini15Pro002: "gemini-1.5-pro-002"
        case .gemini15Pro001: "gemini-1.5-pro-001"
        case .claudeSonnet420250514: "claude-sonnet-4@20250514"
        case .claudeSonnet4520250929: "claude-sonnet-4-5@20250929"
        case .claudeHaiku4520251001: "claude-haiku-4-5@20251001"
        case .claude37Sonnet20250219: "claude-3-7-sonnet@20250219"
        case .claude35Sonnet20240620: "claude-3-5-sonnet@20240620"
        case .claude35SonnetV220241022: "claude-3-5-sonnet-v2@20241022"
        case .claude3Haiku20240307: "claude-3-haiku@20240307"
        case .gpt520250807: "gpt-5-2025-08-07"
        case .gpt5120251113: "gpt-5.1-2025-11-13"
        case .gpt5220251211: "gpt-5.2-2025-12-11"
        case .gpt5420260305: "gpt-5.4-2026-03-05"
        case .gpt54Mini20260317: "gpt-5.4-mini-2026-03-17"
        case .gpt54Nano20260317: "gpt-5.4-nano-2026-03-17"
        case .gpt5520260423: "gpt-5.5-2026-04-23"
        case .gpt5Mini20250807: "gpt-5-mini-2025-08-07"
        case .gpt5Nano20250807: "gpt-5-nano-2025-08-07"
        case .gpt4120250414: "gpt-4.1-2025-04-14"
        case .gpt41Mini20250414: "gpt-4.1-mini-2025-04-14"
        case .gpt41Nano20250414: "gpt-4.1-nano-2025-04-14"
        case .gpt4OMini20240718: "gpt-4o-mini-2024-07-18"
        case .gpt4O20241120: "gpt-4o-2024-11-20"
        case .gpt4O20240806: "gpt-4o-2024-08-06"
        case .gpt4O20240513: "gpt-4o-2024-05-13"
        case .gpt40613: "gpt-4-0613"
        case .gpt40314: "gpt-4-0314"
        case .gpt4Turbo20240409: "gpt-4-turbo-2024-04-09"
        case .gpt35Turbo0125: "gpt-3.5-turbo-0125"
        case .gpt35Turbo1106: "gpt-3.5-turbo-1106"
        case .wattTool8B: "watt-tool-8b"
        case .wattTool70B: "watt-tool-70b"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetSimulationTestResponseModel.SimulatedUserModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-4o-mini": .gpt4OMini
            case "gpt-4o": .gpt4O
            case "gpt-4": .gpt4
            case "gpt-4-turbo": .gpt4Turbo
            case "gpt-4.1": .gpt41
            case "gpt-4.1-mini": .gpt41Mini
            case "gpt-4.1-nano": .gpt41Nano
            case "gpt-5": .gpt5
            case "gpt-5.1": .gpt51
            case "gpt-5.2": .gpt52
            case "gpt-5.2-chat-latest": .gpt52ChatLatest
            case "gpt-5.4": .gpt54
            case "gpt-5.4-mini": .gpt54Mini
            case "gpt-5.4-nano": .gpt54Nano
            case "gpt-5.5": .gpt55
            case "gpt-5.6-sol": .gpt56Sol
            case "gpt-5.6-terra": .gpt56Terra
            case "gpt-5.6-luna": .gpt56Luna
            case "gpt-6-astra": .gpt6Astra
            case "gpt-6-sol": .gpt6Sol
            case "gpt-6-luna": .gpt6Luna
            case "gpt-6.1-sol": .gpt61Sol
            case "gpt-6.1-terra": .gpt61Terra
            case "gpt-6.2-astra": .gpt62Astra
            case "gpt-6.2-sol": .gpt62Sol
            case "gpt-5-mini": .gpt5Mini
            case "gpt-5-nano": .gpt5Nano
            case "gpt-3.5-turbo": .gpt35Turbo
            case "gemini-1.5-pro": .gemini15Pro
            case "gemini-1.5-flash": .gemini15Flash
            case "gemini-2.0-flash": .gemini20Flash
            case "gemini-2.0-flash-lite": .gemini20FlashLite
            case "gemini-2.5-flash-lite": .gemini25FlashLite
            case "gemini-2.5-flash": .gemini25Flash
            case "gemini-3-pro-preview": .gemini3ProPreview
            case "gemini-3-flash-preview": .gemini3FlashPreview
            case "gemini-3.1-pro-preview": .gemini31ProPreview
            case "gemini-3.1-flash-lite-preview": .gemini31FlashLitePreview
            case "gemini-3.1-flash-lite": .gemini31FlashLite
            case "gemini-3.5-flash": .gemini35Flash
            case "gemini-3.5-flash-lite": .gemini35FlashLite
            case "gemini-3.6-flash": .gemini36Flash
            case "gemini-3.7-flash": .gemini37Flash
            case "gemini-3.8-flash": .gemini38Flash
            case "gemini-4-argon": .gemini4Argon
            case "gemini-4-hydrogen": .gemini4Hydrogen
            case "gemini-4-neon": .gemini4Neon
            case "claude-sonnet-4-5": .claudeSonnet45
            case "claude-opus-4-6": .claudeOpus46
            case "claude-opus-4-7": .claudeOpus47
            case "claude-opus-4-8": .claudeOpus48
            case "claude-opus-5": .claudeOpus5
            case "claude-opus-5-5": .claudeOpus55
            case "claude-sonnet-4-6": .claudeSonnet46
            case "claude-sonnet-5": .claudeSonnet5
            case "claude-sonnet-5-5": .claudeSonnet55
            case "claude-sonnet-4": .claudeSonnet4
            case "claude-haiku-4-5": .claudeHaiku45
            case "claude-haiku-5-5": .claudeHaiku55
            case "claude-3-7-sonnet": .claude37Sonnet
            case "claude-3-5-sonnet": .claude35Sonnet
            case "claude-3-5-sonnet-v1": .claude35SonnetV1
            case "claude-3-haiku": .claude3Haiku
            case "custom-llm": .customLlm
            case "qwen3-4b": .qwen34B
            case "qwen3-30b-a3b": .qwen330BA3b
            case "qwen36-35b-a3b": .qwen3635BA3b
            case "qwen35-397b-a17b": .qwen35397BA17b
            case "gpt-oss-20b": .gptOss20B
            case "gpt-oss-120b": .gptOss120B
            case "glm-45-air-fp8": .glm45AirFp8
            case "glm-52": .glm52
            case "deepseek-v41-flash": .deepseekV41Flash
            case "deepseek-v41-flash-1214": .deepseekV41Flash1214
            case "qwen4-35b-a3b": .qwen435BA3b
            case "nemotron-35-super-vl-nvfp4": .nemotron35SuperVlNvfp4
            case "gemini-2.5-flash-preview-09-2025": .gemini25FlashPreview092025
            case "gemini-2.5-flash-lite-preview-09-2025": .gemini25FlashLitePreview092025
            case "gemini-2.5-flash-preview-05-20": .gemini25FlashPreview0520
            case "gemini-2.5-flash-preview-04-17": .gemini25FlashPreview0417
            case "gemini-2.5-flash-lite-preview-06-17": .gemini25FlashLitePreview0617
            case "gemini-2.0-flash-lite-001": .gemini20FlashLite001
            case "gemini-2.0-flash-001": .gemini20Flash001
            case "gemini-1.5-flash-002": .gemini15Flash002
            case "gemini-1.5-flash-001": .gemini15Flash001
            case "gemini-1.5-pro-002": .gemini15Pro002
            case "gemini-1.5-pro-001": .gemini15Pro001
            case "claude-sonnet-4@20250514": .claudeSonnet420250514
            case "claude-sonnet-4-5@20250929": .claudeSonnet4520250929
            case "claude-haiku-4-5@20251001": .claudeHaiku4520251001
            case "claude-3-7-sonnet@20250219": .claude37Sonnet20250219
            case "claude-3-5-sonnet@20240620": .claude35Sonnet20240620
            case "claude-3-5-sonnet-v2@20241022": .claude35SonnetV220241022
            case "claude-3-haiku@20240307": .claude3Haiku20240307
            case "gpt-5-2025-08-07": .gpt520250807
            case "gpt-5.1-2025-11-13": .gpt5120251113
            case "gpt-5.2-2025-12-11": .gpt5220251211
            case "gpt-5.4-2026-03-05": .gpt5420260305
            case "gpt-5.4-mini-2026-03-17": .gpt54Mini20260317
            case "gpt-5.4-nano-2026-03-17": .gpt54Nano20260317
            case "gpt-5.5-2026-04-23": .gpt5520260423
            case "gpt-5-mini-2025-08-07": .gpt5Mini20250807
            case "gpt-5-nano-2025-08-07": .gpt5Nano20250807
            case "gpt-4.1-2025-04-14": .gpt4120250414
            case "gpt-4.1-mini-2025-04-14": .gpt41Mini20250414
            case "gpt-4.1-nano-2025-04-14": .gpt41Nano20250414
            case "gpt-4o-mini-2024-07-18": .gpt4OMini20240718
            case "gpt-4o-2024-11-20": .gpt4O20241120
            case "gpt-4o-2024-08-06": .gpt4O20240806
            case "gpt-4o-2024-05-13": .gpt4O20240513
            case "gpt-4-0613": .gpt40613
            case "gpt-4-0314": .gpt40314
            case "gpt-4-turbo-2024-04-09": .gpt4Turbo20240409
            case "gpt-3.5-turbo-0125": .gpt35Turbo0125
            case "gpt-3.5-turbo-1106": .gpt35Turbo1106
            case "watt-tool-8b": .wattTool8B
            case "watt-tool-70b": .wattTool70B
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gpt4OMini: "gpt-4o-mini"
        case .gpt4O: "gpt-4o"
        case .gpt4: "gpt-4"
        case .gpt4Turbo: "gpt-4-turbo"
        case .gpt41: "gpt-4.1"
        case .gpt41Mini: "gpt-4.1-mini"
        case .gpt41Nano: "gpt-4.1-nano"
        case .gpt5: "gpt-5"
        case .gpt51: "gpt-5.1"
        case .gpt52: "gpt-5.2"
        case .gpt52ChatLatest: "gpt-5.2-chat-latest"
        case .gpt54: "gpt-5.4"
        case .gpt54Mini: "gpt-5.4-mini"
        case .gpt54Nano: "gpt-5.4-nano"
        case .gpt55: "gpt-5.5"
        case .gpt56Sol: "gpt-5.6-sol"
        case .gpt56Terra: "gpt-5.6-terra"
        case .gpt56Luna: "gpt-5.6-luna"
        case .gpt6Astra: "gpt-6-astra"
        case .gpt6Sol: "gpt-6-sol"
        case .gpt6Luna: "gpt-6-luna"
        case .gpt61Sol: "gpt-6.1-sol"
        case .gpt61Terra: "gpt-6.1-terra"
        case .gpt62Astra: "gpt-6.2-astra"
        case .gpt62Sol: "gpt-6.2-sol"
        case .gpt5Mini: "gpt-5-mini"
        case .gpt5Nano: "gpt-5-nano"
        case .gpt35Turbo: "gpt-3.5-turbo"
        case .gemini15Pro: "gemini-1.5-pro"
        case .gemini15Flash: "gemini-1.5-flash"
        case .gemini20Flash: "gemini-2.0-flash"
        case .gemini20FlashLite: "gemini-2.0-flash-lite"
        case .gemini25FlashLite: "gemini-2.5-flash-lite"
        case .gemini25Flash: "gemini-2.5-flash"
        case .gemini3ProPreview: "gemini-3-pro-preview"
        case .gemini3FlashPreview: "gemini-3-flash-preview"
        case .gemini31ProPreview: "gemini-3.1-pro-preview"
        case .gemini31FlashLitePreview: "gemini-3.1-flash-lite-preview"
        case .gemini31FlashLite: "gemini-3.1-flash-lite"
        case .gemini35Flash: "gemini-3.5-flash"
        case .gemini35FlashLite: "gemini-3.5-flash-lite"
        case .gemini36Flash: "gemini-3.6-flash"
        case .gemini37Flash: "gemini-3.7-flash"
        case .gemini38Flash: "gemini-3.8-flash"
        case .gemini4Argon: "gemini-4-argon"
        case .gemini4Hydrogen: "gemini-4-hydrogen"
        case .gemini4Neon: "gemini-4-neon"
        case .claudeSonnet45: "claude-sonnet-4-5"
        case .claudeOpus46: "claude-opus-4-6"
        case .claudeOpus47: "claude-opus-4-7"
        case .claudeOpus48: "claude-opus-4-8"
        case .claudeOpus5: "claude-opus-5"
        case .claudeOpus55: "claude-opus-5-5"
        case .claudeSonnet46: "claude-sonnet-4-6"
        case .claudeSonnet5: "claude-sonnet-5"
        case .claudeSonnet55: "claude-sonnet-5-5"
        case .claudeSonnet4: "claude-sonnet-4"
        case .claudeHaiku45: "claude-haiku-4-5"
        case .claudeHaiku55: "claude-haiku-5-5"
        case .claude37Sonnet: "claude-3-7-sonnet"
        case .claude35Sonnet: "claude-3-5-sonnet"
        case .claude35SonnetV1: "claude-3-5-sonnet-v1"
        case .claude3Haiku: "claude-3-haiku"
        case .customLlm: "custom-llm"
        case .qwen34B: "qwen3-4b"
        case .qwen330BA3b: "qwen3-30b-a3b"
        case .qwen3635BA3b: "qwen36-35b-a3b"
        case .qwen35397BA17b: "qwen35-397b-a17b"
        case .gptOss20B: "gpt-oss-20b"
        case .gptOss120B: "gpt-oss-120b"
        case .glm45AirFp8: "glm-45-air-fp8"
        case .glm52: "glm-52"
        case .deepseekV41Flash: "deepseek-v41-flash"
        case .deepseekV41Flash1214: "deepseek-v41-flash-1214"
        case .qwen435BA3b: "qwen4-35b-a3b"
        case .nemotron35SuperVlNvfp4: "nemotron-35-super-vl-nvfp4"
        case .gemini25FlashPreview092025: "gemini-2.5-flash-preview-09-2025"
        case .gemini25FlashLitePreview092025: "gemini-2.5-flash-lite-preview-09-2025"
        case .gemini25FlashPreview0520: "gemini-2.5-flash-preview-05-20"
        case .gemini25FlashPreview0417: "gemini-2.5-flash-preview-04-17"
        case .gemini25FlashLitePreview0617: "gemini-2.5-flash-lite-preview-06-17"
        case .gemini20FlashLite001: "gemini-2.0-flash-lite-001"
        case .gemini20Flash001: "gemini-2.0-flash-001"
        case .gemini15Flash002: "gemini-1.5-flash-002"
        case .gemini15Flash001: "gemini-1.5-flash-001"
        case .gemini15Pro002: "gemini-1.5-pro-002"
        case .gemini15Pro001: "gemini-1.5-pro-001"
        case .claudeSonnet420250514: "claude-sonnet-4@20250514"
        case .claudeSonnet4520250929: "claude-sonnet-4-5@20250929"
        case .claudeHaiku4520251001: "claude-haiku-4-5@20251001"
        case .claude37Sonnet20250219: "claude-3-7-sonnet@20250219"
        case .claude35Sonnet20240620: "claude-3-5-sonnet@20240620"
        case .claude35SonnetV220241022: "claude-3-5-sonnet-v2@20241022"
        case .claude3Haiku20240307: "claude-3-haiku@20240307"
        case .gpt520250807: "gpt-5-2025-08-07"
        case .gpt5120251113: "gpt-5.1-2025-11-13"
        case .gpt5220251211: "gpt-5.2-2025-12-11"
        case .gpt5420260305: "gpt-5.4-2026-03-05"
        case .gpt54Mini20260317: "gpt-5.4-mini-2026-03-17"
        case .gpt54Nano20260317: "gpt-5.4-nano-2026-03-17"
        case .gpt5520260423: "gpt-5.5-2026-04-23"
        case .gpt5Mini20250807: "gpt-5-mini-2025-08-07"
        case .gpt5Nano20250807: "gpt-5-nano-2025-08-07"
        case .gpt4120250414: "gpt-4.1-2025-04-14"
        case .gpt41Mini20250414: "gpt-4.1-mini-2025-04-14"
        case .gpt41Nano20250414: "gpt-4.1-nano-2025-04-14"
        case .gpt4OMini20240718: "gpt-4o-mini-2024-07-18"
        case .gpt4O20241120: "gpt-4o-2024-11-20"
        case .gpt4O20240806: "gpt-4o-2024-08-06"
        case .gpt4O20240513: "gpt-4o-2024-05-13"
        case .gpt40613: "gpt-4-0613"
        case .gpt40314: "gpt-4-0314"
        case .gpt4Turbo20240409: "gpt-4-turbo-2024-04-09"
        case .gpt35Turbo0125: "gpt-3.5-turbo-0125"
        case .gpt35Turbo1106: "gpt-3.5-turbo-1106"
        case .wattTool8B: "watt-tool-8b"
        case .wattTool70B: "watt-tool-70b"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetSimulationTestResponseModel {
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

extension ElevenLabs.GetSimulationTestResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case simulation
    }
}

extension ElevenLabs.GetSimulationTestResponseModel {
    public enum EvaluationModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gpt4OMini
        case gpt4O
        case gpt4
        case gpt4Turbo
        case gpt41
        case gpt41Mini
        case gpt41Nano
        case gpt5
        case gpt51
        case gpt52
        case gpt52ChatLatest
        case gpt54
        case gpt54Mini
        case gpt54Nano
        case gpt55
        case gpt56Sol
        case gpt56Terra
        case gpt56Luna
        case gpt6Astra
        case gpt6Sol
        case gpt6Luna
        case gpt61Sol
        case gpt61Terra
        case gpt62Astra
        case gpt62Sol
        case gpt5Mini
        case gpt5Nano
        case gpt35Turbo
        case gemini15Pro
        case gemini15Flash
        case gemini20Flash
        case gemini20FlashLite
        case gemini25FlashLite
        case gemini25Flash
        case gemini3ProPreview
        case gemini3FlashPreview
        case gemini31ProPreview
        case gemini31FlashLitePreview
        case gemini31FlashLite
        case gemini35Flash
        case gemini35FlashLite
        case gemini36Flash
        case gemini37Flash
        case gemini38Flash
        case gemini4Argon
        case gemini4Hydrogen
        case gemini4Neon
        case claudeSonnet45
        case claudeOpus46
        case claudeOpus47
        case claudeOpus48
        case claudeOpus5
        case claudeOpus55
        case claudeSonnet46
        case claudeSonnet5
        case claudeSonnet55
        case claudeSonnet4
        case claudeHaiku45
        case claudeHaiku55
        case claude37Sonnet
        case claude35Sonnet
        case claude35SonnetV1
        case claude3Haiku
        case customLlm
        case qwen34B
        case qwen330BA3b
        case qwen3635BA3b
        case qwen35397BA17b
        case gptOss20B
        case gptOss120B
        case glm45AirFp8
        case glm52
        case deepseekV41Flash
        case deepseekV41Flash1214
        case qwen435BA3b
        case nemotron35SuperVlNvfp4
        case gemini25FlashPreview092025
        case gemini25FlashLitePreview092025
        case gemini25FlashPreview0520
        case gemini25FlashPreview0417
        case gemini25FlashLitePreview0617
        case gemini20FlashLite001
        case gemini20Flash001
        case gemini15Flash002
        case gemini15Flash001
        case gemini15Pro002
        case gemini15Pro001
        case claudeSonnet420250514
        case claudeSonnet4520250929
        case claudeHaiku4520251001
        case claude37Sonnet20250219
        case claude35Sonnet20240620
        case claude35SonnetV220241022
        case claude3Haiku20240307
        case gpt520250807
        case gpt5120251113
        case gpt5220251211
        case gpt5420260305
        case gpt54Mini20260317
        case gpt54Nano20260317
        case gpt5520260423
        case gpt5Mini20250807
        case gpt5Nano20250807
        case gpt4120250414
        case gpt41Mini20250414
        case gpt41Nano20250414
        case gpt4OMini20240718
        case gpt4O20241120
        case gpt4O20240806
        case gpt4O20240513
        case gpt40613
        case gpt40314
        case gpt4Turbo20240409
        case gpt35Turbo0125
        case gpt35Turbo1106
        case wattTool8B
        case wattTool70B
        case other(String)
    }
}

extension ElevenLabs.GetSimulationTestResponseModel {
    public enum SimulatedUserModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gpt4OMini
        case gpt4O
        case gpt4
        case gpt4Turbo
        case gpt41
        case gpt41Mini
        case gpt41Nano
        case gpt5
        case gpt51
        case gpt52
        case gpt52ChatLatest
        case gpt54
        case gpt54Mini
        case gpt54Nano
        case gpt55
        case gpt56Sol
        case gpt56Terra
        case gpt56Luna
        case gpt6Astra
        case gpt6Sol
        case gpt6Luna
        case gpt61Sol
        case gpt61Terra
        case gpt62Astra
        case gpt62Sol
        case gpt5Mini
        case gpt5Nano
        case gpt35Turbo
        case gemini15Pro
        case gemini15Flash
        case gemini20Flash
        case gemini20FlashLite
        case gemini25FlashLite
        case gemini25Flash
        case gemini3ProPreview
        case gemini3FlashPreview
        case gemini31ProPreview
        case gemini31FlashLitePreview
        case gemini31FlashLite
        case gemini35Flash
        case gemini35FlashLite
        case gemini36Flash
        case gemini37Flash
        case gemini38Flash
        case gemini4Argon
        case gemini4Hydrogen
        case gemini4Neon
        case claudeSonnet45
        case claudeOpus46
        case claudeOpus47
        case claudeOpus48
        case claudeOpus5
        case claudeOpus55
        case claudeSonnet46
        case claudeSonnet5
        case claudeSonnet55
        case claudeSonnet4
        case claudeHaiku45
        case claudeHaiku55
        case claude37Sonnet
        case claude35Sonnet
        case claude35SonnetV1
        case claude3Haiku
        case customLlm
        case qwen34B
        case qwen330BA3b
        case qwen3635BA3b
        case qwen35397BA17b
        case gptOss20B
        case gptOss120B
        case glm45AirFp8
        case glm52
        case deepseekV41Flash
        case deepseekV41Flash1214
        case qwen435BA3b
        case nemotron35SuperVlNvfp4
        case gemini25FlashPreview092025
        case gemini25FlashLitePreview092025
        case gemini25FlashPreview0520
        case gemini25FlashPreview0417
        case gemini25FlashLitePreview0617
        case gemini20FlashLite001
        case gemini20Flash001
        case gemini15Flash002
        case gemini15Flash001
        case gemini15Pro002
        case gemini15Pro001
        case claudeSonnet420250514
        case claudeSonnet4520250929
        case claudeHaiku4520251001
        case claude37Sonnet20250219
        case claude35Sonnet20240620
        case claude35SonnetV220241022
        case claude3Haiku20240307
        case gpt520250807
        case gpt5120251113
        case gpt5220251211
        case gpt5420260305
        case gpt54Mini20260317
        case gpt54Nano20260317
        case gpt5520260423
        case gpt5Mini20250807
        case gpt5Nano20250807
        case gpt4120250414
        case gpt41Mini20250414
        case gpt41Nano20250414
        case gpt4OMini20240718
        case gpt4O20241120
        case gpt4O20240806
        case gpt4O20240513
        case gpt40613
        case gpt40314
        case gpt4Turbo20240409
        case gpt35Turbo0125
        case gpt35Turbo1106
        case wattTool8B
        case wattTool70B
        case other(String)
    }
}
