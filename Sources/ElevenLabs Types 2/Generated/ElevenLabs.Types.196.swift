public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateLocationParamDetails: Hashable, Sendable, JSON.Coded {
        public var latitude: String
        public var longitude: String
        public var name: String
        public var address: String

        public init(latitude: String, longitude: String, name: String, address: String) {
            self.latitude = latitude
            self.longitude = longitude
            self.name = name
            self.address = address
        }
    }
}
