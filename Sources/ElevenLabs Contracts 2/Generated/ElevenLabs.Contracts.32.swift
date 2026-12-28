public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.AnalysisItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func update(
                analysisItemId: String,
                _ request: ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateAnalysisItemAttachmentsResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/analysis-items"
        \.analysisItemId
        "attachments"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var source: ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update.Source
        public var attach: [ElevenLabs.AnalysisItemAttachmentDestination]?
        public var detach: [ElevenLabs.AnalysisItemAttachmentDestination]?

        public init(
            source: ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update.Source,
            attach: [ElevenLabs.AnalysisItemAttachmentDestination]? = nil,
            detach: [ElevenLabs.AnalysisItemAttachmentDestination]? = nil
        ) {
            self.source = source
            self.attach = attach
            self.detach = detach
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case other(String)
    }
}
