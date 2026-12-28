public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionTransferRule: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var phoneNumber: String
        public var condition: String
        public var postDialDigits: String?
        public var id: String?
        public var createdAtUnix: Int64?
        public var updatedAtUnix: Int64?

        public init(label: String, phoneNumber: String, condition: String, postDialDigits: String? = nil, id: String? = nil, createdAtUnix: Int64? = nil, updatedAtUnix: Int64? = nil) {
            self.label = label
            self.phoneNumber = phoneNumber
            self.condition = condition
            self.postDialDigits = postDialDigits
            self.id = id
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
        }
    }
}
