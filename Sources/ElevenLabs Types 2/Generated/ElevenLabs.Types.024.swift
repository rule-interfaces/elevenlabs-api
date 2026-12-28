import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMTLSAuthRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateMTLSAuthRequest.AuthType.mtls)
        public let authType: ElevenLabs.UpdateMTLSAuthRequest.AuthType
        public var provider: String?
        public var clientCertificate: String?
        public var clientKey: String?
        public var caCertificate: String?
        public var keyPassphrase: String?

        public init(provider: String? = nil, clientCertificate: String? = nil, clientKey: String? = nil, caCertificate: String? = nil, keyPassphrase: String? = nil) {
            self.provider = provider
            self.clientCertificate = clientCertificate
            self.clientKey = clientKey
            self.caCertificate = caCertificate
            self.keyPassphrase = keyPassphrase
            self.authType = .mtls
        }

        private init(authType: ElevenLabs.UpdateMTLSAuthRequest.AuthType, provider: String?, clientCertificate: String?, clientKey: String?, caCertificate: String?, keyPassphrase: String?) {
            self.authType = authType
            self.provider = provider
            self.clientCertificate = clientCertificate
            self.clientKey = clientKey
            self.caCertificate = caCertificate
            self.keyPassphrase = keyPassphrase
        }
    }
}

extension ElevenLabs.UpdateMTLSAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateMTLSAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mtls
    }
}
