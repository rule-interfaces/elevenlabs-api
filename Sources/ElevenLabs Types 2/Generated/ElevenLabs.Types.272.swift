import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToNumberResultSipSuccessModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToNumberResultSipSuccessModel.ResultType.transferToNumberSipSuccess)
        public let resultType: ElevenLabs.TransferToNumberResultSipSuccessModel.ResultType
        @Absent(ElevenLabs.TransferToNumberResultSipSuccessModel.Status.success)
        public let status: ElevenLabs.TransferToNumberResultSipSuccessModel.Status
        public var transferNumber: String
        public var reason: String?
        public var note: String?
        public var conferenceTransferSipCallId: String?

        public init(transferNumber: String, reason: String? = nil, note: String? = nil, conferenceTransferSipCallId: String? = nil) {
            self.transferNumber = transferNumber
            self.reason = reason
            self.note = note
            self.conferenceTransferSipCallId = conferenceTransferSipCallId
            self.resultType = .transferToNumberSipSuccess
            self.status = .success
        }

        private init(
            resultType: ElevenLabs.TransferToNumberResultSipSuccessModel.ResultType,
            status: ElevenLabs.TransferToNumberResultSipSuccessModel.Status,
            transferNumber: String,
            reason: String?,
            note: String?,
            conferenceTransferSipCallId: String?
        ) {
            self.resultType = resultType
            self.status = status
            self.transferNumber = transferNumber
            self.reason = reason
            self.note = note
            self.conferenceTransferSipCallId = conferenceTransferSipCallId
        }
    }
}

extension ElevenLabs.TransferToNumberResultSipSuccessModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultSipSuccessModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultSipSuccessModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToNumberSipSuccess = "transfer_to_number_sip_success"
    }
}

extension ElevenLabs.TransferToNumberResultSipSuccessModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
