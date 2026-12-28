public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentVersionParents: Hashable, Sendable, JSON.Coded {
        public var inBranchParentId: String?
        public var outOfBranchParentId: String?
        public var mergedIntoBranchId: String?
        public var mergedFromBranchId: String?
        public var mergedFromVersionId: String?
        public var rebasedFromVersionId: String?

        public init(
            inBranchParentId: String? = nil,
            outOfBranchParentId: String? = nil,
            mergedIntoBranchId: String? = nil,
            mergedFromBranchId: String? = nil,
            mergedFromVersionId: String? = nil,
            rebasedFromVersionId: String? = nil
        ) {
            self.inBranchParentId = inBranchParentId
            self.outOfBranchParentId = outOfBranchParentId
            self.mergedIntoBranchId = mergedIntoBranchId
            self.mergedFromBranchId = mergedFromBranchId
            self.mergedFromVersionId = mergedFromVersionId
            self.rebasedFromVersionId = rebasedFromVersionId
        }
    }
}
