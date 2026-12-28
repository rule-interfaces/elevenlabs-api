public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResponseMeta: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var page: Int64?
        public var pageSize: Int64?

        public init(total: Int64? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.total = total
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentBranchBasicInfo: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}
