public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Studio.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MutedTracks: MutedTracks.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ProjectMutedTracksResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.MutedTracks: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Studio.Projects.MutedTracks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/studio/projects"
        \.projectId
        "muted-tracks"
    }
}
