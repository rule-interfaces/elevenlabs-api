import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateServiceQuoteRequestParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateServiceQuoteRequestParams.SmbToolType.createServiceQuoteRequest)
        public let smbToolType: ElevenLabs.CreateServiceQuoteRequestParams.SmbToolType

        public init() {
            self.smbToolType = .createServiceQuoteRequest
        }

        private init(smbToolType: ElevenLabs.CreateServiceQuoteRequestParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateServiceQuoteRequestParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateServiceQuoteRequestParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createServiceQuoteRequest = "create_service_quote_request"
    }
}
