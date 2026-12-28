import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOrderParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateOrderParams.SmbToolType.updateOrder)
        public let smbToolType: ElevenLabs.UpdateOrderParams.SmbToolType

        public init() {
            self.smbToolType = .updateOrder
        }

        private init(smbToolType: ElevenLabs.UpdateOrderParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateOrderParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateOrderParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateOrder = "update_order"
    }
}
