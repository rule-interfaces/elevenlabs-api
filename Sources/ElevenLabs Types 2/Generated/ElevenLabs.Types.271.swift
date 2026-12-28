import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToNumberResultTwilioSuccessModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToNumberResultTwilioSuccessModel.ResultType.transferToNumberTwilioSuccess)
        public let resultType: ElevenLabs.TransferToNumberResultTwilioSuccessModel.ResultType
        @Absent(ElevenLabs.TransferToNumberResultTwilioSuccessModel.Status.success)
        public let status: ElevenLabs.TransferToNumberResultTwilioSuccessModel.Status
        public var transferNumber: String
        public var agentMessage: String
        public var conferenceName: String
        public var reason: String?
        public var clientMessage: String?
        public var postDialDigits: String?
        public var note: String?

        public init(transferNumber: String, agentMessage: String, conferenceName: String, reason: String? = nil, clientMessage: String? = nil, postDialDigits: String? = nil, note: String? = nil) {
            self.transferNumber = transferNumber
            self.agentMessage = agentMessage
            self.conferenceName = conferenceName
            self.reason = reason
            self.clientMessage = clientMessage
            self.postDialDigits = postDialDigits
            self.note = note
            self.resultType = .transferToNumberTwilioSuccess
            self.status = .success
        }

        private init(
            resultType: ElevenLabs.TransferToNumberResultTwilioSuccessModel.ResultType,
            status: ElevenLabs.TransferToNumberResultTwilioSuccessModel.Status,
            transferNumber: String,
            agentMessage: String,
            conferenceName: String,
            reason: String?,
            clientMessage: String?,
            postDialDigits: String?,
            note: String?
        ) {
            self.resultType = resultType
            self.status = status
            self.transferNumber = transferNumber
            self.agentMessage = agentMessage
            self.conferenceName = conferenceName
            self.reason = reason
            self.clientMessage = clientMessage
            self.postDialDigits = postDialDigits
            self.note = note
        }
    }
}

extension ElevenLabs.TransferToNumberResultTwilioSuccessModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultTwilioSuccessModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultTwilioSuccessModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToNumberTwilioSuccess = "transfer_to_number_twilio_success"
    }
}

extension ElevenLabs.TransferToNumberResultTwilioSuccessModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
