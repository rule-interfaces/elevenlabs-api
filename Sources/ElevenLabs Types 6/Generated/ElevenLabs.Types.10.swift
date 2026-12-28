public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProceduresResponseModel: Hashable, Sendable, JSON.Coded {
        public var procedures: [ElevenLabs.ProcedureListItemResponseModel]

        public init(procedures: [ElevenLabs.ProcedureListItemResponseModel]) {
            self.procedures = procedures
        }
    }
}
