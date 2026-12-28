public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchSyncStatus: Hashable, Sendable, JSON.Coded {
        public var branchId: String
        public var lastAttempt: ElevenLabs.AutoRebaseAttempt?

        public init(branchId: String, lastAttempt: ElevenLabs.AutoRebaseAttempt? = nil) {
            self.branchId = branchId
            self.lastAttempt = lastAttempt
        }
    }
}
