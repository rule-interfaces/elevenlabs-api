public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestConditionResultCommonModel: Hashable, Sendable, JSON.Coded {
        public var result: ElevenLabs.TestConditionResultCommonModel.Result
        public var rationale: ElevenLabs.TestConditionRationaleCommonModel?

        public init(result: ElevenLabs.TestConditionResultCommonModel.Result, rationale: ElevenLabs.TestConditionRationaleCommonModel? = nil) {
            self.result = result
            self.rationale = rationale
        }
    }
}

extension ElevenLabs.TestConditionResultCommonModel.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TestConditionResultCommonModel {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case unknown
        case other(String)
    }
}
