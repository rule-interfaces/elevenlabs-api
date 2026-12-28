public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateRunResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var templateId: String
        public var versionId: String
        public var status: ElevenLabs.TemplateRunResponse.Status
        public var outputs: [String: ElevenLabs.TemplateOutput]

        public init(id: String, templateId: String, versionId: String, status: ElevenLabs.TemplateRunResponse.Status, outputs: [String: ElevenLabs.TemplateOutput]) {
            self.id = id
            self.templateId = templateId
            self.versionId = versionId
            self.status = status
            self.outputs = outputs
        }
    }
}

extension ElevenLabs.TemplateRunResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "generating": .generating
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .generating: "generating"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TemplateRunResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case generating
        case completed
        case failed
        case other(String)
    }
}
