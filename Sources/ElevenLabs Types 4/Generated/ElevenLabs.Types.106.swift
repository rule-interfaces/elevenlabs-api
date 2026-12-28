public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceNow: Hashable, Sendable, JSON.Coded {
        public var today: ElevenLabs.DateModel
        public var hour: Int64
        public var minute: Int64
        public var fetchedAtMs: Int64

        public init(today: ElevenLabs.DateModel, hour: Int64, minute: Int64, fetchedAtMs: Int64) {
            self.today = today
            self.hour = hour
            self.minute = minute
            self.fetchedAtMs = fetchedAtMs
        }
    }
}
