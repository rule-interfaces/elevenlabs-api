import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProductsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListProductsParams.SmbToolType.listProducts)
        public let smbToolType: ElevenLabs.ListProductsParams.SmbToolType
        public var listKwargs: JSON?

        public init(listKwargs: JSON? = nil) {
            self.listKwargs = listKwargs
            self.smbToolType = .listProducts
        }

        private init(smbToolType: ElevenLabs.ListProductsParams.SmbToolType, listKwargs: JSON?) {
            self.smbToolType = smbToolType
            self.listKwargs = listKwargs
        }
    }
}

extension ElevenLabs.ListProductsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListProductsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listProducts = "list_products"
    }
}
