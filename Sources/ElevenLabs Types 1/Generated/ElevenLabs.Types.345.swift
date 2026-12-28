import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrderByConfirmationNumberParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetOrderByConfirmationNumberParams.SmbToolType.getOrderByConfirmationNumber)
        public let smbToolType: ElevenLabs.GetOrderByConfirmationNumberParams.SmbToolType

        public init() {
            self.smbToolType = .getOrderByConfirmationNumber
        }

        private init(smbToolType: ElevenLabs.GetOrderByConfirmationNumberParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.GetOrderByConfirmationNumberParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetOrderByConfirmationNumberParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getOrderByConfirmationNumber = "get_order_by_confirmation_number"
    }
}
