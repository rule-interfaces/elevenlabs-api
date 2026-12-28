public import Coder
public import ElevenLabs_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateOverridePolicy: Hashable, Sendable, JSON.Coded {
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var intervals: [ElevenLabs.CallingIntervalPolicy]?
        public var name: String?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            intervals: [ElevenLabs.CallingIntervalPolicy]? = nil,
            name: String? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.intervals = intervals
            self.name = name
        }
    }
}
