public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionServiceUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var hasAffectedEvents: Bool
        public var service: ElevenLabs.ReceptionService?

        public init(hasAffectedEvents: Bool, service: ElevenLabs.ReceptionService? = nil) {
            self.hasAffectedEvents = hasAffectedEvents
            self.service = service
        }
    }
}
