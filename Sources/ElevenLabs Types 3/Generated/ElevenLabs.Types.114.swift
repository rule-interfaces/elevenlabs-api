public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualVerificationResponseModel: Hashable, Sendable, JSON.Coded {
        public var extraText: String
        public var requestTimeUnix: Int64
        public var files: [ElevenLabs.ManualVerificationFileResponseModel]

        public init(extraText: String, requestTimeUnix: Int64, files: [ElevenLabs.ManualVerificationFileResponseModel]) {
            self.extraText = extraText
            self.requestTimeUnix = requestTimeUnix
            self.files = files
        }
    }
}
