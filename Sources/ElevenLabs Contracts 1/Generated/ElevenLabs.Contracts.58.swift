public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TextSearch: TextSearch.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.MessagesSearchResponse
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversations/messages/text-search"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var textQuery: String
        public var agentId: String?
        public var visitedAgentIds: [String]?
        public var visitedAgentBranchIds: [String]?
        public var triggeredProcedureIds: [String]?
        public var callSuccessful: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.CallSuccessful?
        public var callStartBeforeUnix: Int64?
        public var callStartAfterUnix: Int64?
        public var callDurationMinSecs: Int64?
        public var callDurationMaxSecs: Int64?
        public var ratingMax: Int64?
        public var ratingMin: Int64?
        public var hasFeedbackComment: Bool?
        public var userId: String?
        public var evaluationParams: [String]?
        public var dataCollectionParams: [String]?
        public var dynamicVariableParams: [String]?
        public var toolNames: [String]?
        public var toolNamesSuccessful: [String]?
        public var toolNamesErrored: [String]?
        public var toolIds: [String]?
        public var toolIdsSuccessful: [String]?
        public var toolIdsErrored: [String]?
        public var includeInvalidToolCalls: Bool?
        public var mainLanguages: [String]?
        public var phoneNumberIds: [String]?
        public var whatsappPhoneNumberIds: [String]?
        public var excludeStatuses: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ExcludeStatuses]?
        public var terminationReasons: [String]?
        public var pageSize: Int64?
        public var summaryMode: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SummaryMode?
        public var conversationInitiationSource: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationInitiationSource?
        public var textOnly: Bool?
        public var conversationProductType: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationProductType?
        public var branchId: String?
        public var versionId: String?
        public var topicIds: [String]?
        public var sortBy: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SortBy?
        public var cursor: String?

        public init(
            textQuery: String,
            agentId: String? = nil,
            visitedAgentIds: [String]? = nil,
            visitedAgentBranchIds: [String]? = nil,
            triggeredProcedureIds: [String]? = nil,
            callSuccessful: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.CallSuccessful? = nil,
            callStartBeforeUnix: Int64? = nil,
            callStartAfterUnix: Int64? = nil,
            callDurationMinSecs: Int64? = nil,
            callDurationMaxSecs: Int64? = nil,
            ratingMax: Int64? = nil,
            ratingMin: Int64? = nil,
            hasFeedbackComment: Bool? = nil,
            userId: String? = nil,
            evaluationParams: [String]? = nil,
            dataCollectionParams: [String]? = nil,
            dynamicVariableParams: [String]? = nil,
            toolNames: [String]? = nil,
            toolNamesSuccessful: [String]? = nil,
            toolNamesErrored: [String]? = nil,
            toolIds: [String]? = nil,
            toolIdsSuccessful: [String]? = nil,
            toolIdsErrored: [String]? = nil,
            includeInvalidToolCalls: Bool? = nil,
            mainLanguages: [String]? = nil,
            phoneNumberIds: [String]? = nil,
            whatsappPhoneNumberIds: [String]? = nil,
            excludeStatuses: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ExcludeStatuses]? = nil,
            terminationReasons: [String]? = nil,
            pageSize: Int64? = nil,
            summaryMode: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SummaryMode? = nil,
            conversationInitiationSource: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationInitiationSource? = nil,
            textOnly: Bool? = nil,
            conversationProductType: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationProductType? = nil,
            branchId: String? = nil,
            versionId: String? = nil,
            topicIds: [String]? = nil,
            sortBy: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SortBy? = nil,
            cursor: String? = nil
        ) {
            self.textQuery = textQuery
            self.agentId = agentId
            self.visitedAgentIds = visitedAgentIds
            self.visitedAgentBranchIds = visitedAgentBranchIds
            self.triggeredProcedureIds = triggeredProcedureIds
            self.callSuccessful = callSuccessful
            self.callStartBeforeUnix = callStartBeforeUnix
            self.callStartAfterUnix = callStartAfterUnix
            self.callDurationMinSecs = callDurationMinSecs
            self.callDurationMaxSecs = callDurationMaxSecs
            self.ratingMax = ratingMax
            self.ratingMin = ratingMin
            self.hasFeedbackComment = hasFeedbackComment
            self.userId = userId
            self.evaluationParams = evaluationParams
            self.dataCollectionParams = dataCollectionParams
            self.dynamicVariableParams = dynamicVariableParams
            self.toolNames = toolNames
            self.toolNamesSuccessful = toolNamesSuccessful
            self.toolNamesErrored = toolNamesErrored
            self.toolIds = toolIds
            self.toolIdsSuccessful = toolIdsSuccessful
            self.toolIdsErrored = toolIdsErrored
            self.includeInvalidToolCalls = includeInvalidToolCalls
            self.mainLanguages = mainLanguages
            self.phoneNumberIds = phoneNumberIds
            self.whatsappPhoneNumberIds = whatsappPhoneNumberIds
            self.excludeStatuses = excludeStatuses
            self.terminationReasons = terminationReasons
            self.pageSize = pageSize
            self.summaryMode = summaryMode
            self.conversationInitiationSource = conversationInitiationSource
            self.textOnly = textOnly
            self.conversationProductType = conversationProductType
            self.branchId = branchId
            self.versionId = versionId
            self.topicIds = topicIds
            self.sortBy = sortBy
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.CallSuccessful {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ExcludeStatuses {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SummaryMode {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationInitiationSource {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationProductType {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery {
    public enum CallSuccessful: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failure
        case unknown
        case error
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery {
    public enum ExcludeStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initiated
        case inProgress = "in-progress"
        case processing
        case done
        case failed
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery {
    public enum SummaryMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclude
        case include
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery {
    public enum ConversationInitiationSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unknown
        case androidSdk = "android_sdk"
        case nodeJsSdk = "node_js_sdk"
        case reactNativeSdk = "react_native_sdk"
        case reactSdk = "react_sdk"
        case jsSdk = "js_sdk"
        case pythonSdk = "python_sdk"
        case dotnetSdk = "dotnet_sdk"
        case goSdk = "go_sdk"
        case javaSdk = "java_sdk"
        case phpSdk = "php_sdk"
        case rubySdk = "ruby_sdk"
        case rustSdk = "rust_sdk"
        case widget
        case sipTrunk = "sip_trunk"
        case twilio
        case exotel
        case genesys
        case avaya
        case audiocodes
        case swiftSdk = "swift_sdk"
        case whatsapp
        case twilioSms = "twilio_sms"
        case flutterSdk = "flutter_sdk"
        case unitySdk = "unity_sdk"
        case zendeskIntegration = "zendesk_integration"
        case slackIntegration = "slack_integration"
        case telegramIntegration = "telegram_integration"
        case intercomIntegration = "intercom_integration"
        case freshdeskIntegration = "freshdesk_integration"
        case plainIntegration = "plain_integration"
        case salesforceIntegration = "salesforce_integration"
        case templatePreview = "template_preview"
        case genesysBotConnector = "genesys_bot_connector"
        case subagentTool = "subagent_tool"
        case agentMessagesApi = "agent_messages_api"
        case websocketApi = "websocket_api"
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery {
    public enum ConversationProductType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agents
        case speechEngine = "speech_engine"
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case searchScore = "search_score"
        case createdAt = "created_at"
    }
}
