import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var resolve: ElevenLabsContracts1.V1.Convai.Conversations.Resolve { get }
            var summary: ElevenLabsContracts1.V1.Convai.Conversations.Summary { get }
            var sipMessages: ElevenLabsContracts1.V1.Convai.Conversations.SipMessages { get }
            var audio: ElevenLabsContracts1.V1.Convai.Conversations.Audio { get }
            var files: ElevenLabsContracts1.V1.Convai.Conversations.Files { get }
            var messages: ElevenLabsContracts1.V1.Convai.Conversations.Messages { get }
            var tags: ElevenLabsContracts1.V1.Convai.Conversations.Tags { get }
            var turns: ElevenLabsContracts1.V1.Convai.Conversations.Turns { get }
            var analysis: ElevenLabsContracts1.V1.Convai.Conversations.Analysis { get }
            func list(_ query: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationsPageResponseModel
            func create(_ request: ElevenLabsContracts1.V1.Convai.Conversations.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentConversationResponse
            func get(conversationId: String, _ query: ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationResponseModel
            func delete(conversationId: String) async throws(ElevenLabs.Failure) -> JSON
            func feedback(conversationId: String, _ request: ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback) async throws(ElevenLabs.Failure) -> JSON
            func stop(
                conversationId: String,
                _ request: ElevenLabs.StopConversationTurnRequest
            ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts1.V1.Convai.Conversations.Reply.StopHeaders, ElevenLabs.ConversationTurn>
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversations"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/conversations"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Conversations.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/conversations/resolve")
        "v1/convai/conversations"
        \.conversationId
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/conversations"
        \.conversationId
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Feedback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/conversations"
        \.conversationId
        "feedback"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/conversations"
        \.conversationId
        "stop"
        HTTP.Body.json(ElevenLabs.StopConversationTurnRequest.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, ElevenLabsContracts1.V1.Convai.Conversations.Reply.StopHeaders>, HTTP.Reply.JSON<ElevenLabs.ConversationTurn.Codec>>,
            ElevenLabs.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(ElevenLabsContracts1.V1.Convai.Conversations.Reply.StopHeaders.self), HTTP.Reply.JSON(ElevenLabs.ConversationTurn.coder)),
            or: ElevenLabs.Failure.refusal
        )
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var agentId: String?
        public var visitedAgentIds: [String]?
        public var visitedAgentBranchIds: [String]?
        public var triggeredProcedureIds: [String]?
        public var callSuccessful: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.CallSuccessful?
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
        public var dataCollectionFilter: String?
        public var dynamicVariableFilter: String?
        public var dataCollectionIds: [String]?
        public var evaluationCriteriaIds: [String]?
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
        public var pageSize: Int64?
        public var summaryMode: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SummaryMode?
        public var search: String?
        public var conversationInitiationSource: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationInitiationSource?
        public var textOnly: Bool?
        public var conversationProductType: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationProductType?
        public var branchId: String?
        public var versionId: String?
        public var parentConversationId: String?
        public var topicIds: [String]?
        public var excludeStatuses: [ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ExcludeStatuses]?
        public var tagIds: [String]?
        public var workflowNodeEnteredId: String?
        public var terminationReasons: [String]?
        public var guardrailTypes: [ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.GuardrailTypes]?
        public var customGuardrailNames: [String]?
        public var sortDirection: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SortDirection?

        public init(
            cursor: String? = nil,
            agentId: String? = nil,
            visitedAgentIds: [String]? = nil,
            visitedAgentBranchIds: [String]? = nil,
            triggeredProcedureIds: [String]? = nil,
            callSuccessful: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.CallSuccessful? = nil,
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
            dataCollectionFilter: String? = nil,
            dynamicVariableFilter: String? = nil,
            dataCollectionIds: [String]? = nil,
            evaluationCriteriaIds: [String]? = nil,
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
            pageSize: Int64? = nil,
            summaryMode: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SummaryMode? = nil,
            search: String? = nil,
            conversationInitiationSource: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationInitiationSource? = nil,
            textOnly: Bool? = nil,
            conversationProductType: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationProductType? = nil,
            branchId: String? = nil,
            versionId: String? = nil,
            parentConversationId: String? = nil,
            topicIds: [String]? = nil,
            excludeStatuses: [ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ExcludeStatuses]? = nil,
            tagIds: [String]? = nil,
            workflowNodeEnteredId: String? = nil,
            terminationReasons: [String]? = nil,
            guardrailTypes: [ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.GuardrailTypes]? = nil,
            customGuardrailNames: [String]? = nil,
            sortDirection: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SortDirection? = nil
        ) {
            self.cursor = cursor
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
            self.dataCollectionFilter = dataCollectionFilter
            self.dynamicVariableFilter = dynamicVariableFilter
            self.dataCollectionIds = dataCollectionIds
            self.evaluationCriteriaIds = evaluationCriteriaIds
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
            self.pageSize = pageSize
            self.summaryMode = summaryMode
            self.search = search
            self.conversationInitiationSource = conversationInitiationSource
            self.textOnly = textOnly
            self.conversationProductType = conversationProductType
            self.branchId = branchId
            self.versionId = versionId
            self.parentConversationId = parentConversationId
            self.topicIds = topicIds
            self.excludeStatuses = excludeStatuses
            self.tagIds = tagIds
            self.workflowNodeEnteredId = workflowNodeEnteredId
            self.terminationReasons = terminationReasons
            self.guardrailTypes = guardrailTypes
            self.customGuardrailNames = customGuardrailNames
            self.sortDirection = sortDirection
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agent: ElevenLabs.AgentMessagesPersistedAgent
        public var environment: String?
        public var userId: String?
        public var dynamicVariables: JSON?

        public init(agent: ElevenLabs.AgentMessagesPersistedAgent, environment: String? = nil, userId: String? = nil, dynamicVariables: JSON? = nil) {
            self.agent = agent
            self.environment = environment
            self.userId = userId
            self.dynamicVariables = dynamicVariables
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery.Format?

        public init(format: ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feedback: Hashable, Sendable, JSON.Coded {
        public var feedback: ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback.FeedbackValue?

        public init(feedback: ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback.FeedbackValue? = nil) {
            self.feedback = feedback
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations {
    public enum Reply {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Reply {
    public struct StopHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.CallSuccessful {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SummaryMode {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationInitiationSource {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationProductType {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ExcludeStatuses {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.GuardrailTypes {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery {
    public enum CallSuccessful: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failure
        case unknown
        case error
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery {
    public enum SummaryMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclude
        case include
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery {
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

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery {
    public enum ConversationProductType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agents
        case speechEngine = "speech_engine"
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery {
    public enum ExcludeStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initiated
        case inProgress = "in-progress"
        case processing
        case done
        case failed
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery {
    public enum GuardrailTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case custom
        case promptInjection = "prompt_injection"
        case selfHarmIntent = "self_harm_intent"
        case violenceGraphic = "violence_graphic"
        case sexual
        case violence
        case harassment
        case sexualMinors = "sexual_minors"
        case selfHarm = "self_harm"
        case selfHarmInstructions = "self_harm_instructions"
        case harassmentThreatening = "harassment_threatening"
        case hate
        case hateThreatening = "hate_threatening"
        case profanity
        case religionOrPolitics = "religion_or_politics"
        case medicalAndLegal = "medical_and_legal"
        case syntheticVoice = "synthetic_voice"
        case humanVoice = "human_voice"
        case guardrail
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case opentelemetry
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback.FeedbackValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "like": .like
            case "dislike": .dislike
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .like: "like"
        case .dislike: "dislike"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Request.Feedback {
    public enum FeedbackValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case like
        case dislike
        case other(String)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Reply.StopHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Reply.StopHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}
