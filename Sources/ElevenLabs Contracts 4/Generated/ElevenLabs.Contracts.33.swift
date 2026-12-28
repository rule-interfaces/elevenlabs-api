public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            var deliveries: ElevenLabsContracts4.V1.Workspace.Webhooks.Deliveries { get }
            func list(_ query: ElevenLabsContracts4.V1.Workspace.Webhooks.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceWebhookListResponseModel
            func create(_ request: ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceCreateWebhookResponseModel
            func update(webhookId: String, _ request: ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.PatchWorkspaceWebhookResponseModel
            func delete(webhookId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteWorkspaceWebhookResponseModel
            func test(webhookId: String, _ request: ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test) async throws(ElevenLabs.Failure) -> ElevenLabs.WebhookSendResultResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workspace/webhooks"
        HTTP.Query.form(ElevenLabsContracts4.V1.Workspace.Webhooks.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/webhooks"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/workspace/webhooks"
        \.webhookId
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/workspace/webhooks"
        \.webhookId
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/webhooks"
        \.webhookId
        "test"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeUsages: Bool?

        public init(includeUsages: Bool? = nil) {
            self.includeUsages = includeUsages
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var settings: ElevenLabs.WebhookHMACSettings

        public init(settings: ElevenLabs.WebhookHMACSettings) {
            self.settings = settings
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var isDisabled: Bool
        public var name: String
        public var retryEnabled: Bool?
        public var requestHeaders: [String: String]?
        public var events: [ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update.Events]?
        public var logRedactedFields: [String]?

        public init(
            isDisabled: Bool,
            name: String,
            retryEnabled: Bool? = nil,
            requestHeaders: [String: String]? = nil,
            events: [ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update.Events]? = nil,
            logRedactedFields: [String]? = nil
        ) {
            self.isDisabled = isDisabled
            self.name = name
            self.retryEnabled = retryEnabled
            self.requestHeaders = requestHeaders
            self.events = events
            self.logRedactedFields = logRedactedFields
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var webhookType: ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test.WebhookType

        public init(webhookType: ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test.WebhookType) {
            self.webhookType = webhookType
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice_library_removal_notice": .voiceLibraryRemovalNotice
            case "speech_to_text": .speechToText
            case "agent_qa": .agentQa
            case "flows": .flows
            case "support_ticket": .supportTicket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voiceLibraryRemovalNotice: "voice_library_removal_notice"
        case .speechToText: "speech_to_text"
        case .agentQa: "agent_qa"
        case .flows: "flows"
        case .supportTicket: "support_ticket"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Update {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voiceLibraryRemovalNotice
        case speechToText
        case agentQa
        case flows
        case supportTicket
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test.WebhookType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "project_conversion_status": .projectConversionStatus
            case "chapter_conversion_status": .chapterConversionStatus
            case "post_call_transcription": .postCallTranscription
            case "post_call_transcription_otel": .postCallTranscriptionOtel
            case "post_call_audio": .postCallAudio
            case "post_call_unredacted_transcription": .postCallUnredactedTranscription
            case "post_call_unredacted_transcription_otel": .postCallUnredactedTranscriptionOtel
            case "post_call_unredacted_audio": .postCallUnredactedAudio
            case "post_call_analysis": .postCallAnalysis
            case "call_initiation_failure": .callInitiationFailure
            case "conversation_initiation_client_data": .conversationInitiationClientData
            case "answering_machine_detection": .answeringMachineDetection
            case "voice_removal_notice": .voiceRemovalNotice
            case "voice_removal_notice_withdrawn": .voiceRemovalNoticeWithdrawn
            case "voice_removed": .voiceRemoved
            case "speech_to_text_transcription": .speechToTextTranscription
            case "webhook_error": .webhookError
            case "speech_to_text_batch": .speechToTextBatch
            case "agent_qa_evaluation_completed": .agentQaEvaluationCompleted
            case "convai_alerting_notification": .convaiAlertingNotification
            case "flows_generation": .flowsGeneration
            case "flows_template_run": .flowsTemplateRun
            case "dubbing_project_ready": .dubbingProjectReady
            case "dubbing_project_failed": .dubbingProjectFailed
            case "dubbing_language_completed": .dubbingLanguageCompleted
            case "dubbing_language_failed": .dubbingLanguageFailed
            case "support_ticket_message_added": .supportTicketMessageAdded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectConversionStatus: "project_conversion_status"
        case .chapterConversionStatus: "chapter_conversion_status"
        case .postCallTranscription: "post_call_transcription"
        case .postCallTranscriptionOtel: "post_call_transcription_otel"
        case .postCallAudio: "post_call_audio"
        case .postCallUnredactedTranscription: "post_call_unredacted_transcription"
        case .postCallUnredactedTranscriptionOtel: "post_call_unredacted_transcription_otel"
        case .postCallUnredactedAudio: "post_call_unredacted_audio"
        case .postCallAnalysis: "post_call_analysis"
        case .callInitiationFailure: "call_initiation_failure"
        case .conversationInitiationClientData: "conversation_initiation_client_data"
        case .answeringMachineDetection: "answering_machine_detection"
        case .voiceRemovalNotice: "voice_removal_notice"
        case .voiceRemovalNoticeWithdrawn: "voice_removal_notice_withdrawn"
        case .voiceRemoved: "voice_removed"
        case .speechToTextTranscription: "speech_to_text_transcription"
        case .webhookError: "webhook_error"
        case .speechToTextBatch: "speech_to_text_batch"
        case .agentQaEvaluationCompleted: "agent_qa_evaluation_completed"
        case .convaiAlertingNotification: "convai_alerting_notification"
        case .flowsGeneration: "flows_generation"
        case .flowsTemplateRun: "flows_template_run"
        case .dubbingProjectReady: "dubbing_project_ready"
        case .dubbingProjectFailed: "dubbing_project_failed"
        case .dubbingLanguageCompleted: "dubbing_language_completed"
        case .dubbingLanguageFailed: "dubbing_language_failed"
        case .supportTicketMessageAdded: "support_ticket_message_added"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Request.Test {
    public enum WebhookType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectConversionStatus
        case chapterConversionStatus
        case postCallTranscription
        case postCallTranscriptionOtel
        case postCallAudio
        case postCallUnredactedTranscription
        case postCallUnredactedTranscriptionOtel
        case postCallUnredactedAudio
        case postCallAnalysis
        case callInitiationFailure
        case conversationInitiationClientData
        case answeringMachineDetection
        case voiceRemovalNotice
        case voiceRemovalNoticeWithdrawn
        case voiceRemoved
        case speechToTextTranscription
        case webhookError
        case speechToTextBatch
        case agentQaEvaluationCompleted
        case convaiAlertingNotification
        case flowsGeneration
        case flowsTemplateRun
        case dubbingProjectReady
        case dubbingProjectFailed
        case dubbingLanguageCompleted
        case dubbingLanguageFailed
        case supportTicketMessageAdded
        case other(String)
    }
}
