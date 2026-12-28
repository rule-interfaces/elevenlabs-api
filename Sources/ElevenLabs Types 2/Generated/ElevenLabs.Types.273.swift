import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToNumberResultExotelSuccessModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToNumberResultExotelSuccessModel.ResultType.transferToNumberExotelSuccess)
        public let resultType: ElevenLabs.TransferToNumberResultExotelSuccessModel.ResultType
        @Absent(ElevenLabs.TransferToNumberResultExotelSuccessModel.Status.success)
        public let status: ElevenLabs.TransferToNumberResultExotelSuccessModel.Status
        public var transferNumber: String
        public var reason: String?
        public var agentMessage: String?
        public var note: String?

        public init(transferNumber: String, reason: String? = nil, agentMessage: String? = nil, note: String? = nil) {
            self.transferNumber = transferNumber
            self.reason = reason
            self.agentMessage = agentMessage
            self.note = note
            self.resultType = .transferToNumberExotelSuccess
            self.status = .success
        }

        private init(
            resultType: ElevenLabs.TransferToNumberResultExotelSuccessModel.ResultType,
            status: ElevenLabs.TransferToNumberResultExotelSuccessModel.Status,
            transferNumber: String,
            reason: String?,
            agentMessage: String?,
            note: String?
        ) {
            self.resultType = resultType
            self.status = status
            self.transferNumber = transferNumber
            self.reason = reason
            self.agentMessage = agentMessage
            self.note = note
        }
    }
}

extension ElevenLabs.TransferToNumberResultExotelSuccessModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultExotelSuccessModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultExotelSuccessModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToNumberExotelSuccess = "transfer_to_number_exotel_success"
    }
}

extension ElevenLabs.TransferToNumberResultExotelSuccessModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
