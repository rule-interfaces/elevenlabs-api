public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceModel: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var hostname: String?
        public var typeId: Int64?

        public init(ip: String? = nil, hostname: String? = nil, typeId: Int64? = nil) {
            self.ip = ip
            self.hostname = hostname
            self.typeId = typeId
        }
    }
}
