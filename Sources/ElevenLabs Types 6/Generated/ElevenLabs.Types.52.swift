public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcedureRefResponseModel: Hashable, Sendable, JSON.Coded {
        public var procedureId: String
        public var type: ElevenLabs.ProcedureRefResponseModel.TypeValue
        public var versionId: String?
        public var name: String?
        public var trigger: String?
        public var referencedToolIds: [String]?
        public var referencedKbIds: [String]?
        public var referencedProcedureIds: [String]?
        public var referencedDynamicVariables: [String]?
        public var writtenDynamicVariables: [String]?
        public var folderParentId: String?
        public var visibility: ElevenLabs.ProcedureVisibilityOutput?

        public init(
            procedureId: String,
            type: ElevenLabs.ProcedureRefResponseModel.TypeValue,
            versionId: String? = nil,
            name: String? = nil,
            trigger: String? = nil,
            referencedToolIds: [String]? = nil,
            referencedKbIds: [String]? = nil,
            referencedProcedureIds: [String]? = nil,
            referencedDynamicVariables: [String]? = nil,
            writtenDynamicVariables: [String]? = nil,
            folderParentId: String? = nil,
            visibility: ElevenLabs.ProcedureVisibilityOutput? = nil
        ) {
            self.procedureId = procedureId
            self.type = type
            self.versionId = versionId
            self.name = name
            self.trigger = trigger
            self.referencedToolIds = referencedToolIds
            self.referencedKbIds = referencedKbIds
            self.referencedProcedureIds = referencedProcedureIds
            self.referencedDynamicVariables = referencedDynamicVariables
            self.writtenDynamicVariables = writtenDynamicVariables
            self.folderParentId = folderParentId
            self.visibility = visibility
        }
    }
}

extension ElevenLabs.ProcedureRefResponseModel.TypeValue {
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

extension ElevenLabs.ProcedureRefResponseModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case freeForm
        case deterministic
        case folder
        case other(String)
    }
}
