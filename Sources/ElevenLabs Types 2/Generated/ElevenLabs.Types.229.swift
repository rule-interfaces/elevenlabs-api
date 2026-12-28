public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcedureDraftRef: Hashable, Sendable, JSON.Coded {
        public var procedureId: String
        public var versionId: JSON?

        public init(procedureId: String, versionId: JSON? = nil) {
            self.procedureId = procedureId
            self.versionId = versionId
        }
    }
}
