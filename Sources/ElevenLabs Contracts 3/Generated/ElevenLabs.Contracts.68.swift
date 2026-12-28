public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts3.V1.Dubbing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcripts: Transcripts.Interface, Sendable {
        public protocol Interface {
            var format: ElevenLabsContracts3.V1.Dubbing.Transcripts.Format { get }
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Transcripts: HTTP.Interface {}
