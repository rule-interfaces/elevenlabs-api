public import Coder
public import ElevenLabs_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenderedUserMemoryFact: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var attribute: String
        public var text: String
        public var learnedAtUnixSecs: Int64
        public var referenceCount: Int64
        public var lastSeenConversationId: String
        public var validFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var validTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var invalidatedAtUnixSecs: Int64?

        public init(
            id: String,
            attribute: String,
            text: String,
            learnedAtUnixSecs: Int64,
            referenceCount: Int64,
            lastSeenConversationId: String,
            validFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            validTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            invalidatedAtUnixSecs: Int64? = nil
        ) {
            self.id = id
            self.attribute = attribute
            self.text = text
            self.learnedAtUnixSecs = learnedAtUnixSecs
            self.referenceCount = referenceCount
            self.lastSeenConversationId = lastSeenConversationId
            self.validFrom = validFrom
            self.validTo = validTo
            self.invalidatedAtUnixSecs = invalidatedAtUnixSecs
        }
    }
}
