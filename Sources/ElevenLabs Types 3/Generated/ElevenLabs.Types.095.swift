import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndProcedureToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.EndProcedureToolConfig.SystemToolType.endProcedure)
        public let systemToolType: ElevenLabs.EndProcedureToolConfig.SystemToolType
        public var procedures: [String: ElevenLabs.EndProcedureToolConfig.Procedures]?
        public var completionBehavior: ElevenLabs.EndProcedureToolConfig.CompletionBehavior?

        public init(procedures: [String: ElevenLabs.EndProcedureToolConfig.Procedures]? = nil, completionBehavior: ElevenLabs.EndProcedureToolConfig.CompletionBehavior? = nil) {
            self.procedures = procedures
            self.completionBehavior = completionBehavior
            self.systemToolType = .endProcedure
        }

        private init(
            systemToolType: ElevenLabs.EndProcedureToolConfig.SystemToolType,
            procedures: [String: ElevenLabs.EndProcedureToolConfig.Procedures]?,
            completionBehavior: ElevenLabs.EndProcedureToolConfig.CompletionBehavior?
        ) {
            self.systemToolType = systemToolType
            self.procedures = procedures
            self.completionBehavior = completionBehavior
        }
    }
}

extension ElevenLabs.EndProcedureToolConfig.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.EndProcedureToolConfig.Procedures {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["procedure_id", "version_id"]) { return .procedureVersionRef(try ElevenLabs.ProcedureVersionRef.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["procedure_id"]) { return .procedureDraftRef(try ElevenLabs.ProcedureDraftRef.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .procedureVersionRef(let value): try ElevenLabs.ProcedureVersionRef.coder.json(value)
                case .procedureDraftRef(let value): try ElevenLabs.ProcedureDraftRef.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.EndProcedureToolConfig.CompletionBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "end_turn": .endTurn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .endTurn: "end_turn"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.EndProcedureToolConfig {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endProcedure = "end_procedure"
    }
}

extension ElevenLabs.EndProcedureToolConfig {
    public enum Procedures: Hashable, Sendable, JSON.Coded {
        indirect case procedureVersionRef(ElevenLabs.ProcedureVersionRef)
        indirect case procedureDraftRef(ElevenLabs.ProcedureDraftRef)
        case other(JSON)
    }
}

extension ElevenLabs.EndProcedureToolConfig {
    public enum CompletionBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case endTurn
        case other(String)
    }
}
