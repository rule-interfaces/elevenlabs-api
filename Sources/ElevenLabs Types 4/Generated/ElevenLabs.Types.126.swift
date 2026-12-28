public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptSystemToolResultCommonModelOutput: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var toolName: String
        public var resultValue: String
        public var isError: Bool
        public var toolHasBeenCalled: Bool
        public let type: ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.TypeValue
        public var toolId: String?
        public var isBlocked: Bool?
        public var toolLatencySecs: Double?
        public var errorType: String?
        public var rawErrorMessage: String?
        public var dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]?
        public var result: ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.Result?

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
            result: ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.Result? = nil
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
            self.result = result
            self.type = .system
        }

        private init(
            requestId: String,
            toolName: String,
            resultValue: String,
            isError: Bool,
            toolHasBeenCalled: Bool,
            type: ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.TypeValue,
            toolId: String?,
            isBlocked: Bool?,
            toolLatencySecs: Double?,
            errorType: String?,
            rawErrorMessage: String?,
            dynamicVariableUpdates: [ElevenLabs.DynamicVariableUpdateCommonModel]?,
            result: ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.Result?
        ) {
            self.requestId = requestId
            self.toolName = toolName
            self.resultValue = resultValue
            self.isError = isError
            self.toolHasBeenCalled = toolHasBeenCalled
            self.type = type
            self.toolId = toolId
            self.isBlocked = isBlocked
            self.toolLatencySecs = toolLatencySecs
            self.errorType = errorType
            self.rawErrorMessage = rawErrorMessage
            self.dynamicVariableUpdates = dynamicVariableUpdates
            self.result = result
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput.Result {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result_type"] == .string("transfer_to_agent_success") && json["status"] == .string("success") {
                    return .transferToAgentToolResultSuccessModelOutput(try ElevenLabs.TransferToAgentToolResultSuccessModelOutput.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("transfer_to_number_twilio_success") && json["status"] == .string("success") {
                    return .transferToNumberResultTwilioSuccessModel(try ElevenLabs.TransferToNumberResultTwilioSuccessModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("update_state_success") && json["status"] == .string("success") {
                    return .updateStateToolSuccessModelOutput(try ElevenLabs.UpdateStateToolSuccessModelOutput.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("update_state_error") && json["status"] == .string("error") {
                    return .updateStateToolErrorModelOutput(try ElevenLabs.UpdateStateToolErrorModelOutput.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("transfer_to_agent_error") && json["status"] == .string("error") {
                    return .transferToAgentToolResultErrorModel(try ElevenLabs.TransferToAgentToolResultErrorModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("start_procedure_success") && json["status"] == .string("success") {
                    return .startProcedureToolResultSuccessModel(try ElevenLabs.StartProcedureToolResultSuccessModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("end_procedure_success") && json["status"] == .string("success") {
                    return .endProcedureToolResultSuccessModel(try ElevenLabs.EndProcedureToolResultSuccessModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("transfer_to_number_sip_success") && json["status"] == .string("success") {
                    return .transferToNumberResultSipSuccessModel(try ElevenLabs.TransferToNumberResultSipSuccessModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("transfer_to_number_exotel_success") && json["status"] == .string("success") {
                    return .transferToNumberResultExotelSuccessModel(try ElevenLabs.TransferToNumberResultExotelSuccessModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("transfer_to_number_error") && json["status"] == .string("error") {
                    return .transferToNumberResultErrorModel(try ElevenLabs.TransferToNumberResultErrorModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("play_dtmf_success") && json["status"] == .string("success") {
                    return .playDtmfResultSuccessModel(try ElevenLabs.PlayDTMFResultSuccessModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("play_dtmf_error") && json["status"] == .string("error") {
                    return .playDtmfResultErrorModel(try ElevenLabs.PlayDTMFResultErrorModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("end_call_success") && json["status"] == .string("success") {
                    return .endCallToolResultModel(try ElevenLabs.EndCallToolResultModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("language_detection_success") && json["status"] == .string("success") {
                    return .languageDetectionToolResultModel(try ElevenLabs.LanguageDetectionToolResultModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("transfer_to_number_amazon_connect_success") && json["status"] == .string("success") {
                    return .transferToNumberResultAmazonConnectSuccessModel(try ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("skip_turn_success") && json["status"] == .string("success") {
                    return .skipTurnToolResponseModel(try ElevenLabs.SkipTurnToolResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("voicemail_detection_success") && json["status"] == .string("success") {
                    return .voiceMailDetectionResultSuccessModel(try ElevenLabs.VoiceMailDetectionResultSuccessModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("testing_tool_result") && json["status"] == .string("success") {
                    return .testToolResultModel(try ElevenLabs.TestToolResultModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("start_procedure_error") {
                    return .startProcedureToolResultErrorModel(try ElevenLabs.StartProcedureToolResultErrorModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("end_procedure_error") {
                    return .endProcedureToolResultErrorModel(try ElevenLabs.EndProcedureToolResultErrorModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("knowledge_base_rag_success") {
                    return .knowledgeBaseRagToolResultModel(try ElevenLabs.KnowledgeBaseRagToolResultModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("knowledge_base_success") {
                    return .knowledgeBaseToolResultModel(try ElevenLabs.KnowledgeBaseToolResultModel.coder.parse(json: json))
                }
                if json.isObject && json["result_type"] == .string("dummy") { return .dummyToolResultModel(try ElevenLabs.DummyToolResultModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .endCallToolResultModel(let value): try ElevenLabs.EndCallToolResultModel.coder.json(value)
                case .languageDetectionToolResultModel(let value): try ElevenLabs.LanguageDetectionToolResultModel.coder.json(value)
                case .transferToAgentToolResultSuccessModelOutput(let value): try ElevenLabs.TransferToAgentToolResultSuccessModelOutput.coder.json(value)
                case .transferToAgentToolResultErrorModel(let value): try ElevenLabs.TransferToAgentToolResultErrorModel.coder.json(value)
                case .transferToNumberResultTwilioSuccessModel(let value): try ElevenLabs.TransferToNumberResultTwilioSuccessModel.coder.json(value)
                case .transferToNumberResultSipSuccessModel(let value): try ElevenLabs.TransferToNumberResultSipSuccessModel.coder.json(value)
                case .transferToNumberResultExotelSuccessModel(let value): try ElevenLabs.TransferToNumberResultExotelSuccessModel.coder.json(value)
                case .transferToNumberResultAmazonConnectSuccessModel(let value): try ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.coder.json(value)
                case .transferToNumberResultErrorModel(let value): try ElevenLabs.TransferToNumberResultErrorModel.coder.json(value)
                case .skipTurnToolResponseModel(let value): try ElevenLabs.SkipTurnToolResponseModel.coder.json(value)
                case .playDtmfResultSuccessModel(let value): try ElevenLabs.PlayDTMFResultSuccessModel.coder.json(value)
                case .playDtmfResultErrorModel(let value): try ElevenLabs.PlayDTMFResultErrorModel.coder.json(value)
                case .voiceMailDetectionResultSuccessModel(let value): try ElevenLabs.VoiceMailDetectionResultSuccessModel.coder.json(value)
                case .testToolResultModel(let value): try ElevenLabs.TestToolResultModel.coder.json(value)
                case .updateStateToolSuccessModelOutput(let value): try ElevenLabs.UpdateStateToolSuccessModelOutput.coder.json(value)
                case .updateStateToolErrorModelOutput(let value): try ElevenLabs.UpdateStateToolErrorModelOutput.coder.json(value)
                case .knowledgeBaseRagToolResultModel(let value): try ElevenLabs.KnowledgeBaseRagToolResultModel.coder.json(value)
                case .knowledgeBaseToolResultModel(let value): try ElevenLabs.KnowledgeBaseToolResultModel.coder.json(value)
                case .startProcedureToolResultSuccessModel(let value): try ElevenLabs.StartProcedureToolResultSuccessModel.coder.json(value)
                case .startProcedureToolResultErrorModel(let value): try ElevenLabs.StartProcedureToolResultErrorModel.coder.json(value)
                case .endProcedureToolResultSuccessModel(let value): try ElevenLabs.EndProcedureToolResultSuccessModel.coder.json(value)
                case .endProcedureToolResultErrorModel(let value): try ElevenLabs.EndProcedureToolResultErrorModel.coder.json(value)
                case .dummyToolResultModel(let value): try ElevenLabs.DummyToolResultModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension ElevenLabs.ConversationHistoryTranscriptSystemToolResultCommonModelOutput {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case endCallToolResultModel(ElevenLabs.EndCallToolResultModel)
        indirect case languageDetectionToolResultModel(ElevenLabs.LanguageDetectionToolResultModel)
        indirect case transferToAgentToolResultSuccessModelOutput(ElevenLabs.TransferToAgentToolResultSuccessModelOutput)
        indirect case transferToAgentToolResultErrorModel(ElevenLabs.TransferToAgentToolResultErrorModel)
        indirect case transferToNumberResultTwilioSuccessModel(ElevenLabs.TransferToNumberResultTwilioSuccessModel)
        indirect case transferToNumberResultSipSuccessModel(ElevenLabs.TransferToNumberResultSipSuccessModel)
        indirect case transferToNumberResultExotelSuccessModel(ElevenLabs.TransferToNumberResultExotelSuccessModel)
        indirect case transferToNumberResultAmazonConnectSuccessModel(ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel)
        indirect case transferToNumberResultErrorModel(ElevenLabs.TransferToNumberResultErrorModel)
        indirect case skipTurnToolResponseModel(ElevenLabs.SkipTurnToolResponseModel)
        indirect case playDtmfResultSuccessModel(ElevenLabs.PlayDTMFResultSuccessModel)
        indirect case playDtmfResultErrorModel(ElevenLabs.PlayDTMFResultErrorModel)
        indirect case voiceMailDetectionResultSuccessModel(ElevenLabs.VoiceMailDetectionResultSuccessModel)
        indirect case testToolResultModel(ElevenLabs.TestToolResultModel)
        indirect case updateStateToolSuccessModelOutput(ElevenLabs.UpdateStateToolSuccessModelOutput)
        indirect case updateStateToolErrorModelOutput(ElevenLabs.UpdateStateToolErrorModelOutput)
        indirect case knowledgeBaseRagToolResultModel(ElevenLabs.KnowledgeBaseRagToolResultModel)
        indirect case knowledgeBaseToolResultModel(ElevenLabs.KnowledgeBaseToolResultModel)
        indirect case startProcedureToolResultSuccessModel(ElevenLabs.StartProcedureToolResultSuccessModel)
        indirect case startProcedureToolResultErrorModel(ElevenLabs.StartProcedureToolResultErrorModel)
        indirect case endProcedureToolResultSuccessModel(ElevenLabs.EndProcedureToolResultSuccessModel)
        indirect case endProcedureToolResultErrorModel(ElevenLabs.EndProcedureToolResultErrorModel)
        indirect case dummyToolResultModel(ElevenLabs.DummyToolResultModel)
        case other(JSON)
    }
}
