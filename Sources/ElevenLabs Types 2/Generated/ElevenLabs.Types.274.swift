import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToNumberResultAmazonConnectSuccessModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.ResultType.transferToNumberAmazonConnectSuccess)
        public let resultType: ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.ResultType
        @Absent(ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.Status.success)
        public let status: ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.Status
        public var reason: String?
        public var clientMessage: String?
        public var note: String?

        public init(reason: String? = nil, clientMessage: String? = nil, note: String? = nil) {
            self.reason = reason
            self.clientMessage = clientMessage
            self.note = note
            self.resultType = .transferToNumberAmazonConnectSuccess
            self.status = .success
        }

        private init(
            resultType: ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.ResultType,
            status: ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.Status,
            reason: String?,
            clientMessage: String?,
            note: String?
        ) {
            self.resultType = resultType
            self.status = status
            self.reason = reason
            self.clientMessage = clientMessage
            self.note = note
        }
    }
}

extension ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToNumberAmazonConnectSuccess = "transfer_to_number_amazon_connect_success"
    }
}

extension ElevenLabs.TransferToNumberResultAmazonConnectSuccessModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
