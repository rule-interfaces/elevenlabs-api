public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Dubbing.Resource {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segment: Segment.Interface, Sendable {
        public protocol Interface {
            func update(
                dubbingId: String,
                segmentId: String,
                language: String,
                _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentUpdateResponse
            func delete(dubbingId: String, segmentId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentDeleteResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Segment: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/dubbing/resource"
        \.dubbingId
        "segment"
        \.segmentId
        \.language
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/dubbing/resource"
        \.dubbingId
        "segment"
        \.segmentId
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Segment {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var startTime: Double?
        public var endTime: Double?
        public var text: String?

        public init(startTime: Double? = nil, endTime: Double? = nil, text: String? = nil) {
            self.startTime = startTime
            self.endTime = endTime
            self.text = text
        }
    }
}
