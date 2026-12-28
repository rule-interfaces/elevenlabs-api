import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetClientOrdersParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetClientOrdersParams.SmbToolType.getClientOrders)
        public let smbToolType: ElevenLabs.GetClientOrdersParams.SmbToolType
        public var includeCancelled: Bool?

        public init(includeCancelled: Bool? = nil) {
            self.includeCancelled = includeCancelled
            self.smbToolType = .getClientOrders
        }

        private init(smbToolType: ElevenLabs.GetClientOrdersParams.SmbToolType, includeCancelled: Bool?) {
            self.smbToolType = smbToolType
            self.includeCancelled = includeCancelled
        }
    }
}

extension ElevenLabs.GetClientOrdersParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetClientOrdersParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getClientOrders = "get_client_orders"
    }
}
