public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferBranchInfoConfigured: Hashable, Sendable, JSON.Coded {
        public let branchReason: ElevenLabs.TransferBranchInfoConfigured.BranchReason
        public var branchId: String

        public init(branchId: String) {
            self.branchId = branchId
            self.branchReason = .configured
        }

        private init(branchReason: ElevenLabs.TransferBranchInfoConfigured.BranchReason, branchId: String) {
            self.branchReason = branchReason
            self.branchId = branchId
        }
    }
}

extension ElevenLabs.TransferBranchInfoConfigured.BranchReason {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferBranchInfoConfigured {
    public enum BranchReason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configured
    }
}
