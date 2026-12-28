public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentProvenance: ContentProvenance.Interface, Sendable {
        public protocol Interface {
            var watermark: ElevenLabsContracts4.V1.ContentProvenance.Watermark { get }
        }
    }
}

extension ElevenLabsContracts4.V1.ContentProvenance: HTTP.Interface {}
