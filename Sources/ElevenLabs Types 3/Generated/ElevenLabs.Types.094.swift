import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartProcedureToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.StartProcedureToolConfig.SystemToolType.startProcedure)
        public let systemToolType: ElevenLabs.StartProcedureToolConfig.SystemToolType
        public var procedures: [String: ElevenLabs.StartProcedureToolConfig.Procedures]?

        public init(procedures: [String: ElevenLabs.StartProcedureToolConfig.Procedures]? = nil) {
            self.procedures = procedures
            self.systemToolType = .startProcedure
        }

        private init(systemToolType: ElevenLabs.StartProcedureToolConfig.SystemToolType, procedures: [String: ElevenLabs.StartProcedureToolConfig.Procedures]?) {
            self.systemToolType = systemToolType
            self.procedures = procedures
        }
    }
}

extension ElevenLabs.StartProcedureToolConfig.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.StartProcedureToolConfig.Procedures {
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

extension ElevenLabs.StartProcedureToolConfig {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startProcedure = "start_procedure"
    }
}

extension ElevenLabs.StartProcedureToolConfig {
    public enum Procedures: Hashable, Sendable, JSON.Coded {
        indirect case procedureVersionRef(ElevenLabs.ProcedureVersionRef)
        indirect case procedureDraftRef(ElevenLabs.ProcedureDraftRef)
        case other(JSON)
    }
}
