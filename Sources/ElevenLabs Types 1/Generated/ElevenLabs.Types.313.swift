public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrchestratorToolMockBehaviorConfig: Hashable, Sendable, JSON.Coded {
        public var mockingStrategy: ElevenLabs.OrchestratorToolMockBehaviorConfig.MockingStrategy?
        public var fallbackStrategy: ElevenLabs.OrchestratorToolMockBehaviorConfig.FallbackStrategy?
        public var mockedToolNames: [String]?

        public init(
            mockingStrategy: ElevenLabs.OrchestratorToolMockBehaviorConfig.MockingStrategy? = nil,
            fallbackStrategy: ElevenLabs.OrchestratorToolMockBehaviorConfig.FallbackStrategy? = nil,
            mockedToolNames: [String]? = nil
        ) {
            self.mockingStrategy = mockingStrategy
            self.fallbackStrategy = fallbackStrategy
            self.mockedToolNames = mockedToolNames
        }
    }
}

extension ElevenLabs.OrchestratorToolMockBehaviorConfig.MockingStrategy {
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

extension ElevenLabs.OrchestratorToolMockBehaviorConfig.FallbackStrategy {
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

extension ElevenLabs.OrchestratorToolMockBehaviorConfig {
    public enum MockingStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case none
        case other(String)
    }
}

extension ElevenLabs.OrchestratorToolMockBehaviorConfig {
    public enum FallbackStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case callRealTool
        case raiseError
        case other(String)
    }
}
