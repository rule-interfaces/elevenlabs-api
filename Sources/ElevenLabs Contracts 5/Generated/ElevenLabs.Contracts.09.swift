public import Coder
import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: ElevenLabsContracts5.V1.Reception.Assets.Request.ListHeaders) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionAssetResource]
            func create(
                _ headers: ElevenLabsContracts5.V1.Reception.Assets.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Assets.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAssetResource
            func get(assetId: String, _ headers: ElevenLabsContracts5.V1.Reception.Assets.Request.GetHeaders) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAssetResource
            func replace(
                assetId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.Assets.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Assets.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionAssetResource
            func delete(assetId: String, _ headers: ElevenLabsContracts5.V1.Reception.Assets.Request.DeleteHeaders) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/assets"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Assets.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/assets"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Assets.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Assets.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/assets"
        \.assetId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Assets.Request.GetHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/assets"
        \.assetId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Assets.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Assets.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/assets"
        \.assetId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Assets.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var description: String?
        public var isActive: Bool?
        public var availableHours: ElevenLabs.WorkingHours?
        public var photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var locationId: String?
        public var customerFacingName: String?

        public init(
            name: String,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            description: String? = nil,
            isActive: Bool? = nil,
            availableHours: ElevenLabs.WorkingHours? = nil,
            photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            locationId: String? = nil,
            customerFacingName: String? = nil
        ) {
            self.name = name
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.description = description
            self.isActive = isActive
            self.availableHours = availableHours
            self.photoUrl = photoUrl
            self.locationId = locationId
            self.customerFacingName = customerFacingName
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var name: String?
        public var description: String?
        public var isActive: Bool?
        public var availableHours: ElevenLabs.WorkingHours?
        public var photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var locationId: String?
        public var customerFacingName: String?

        public init(
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            name: String? = nil,
            description: String? = nil,
            isActive: Bool? = nil,
            availableHours: ElevenLabs.WorkingHours? = nil,
            photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            locationId: String? = nil,
            customerFacingName: String? = nil
        ) {
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.name = name
            self.description = description
            self.isActive = isActive
            self.availableHours = availableHours
            self.photoUrl = photoUrl
            self.locationId = locationId
            self.customerFacingName = customerFacingName
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.GetHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Assets.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
