import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerListProductsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OwnerListProductsParams.SmbToolType.ownerListProducts)
        public let smbToolType: ElevenLabs.OwnerListProductsParams.SmbToolType
        public var listKwargs: JSON?

        public init(listKwargs: JSON? = nil) {
            self.listKwargs = listKwargs
            self.smbToolType = .ownerListProducts
        }

        private init(smbToolType: ElevenLabs.OwnerListProductsParams.SmbToolType, listKwargs: JSON?) {
            self.smbToolType = smbToolType
            self.listKwargs = listKwargs
        }
    }
}

extension ElevenLabs.OwnerListProductsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.OwnerListProductsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownerListProducts = "owner_list_products"
    }
}
