public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferBranchInfoTrafficSplit: Hashable, Sendable, JSON.Coded {
        public let branchReason: ElevenLabs.TransferBranchInfoTrafficSplit.BranchReason
        public var branchId: String
        public var trafficPercentage: Double

        public init(branchId: String, trafficPercentage: Double) {
            self.branchId = branchId
            self.trafficPercentage = trafficPercentage
            self.branchReason = .trafficSplit
        }

        private init(branchReason: ElevenLabs.TransferBranchInfoTrafficSplit.BranchReason, branchId: String, trafficPercentage: Double) {
            self.branchReason = branchReason
            self.branchId = branchId
            self.trafficPercentage = trafficPercentage
        }
    }
}

extension ElevenLabs.TransferBranchInfoTrafficSplit.BranchReason {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferBranchInfoTrafficSplit {
    public enum BranchReason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trafficSplit = "traffic_split"
    }
}
