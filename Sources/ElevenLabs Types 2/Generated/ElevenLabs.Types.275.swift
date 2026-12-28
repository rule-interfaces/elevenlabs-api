import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToNumberResultErrorModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToNumberResultErrorModel.ResultType.transferToNumberError)
        public let resultType: ElevenLabs.TransferToNumberResultErrorModel.ResultType
        @Absent(ElevenLabs.TransferToNumberResultErrorModel.Status.error)
        public let status: ElevenLabs.TransferToNumberResultErrorModel.Status
        public var error: String
        public var details: String?
        public var conferenceTransferSipCallId: String?

        public init(error: String, details: String? = nil, conferenceTransferSipCallId: String? = nil) {
            self.error = error
            self.details = details
            self.conferenceTransferSipCallId = conferenceTransferSipCallId
            self.resultType = .transferToNumberError
            self.status = .error
        }

        private init(
            resultType: ElevenLabs.TransferToNumberResultErrorModel.ResultType,
            status: ElevenLabs.TransferToNumberResultErrorModel.Status,
            error: String,
            details: String?,
            conferenceTransferSipCallId: String?
        ) {
            self.resultType = resultType
            self.status = status
            self.error = error
            self.details = details
            self.conferenceTransferSipCallId = conferenceTransferSipCallId
        }
    }
}

extension ElevenLabs.TransferToNumberResultErrorModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultErrorModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultErrorModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToNumberError = "transfer_to_number_error"
    }
}

extension ElevenLabs.TransferToNumberResultErrorModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
