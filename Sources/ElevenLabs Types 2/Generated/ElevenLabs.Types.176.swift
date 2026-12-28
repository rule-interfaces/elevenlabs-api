public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReaderResourceResponseModel: Hashable, Sendable, JSON.Coded {
        public var resourceType: ElevenLabs.ReaderResourceResponseModel.ResourceType
        public var resourceId: String

        public init(resourceType: ElevenLabs.ReaderResourceResponseModel.ResourceType, resourceId: String) {
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}

extension ElevenLabs.ReaderResourceResponseModel.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "collection": .collection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .collection: "collection"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReaderResourceResponseModel {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case collection
        case other(String)
    }
}
