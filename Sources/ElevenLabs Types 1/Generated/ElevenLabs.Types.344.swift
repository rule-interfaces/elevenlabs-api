import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateOrderParams.SmbToolType.createOrder)
        public let smbToolType: ElevenLabs.CreateOrderParams.SmbToolType

        public init() {
            self.smbToolType = .createOrder
        }

        private init(smbToolType: ElevenLabs.CreateOrderParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateOrderParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateOrderParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createOrder = "create_order"
    }
}
