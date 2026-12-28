import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCustomHeaderAuthRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.CreateCustomHeaderAuthRequest.AuthType.customHeaderAuth)
        public let authType: ElevenLabs.CreateCustomHeaderAuthRequest.AuthType
        public var provider: String
        public var headerName: String
        public var token: String

        public init(name: String, provider: String, headerName: String, token: String) {
            self.name = name
            self.provider = provider
            self.headerName = headerName
            self.token = token
            self.authType = .customHeaderAuth
        }

        private init(name: String, authType: ElevenLabs.CreateCustomHeaderAuthRequest.AuthType, provider: String, headerName: String, token: String) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.headerName = headerName
            self.token = token
        }
    }
}

extension ElevenLabs.CreateCustomHeaderAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateCustomHeaderAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customHeaderAuth = "custom_header_auth"
    }
}
