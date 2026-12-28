public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuoteInfo: Hashable, Sendable, JSON.Coded {
        public var amountUsd: Double

        public init(amountUsd: Double) {
            self.amountUsd = amountUsd
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookTargetAll: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WebhookTargetAll.TypeValue

        public init() {
            self.type = .all
        }

        private init(type: ElevenLabs.WebhookTargetAll.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.WebhookTargetAll.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WebhookTargetAll {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}
