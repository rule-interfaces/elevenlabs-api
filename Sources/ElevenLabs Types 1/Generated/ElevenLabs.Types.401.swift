public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackgroundSoundConfigWorkflowOverride: Hashable, Sendable, JSON.Coded {
        public var sourceType: String?
        public var sourceId: ElevenLabs.BackgroundSoundConfigWorkflowOverride.SourceId?
        public var volume: Double?
        public var crossfadeLoop: Bool?

        public init(sourceType: String? = nil, sourceId: ElevenLabs.BackgroundSoundConfigWorkflowOverride.SourceId? = nil, volume: Double? = nil, crossfadeLoop: Bool? = nil) {
            self.sourceType = sourceType
            self.sourceId = sourceId
            self.volume = volume
            self.crossfadeLoop = crossfadeLoop
        }
    }
}

extension ElevenLabs.BackgroundSoundConfigWorkflowOverride.SourceId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "office2": .office2
            case "office1": .office1
            case "restaurant": .restaurant
            case "city": .city
            case "typing": .typing
            case "elevator1": .elevator1
            case "elevator2": .elevator2
            case "elevator3": .elevator3
            case "elevator4": .elevator4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .office2: "office2"
        case .office1: "office1"
        case .restaurant: "restaurant"
        case .city: "city"
        case .typing: "typing"
        case .elevator1: "elevator1"
        case .elevator2: "elevator2"
        case .elevator3: "elevator3"
        case .elevator4: "elevator4"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BackgroundSoundConfigWorkflowOverride {
    public enum SourceId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case office2
        case office1
        case restaurant
        case city
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}
