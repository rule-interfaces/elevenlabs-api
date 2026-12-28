public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcedureDraftResponseModel: Hashable, Sendable, JSON.Coded {
        public var procedureId: String
        public var name: String
        public var content: String
        public var type: ElevenLabs.ProcedureDraftResponseModel.TypeValue
        public var trigger: String?
        public var folderParentId: String?
        public var visibility: ElevenLabs.ProcedureVisibilityOutput?

        public init(
            procedureId: String,
            name: String,
            content: String,
            type: ElevenLabs.ProcedureDraftResponseModel.TypeValue,
            trigger: String? = nil,
            folderParentId: String? = nil,
            visibility: ElevenLabs.ProcedureVisibilityOutput? = nil
        ) {
            self.procedureId = procedureId
            self.name = name
            self.content = content
            self.type = type
            self.trigger = trigger
            self.folderParentId = folderParentId
            self.visibility = visibility
        }
    }
}

extension ElevenLabs.ProcedureDraftResponseModel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free_form": .freeForm
            case "deterministic": .deterministic
            case "folder": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .freeForm: "free_form"
        case .deterministic: "deterministic"
        case .folder: "folder"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProcedureDraftResponseModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case freeForm
        case deterministic
        case folder
        case other(String)
    }
}
