public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionProcedureResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var trigger: String
        public var body: String?
        public var id: String?
        public var createdAtUnix: Int64?
        public var updatedAtUnix: Int64?
        public var sourceKey: String?
        public var missingTools: [String]?

        public init(
            name: String,
            trigger: String,
            body: String? = nil,
            id: String? = nil,
            createdAtUnix: Int64? = nil,
            updatedAtUnix: Int64? = nil,
            sourceKey: String? = nil,
            missingTools: [String]? = nil
        ) {
            self.name = name
            self.trigger = trigger
            self.body = body
            self.id = id
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.sourceKey = sourceKey
            self.missingTools = missingTools
        }
    }
}
