public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditProjectResponseModel: Hashable, Sendable, JSON.Coded {
        public var project: ElevenLabs.ProjectResponseModel

        @inline(never)
        public init(project: ElevenLabs.ProjectResponseModel) {
            self.project = project
        }
    }
}
