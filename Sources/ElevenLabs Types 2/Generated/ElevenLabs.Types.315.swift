import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProductParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateProductParams.SmbToolType.updateProduct)
        public let smbToolType: ElevenLabs.UpdateProductParams.SmbToolType

        public init() {
            self.smbToolType = .updateProduct
        }

        private init(smbToolType: ElevenLabs.UpdateProductParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateProductParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateProductParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateProduct = "update_product"
    }
}
