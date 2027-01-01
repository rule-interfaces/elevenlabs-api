public import Async_Sequence
public import Byte
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Studio.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ProjectSnapshotsResponseModel
            func get(projectId: String, projectSnapshotId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ProjectSnapshotExtendedResponseModel
            func stream(
                projectId: String,
                projectSnapshotId: String,
                _ request: ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Request.Stream
            ) async throws(ElevenLabs.Failure) -> Async.Sequence.Witness<[Byte], ElevenLabs.Failure>
            func archive(projectId: String, projectSnapshotId: String) async throws(ElevenLabs.Failure) -> [Byte]
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Snapshots: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Studio.Projects.Snapshots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/studio/projects"
        \.projectId
        "snapshots"
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/studio/projects"
        \.projectId
        "snapshots"
        \.projectSnapshotId
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Stream: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        \.projectId
        "snapshots"
        \.projectSnapshotId
        "stream"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Body.json(ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Request.Stream.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "audio", subtype: "mpeg")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Archive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        \.projectId
        "snapshots"
        \.projectSnapshotId
        "archive"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-zip"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "x-zip"), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Snapshots {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stream: Hashable, Sendable, JSON.Coded {
        public var convertToMpeg: Bool?

        public init(convertToMpeg: Bool? = nil) {
            self.convertToMpeg = convertToMpeg
        }
    }
}
