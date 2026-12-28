public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegionConfigRequest: Hashable, Sendable, JSON.Coded {
        public var regionId: ElevenLabs.RegionConfigRequest.RegionId
        public var token: String
        public var edgeLocation: ElevenLabs.RegionConfigRequest.EdgeLocation

        public init(regionId: ElevenLabs.RegionConfigRequest.RegionId, token: String, edgeLocation: ElevenLabs.RegionConfigRequest.EdgeLocation) {
            self.regionId = regionId
            self.token = token
            self.edgeLocation = edgeLocation
        }
    }
}

extension ElevenLabs.RegionConfigRequest.RegionId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us1": .us1
            case "ie1": .ie1
            case "au1": .au1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us1: "us1"
        case .ie1: "ie1"
        case .au1: "au1"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.RegionConfigRequest.EdgeLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ashburn": .ashburn
            case "dublin": .dublin
            case "frankfurt": .frankfurt
            case "sao-paulo": .saoPaulo
            case "singapore": .singapore
            case "sydney": .sydney
            case "tokyo": .tokyo
            case "umatilla": .umatilla
            case "roaming": .roaming
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ashburn: "ashburn"
        case .dublin: "dublin"
        case .frankfurt: "frankfurt"
        case .saoPaulo: "sao-paulo"
        case .singapore: "singapore"
        case .sydney: "sydney"
        case .tokyo: "tokyo"
        case .umatilla: "umatilla"
        case .roaming: "roaming"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.RegionConfigRequest {
    public enum RegionId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us1
        case ie1
        case au1
        case other(String)
    }
}

extension ElevenLabs.RegionConfigRequest {
    public enum EdgeLocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ashburn
        case dublin
        case frankfurt
        case saoPaulo
        case singapore
        case sydney
        case tokyo
        case umatilla
        case roaming
        case other(String)
    }
}
