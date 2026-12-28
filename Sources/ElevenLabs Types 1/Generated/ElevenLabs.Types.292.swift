import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DummyToolResultModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DummyToolResultModel.ResultType.dummy)
        public let resultType: ElevenLabs.DummyToolResultModel.ResultType

        public init() {
            self.resultType = .dummy
        }

        private init(resultType: ElevenLabs.DummyToolResultModel.ResultType) {
            self.resultType = resultType
        }
    }
}

extension ElevenLabs.DummyToolResultModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.DummyToolResultModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dummy
    }
}
