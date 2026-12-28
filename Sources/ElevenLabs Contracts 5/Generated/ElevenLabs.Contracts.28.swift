public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingPeriods: BillingPeriods.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request.ListQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspacesBillingPeriodsResponse
            func get(
                workspaceId: String,
                _ query: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionResellerWorkspaceBillingPeriods
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/workspaces/billing-periods"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "billing-periods"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var periods: Int64?
        public var endedAfterUnix: Int64?
        public var cursor: String?
        public var pageSize: Int64?

        public init(periods: Int64? = nil, endedAfterUnix: Int64? = nil, cursor: String? = nil, pageSize: Int64? = nil) {
            self.periods = periods
            self.endedAfterUnix = endedAfterUnix
            self.cursor = cursor
            self.pageSize = pageSize
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.BillingPeriods.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var periods: Int64?
        public var endedAfterUnix: Int64?

        public init(periods: Int64? = nil, endedAfterUnix: Int64? = nil) {
            self.periods = periods
            self.endedAfterUnix = endedAfterUnix
        }
    }
}
