public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadLegalTerms: Hashable, Sendable, JSON.Coded {
        public var terms: String?
        public var startDate: String?
        public var endDate: String?

        public init(terms: String? = nil, startDate: String? = nil, endDate: String? = nil) {
            self.terms = terms
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
