public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvAIUserSecretDBModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var encryptedValue: String
        public var nonce: String
        public var id: String

        public init(name: String, encryptedValue: String, nonce: String, id: String) {
            self.name = name
            self.encryptedValue = encryptedValue
            self.nonce = nonce
            self.id = id
        }
    }
}
