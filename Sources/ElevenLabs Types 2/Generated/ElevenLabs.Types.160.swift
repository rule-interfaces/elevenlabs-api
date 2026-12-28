public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookTargetIds: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WebhookTargetIds.TypeValue
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
            self.type = .ids
        }

        private init(type: ElevenLabs.WebhookTargetIds.TypeValue, ids: [String]) {
            self.type = type
            self.ids = ids
        }
    }
}

extension ElevenLabs.WebhookTargetIds.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WebhookTargetIds {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ids
    }
}
