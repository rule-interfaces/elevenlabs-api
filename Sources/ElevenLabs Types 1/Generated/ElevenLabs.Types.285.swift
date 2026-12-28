public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicVariableUpdateCommonModel: Hashable, Sendable, JSON.Coded {
        public var variableName: String
        public var newValue: String
        public var updatedAt: Double
        public var toolName: String
        public var toolRequestId: String
        public var oldValue: String?

        public init(variableName: String, newValue: String, updatedAt: Double, toolName: String, toolRequestId: String, oldValue: String? = nil) {
            self.variableName = variableName
            self.newValue = newValue
            self.updatedAt = updatedAt
            self.toolName = toolName
            self.toolRequestId = toolRequestId
            self.oldValue = oldValue
        }
    }
}
