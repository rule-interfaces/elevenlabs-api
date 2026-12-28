public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisItemAttachmentResultData: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var branchId: String
        public var action: ElevenLabs.AnalysisItemAttachmentResultData.Action
        public var changed: Bool

        public init(agentId: String, branchId: String, action: ElevenLabs.AnalysisItemAttachmentResultData.Action, changed: Bool) {
            self.agentId = agentId
            self.branchId = branchId
            self.action = action
            self.changed = changed
        }
    }
}

extension ElevenLabs.AnalysisItemAttachmentResultData.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attach": .attach
            case "detach": .detach
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attach: "attach"
        case .detach: "detach"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AnalysisItemAttachmentResultData {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attach
        case detach
        case other(String)
    }
}
