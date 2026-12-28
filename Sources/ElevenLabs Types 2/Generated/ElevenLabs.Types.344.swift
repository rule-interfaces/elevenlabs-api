public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferBranchInfoDefaultingToMain: Hashable, Sendable, JSON.Coded {
        public let branchReason: ElevenLabs.TransferBranchInfoDefaultingToMain.BranchReason
        public var branchId: String

        public init(branchId: String) {
            self.branchId = branchId
            self.branchReason = .defaultingToMain
        }

        private init(branchReason: ElevenLabs.TransferBranchInfoDefaultingToMain.BranchReason, branchId: String) {
            self.branchReason = branchReason
            self.branchId = branchId
        }
    }
}

extension ElevenLabs.TransferBranchInfoDefaultingToMain.BranchReason {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferBranchInfoDefaultingToMain {
    public enum BranchReason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultingToMain = "defaulting_to_main"
    }
}
