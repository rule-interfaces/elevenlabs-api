import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelOrderParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CancelOrderParams.SmbToolType.cancelOrder)
        public let smbToolType: ElevenLabs.CancelOrderParams.SmbToolType

        public init() {
            self.smbToolType = .cancelOrder
        }

        private init(smbToolType: ElevenLabs.CancelOrderParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CancelOrderParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CancelOrderParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancelOrder = "cancel_order"
    }
}
