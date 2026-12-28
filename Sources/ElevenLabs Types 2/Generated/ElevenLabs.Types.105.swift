public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareOptionResponseModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var type: ElevenLabs.ShareOptionResponseModel.TypeValue

        public init(name: String, id: String, type: ElevenLabs.ShareOptionResponseModel.TypeValue) {
            self.name = name
            self.id = id
            self.type = type
        }
    }
}

extension ElevenLabs.ShareOptionResponseModel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "group": .group
            case "key": .key
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .group: "group"
        case .key: "key"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ShareOptionResponseModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case group
        case key
        case other(String)
    }
}
