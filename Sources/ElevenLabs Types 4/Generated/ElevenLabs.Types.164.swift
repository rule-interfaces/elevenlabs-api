import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToAgentToolResultSuccessModelOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToAgentToolResultSuccessModelOutput.ResultType.transferToAgentSuccess)
        public let resultType: ElevenLabs.TransferToAgentToolResultSuccessModelOutput.ResultType
        @Absent(ElevenLabs.TransferToAgentToolResultSuccessModelOutput.Status.success)
        public let status: ElevenLabs.TransferToAgentToolResultSuccessModelOutput.Status
        public var fromAgent: String
        public var toAgent: String
        public var condition: String
        public var toNode: String?
        public var delayMs: Int64?
        public var transferMessage: String?
        public var enableTransferredAgentFirstMessage: Bool?
        public var branchInfo: ElevenLabs.TransferToAgentToolResultSuccessModelOutput.BranchInfo?
        public var preserveClientTtsOverrides: Bool?
        public var preserveVoiceSettings: Bool?

        public init(
            fromAgent: String,
            toAgent: String,
            condition: String,
            toNode: String? = nil,
            delayMs: Int64? = nil,
            transferMessage: String? = nil,
            enableTransferredAgentFirstMessage: Bool? = nil,
            branchInfo: ElevenLabs.TransferToAgentToolResultSuccessModelOutput.BranchInfo? = nil,
            preserveClientTtsOverrides: Bool? = nil,
            preserveVoiceSettings: Bool? = nil
        ) {
            self.fromAgent = fromAgent
            self.toAgent = toAgent
            self.condition = condition
            self.toNode = toNode
            self.delayMs = delayMs
            self.transferMessage = transferMessage
            self.enableTransferredAgentFirstMessage = enableTransferredAgentFirstMessage
            self.branchInfo = branchInfo
            self.preserveClientTtsOverrides = preserveClientTtsOverrides
            self.preserveVoiceSettings = preserveVoiceSettings
            self.resultType = .transferToAgentSuccess
            self.status = .success
        }

        private init(
            resultType: ElevenLabs.TransferToAgentToolResultSuccessModelOutput.ResultType,
            status: ElevenLabs.TransferToAgentToolResultSuccessModelOutput.Status,
            fromAgent: String,
            toAgent: String,
            condition: String,
            toNode: String?,
            delayMs: Int64?,
            transferMessage: String?,
            enableTransferredAgentFirstMessage: Bool?,
            branchInfo: ElevenLabs.TransferToAgentToolResultSuccessModelOutput.BranchInfo?,
            preserveClientTtsOverrides: Bool?,
            preserveVoiceSettings: Bool?
        ) {
            self.resultType = resultType
            self.status = status
            self.fromAgent = fromAgent
            self.toAgent = toAgent
            self.condition = condition
            self.toNode = toNode
            self.delayMs = delayMs
            self.transferMessage = transferMessage
            self.enableTransferredAgentFirstMessage = enableTransferredAgentFirstMessage
            self.branchInfo = branchInfo
            self.preserveClientTtsOverrides = preserveClientTtsOverrides
            self.preserveVoiceSettings = preserveVoiceSettings
        }
    }
}

extension ElevenLabs.TransferToAgentToolResultSuccessModelOutput.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToAgentToolResultSuccessModelOutput.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToAgentToolResultSuccessModelOutput.BranchInfo {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["branch_reason"] == .string("traffic_split") { return .transferBranchInfoTrafficSplit(try ElevenLabs.TransferBranchInfoTrafficSplit.coder.parse(json: json)) }
                if json.isObject && json["branch_reason"] == .string("configured") { return .transferBranchInfoConfigured(try ElevenLabs.TransferBranchInfoConfigured.coder.parse(json: json)) }
                if json.isObject && json["branch_reason"] == .string("defaulting_to_main") {
                    return .transferBranchInfoDefaultingToMain(try ElevenLabs.TransferBranchInfoDefaultingToMain.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .transferBranchInfoConfigured(let value): try ElevenLabs.TransferBranchInfoConfigured.coder.json(value)
                case .transferBranchInfoTrafficSplit(let value): try ElevenLabs.TransferBranchInfoTrafficSplit.coder.json(value)
                case .transferBranchInfoDefaultingToMain(let value): try ElevenLabs.TransferBranchInfoDefaultingToMain.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TransferToAgentToolResultSuccessModelOutput {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToAgentSuccess = "transfer_to_agent_success"
    }
}

extension ElevenLabs.TransferToAgentToolResultSuccessModelOutput {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}

extension ElevenLabs.TransferToAgentToolResultSuccessModelOutput {
    public enum BranchInfo: Hashable, Sendable, JSON.Coded {
        indirect case transferBranchInfoConfigured(ElevenLabs.TransferBranchInfoConfigured)
        indirect case transferBranchInfoTrafficSplit(ElevenLabs.TransferBranchInfoTrafficSplit)
        indirect case transferBranchInfoDefaultingToMain(ElevenLabs.TransferBranchInfoDefaultingToMain)
        case other(JSON)
    }
}
