import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProductQuoteRequestParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateProductQuoteRequestParams.SmbToolType.createProductQuoteRequest)
        public let smbToolType: ElevenLabs.CreateProductQuoteRequestParams.SmbToolType

        public init() {
            self.smbToolType = .createProductQuoteRequest
        }

        private init(smbToolType: ElevenLabs.CreateProductQuoteRequestParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateProductQuoteRequestParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateProductQuoteRequestParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createProductQuoteRequest = "create_product_quote_request"
    }
}
