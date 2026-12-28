import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateProductParams.SmbToolType.createProduct)
        public let smbToolType: ElevenLabs.CreateProductParams.SmbToolType

        public init() {
            self.smbToolType = .createProduct
        }

        private init(smbToolType: ElevenLabs.CreateProductParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateProductParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateProductParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createProduct = "create_product"
    }
}
