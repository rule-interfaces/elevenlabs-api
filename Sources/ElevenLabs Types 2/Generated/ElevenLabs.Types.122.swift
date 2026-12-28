public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimulationToolMockBehaviorConfig: Hashable, Sendable, JSON.Coded {
        public var mockingStrategy: ElevenLabs.SimulationToolMockBehaviorConfig.MockingStrategy?
        public var fallbackStrategy: ElevenLabs.SimulationToolMockBehaviorConfig.FallbackStrategy?
        public var mockedToolIds: [String]?

        public init(
            mockingStrategy: ElevenLabs.SimulationToolMockBehaviorConfig.MockingStrategy? = nil,
            fallbackStrategy: ElevenLabs.SimulationToolMockBehaviorConfig.FallbackStrategy? = nil,
            mockedToolIds: [String]? = nil
        ) {
            self.mockingStrategy = mockingStrategy
            self.fallbackStrategy = fallbackStrategy
            self.mockedToolIds = mockedToolIds
        }
    }
}

extension ElevenLabs.SimulationToolMockBehaviorConfig.MockingStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "selected": .selected
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .selected: "selected"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SimulationToolMockBehaviorConfig.FallbackStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "call_real_tool": .callRealTool
            case "raise_error": .raiseError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .callRealTool: "call_real_tool"
        case .raiseError: "raise_error"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SimulationToolMockBehaviorConfig {
    public enum MockingStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case none
        case other(String)
    }
}

extension ElevenLabs.SimulationToolMockBehaviorConfig {
    public enum FallbackStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case callRealTool
        case raiseError
        case other(String)
    }
}
