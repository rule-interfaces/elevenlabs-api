import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMTLSAuthRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.CreateMTLSAuthRequest.AuthType.mtls)
        public let authType: ElevenLabs.CreateMTLSAuthRequest.AuthType
        public var provider: String
        public var clientCertificate: String
        public var clientKey: String
        public var caCertificate: String?
        public var keyPassphrase: String?

        public init(name: String, provider: String, clientCertificate: String, clientKey: String, caCertificate: String? = nil, keyPassphrase: String? = nil) {
            self.name = name
            self.provider = provider
            self.clientCertificate = clientCertificate
            self.clientKey = clientKey
            self.caCertificate = caCertificate
            self.keyPassphrase = keyPassphrase
            self.authType = .mtls
        }

        private init(
            name: String,
            authType: ElevenLabs.CreateMTLSAuthRequest.AuthType,
            provider: String,
            clientCertificate: String,
            clientKey: String,
            caCertificate: String?,
            keyPassphrase: String?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.clientCertificate = clientCertificate
            self.clientKey = clientKey
            self.caCertificate = caCertificate
            self.keyPassphrase = keyPassphrase
        }
    }
}

extension ElevenLabs.CreateMTLSAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateMTLSAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mtls
    }
}
