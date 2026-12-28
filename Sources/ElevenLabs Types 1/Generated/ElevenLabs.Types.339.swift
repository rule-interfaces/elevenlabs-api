import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteProductParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteProductParams.SmbToolType.deleteProduct)
        public let smbToolType: ElevenLabs.DeleteProductParams.SmbToolType

        public init() {
            self.smbToolType = .deleteProduct
        }

        private init(smbToolType: ElevenLabs.DeleteProductParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteProductParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteProductParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteProduct = "delete_product"
    }
}
