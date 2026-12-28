public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderResponse: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var sandbox: Bool?

        public init(orderId: String, sandbox: Bool? = nil) {
            self.orderId = orderId
            self.sandbox = sandbox
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaGenerationCreateResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let status: ElevenLabs.MediaGenerationCreateResponse.Status

        public init(id: String) {
            self.id = id
            self.status = .pending
        }

        private init(id: String, status: ElevenLabs.MediaGenerationCreateResponse.Status) {
            self.id = id
            self.status = status
        }
    }
}

extension ElevenLabs.MediaGenerationCreateResponse.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.MediaGenerationCreateResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pending
    }
}
