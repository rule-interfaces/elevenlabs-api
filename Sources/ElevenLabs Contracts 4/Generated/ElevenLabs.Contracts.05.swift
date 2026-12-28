public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SimilarVoices: SimilarVoices.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: ElevenLabsContracts4.V1.SimilarVoices.Request.CreateQuery,
                _ request: ElevenLabsContracts4.V1.SimilarVoices.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetLibraryVoicesResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.SimilarVoices: HTTP.Interface {}

extension ElevenLabsContracts4.V1.SimilarVoices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/similar-voices"
        HTTP.Query.form(ElevenLabsContracts4.V1.SimilarVoices.Request.CreateQuery.self)
        HTTP.Body.multipart(ElevenLabsContracts4.V1.SimilarVoices.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.SimilarVoices {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.SimilarVoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var category: String?
        public var gender: String?
        public var age: String?
        public var useCases: [String]?
        public var minNoticePeriodDays: Int64?
        public var includeCustomRates: Bool?
        public var includeLiveModerated: Bool?
        public var ownerId: String?

        public init(
            category: String? = nil,
            gender: String? = nil,
            age: String? = nil,
            useCases: [String]? = nil,
            minNoticePeriodDays: Int64? = nil,
            includeCustomRates: Bool? = nil,
            includeLiveModerated: Bool? = nil,
            ownerId: String? = nil
        ) {
            self.category = category
            self.gender = gender
            self.age = age
            self.useCases = useCases
            self.minNoticePeriodDays = minNoticePeriodDays
            self.includeCustomRates = includeCustomRates
            self.includeLiveModerated = includeLiveModerated
            self.ownerId = ownerId
        }
    }
}

extension ElevenLabsContracts4.V1.SimilarVoices.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var audioFile: HTTP.Body.Multipart.File?
        public var similarityThreshold: Double?
        public var topK: Int64?

        public init(audioFile: HTTP.Body.Multipart.File? = nil, similarityThreshold: Double? = nil, topK: Int64? = nil) {
            self.audioFile = audioFile
            self.similarityThreshold = similarityThreshold
            self.topK = topK
        }
    }
}

extension ElevenLabsContracts4.V1.SimilarVoices.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(audioFile: files["audio_file"]?.first, similarityThreshold: values.similarityThreshold, topK: values.topK)
    }

    public var values: Values { .init(similarityThreshold: similarityThreshold, topK: topK) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["audio_file"] = audioFile.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts4.V1.SimilarVoices.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var similarityThreshold: Double?
        public var topK: Int64?

        public init(similarityThreshold: Double? = nil, topK: Int64? = nil) {
            self.similarityThreshold = similarityThreshold
            self.topK = topK
        }
    }
}
