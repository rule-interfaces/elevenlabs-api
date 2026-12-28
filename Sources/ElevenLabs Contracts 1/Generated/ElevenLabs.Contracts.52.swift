public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestInvocations: TestInvocations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts1.V1.Convai.TestInvocations.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestInvocationsPageResponseModel
            func get(testInvocationId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestSuiteInvocationResponseModel
            func update(
                testInvocationId: String,
                _ request: ElevenLabsContracts1.V1.Convai.TestInvocations.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestSuiteInvocationResponseModel
            func cancel(testInvocationId: String) async throws(ElevenLabs.Failure)
            func resubmit(testInvocationId: String, _ request: ElevenLabsContracts1.V1.Convai.TestInvocations.Request.Resubmit) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TestInvocations: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.TestInvocations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/test-invocations"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.TestInvocations.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.TestInvocations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/test-invocations"
        \.testInvocationId
    }
}

extension ElevenLabsContracts1.V1.Convai.TestInvocations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/test-invocations"
        \.testInvocationId
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.TestInvocations.Request.Update.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.TestInvocations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/test-invocations"
        \.testInvocationId
        "cancel"
    }
}

extension ElevenLabsContracts1.V1.Convai.TestInvocations.Resubmit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/test-invocations"
        \.testInvocationId
        "resubmit"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.TestInvocations.Request.Resubmit.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.TestInvocations {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.TestInvocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String?
        public var branchId: String?
        public var createdByUserId: String?
        public var testId: String?
        public var startTime: Int64?
        public var endTime: Int64?
        public var versionId: String?
        public var pageSize: Int64?
        public var search: String?
        public var cursor: String?

        public init(
            agentId: String? = nil,
            branchId: String? = nil,
            createdByUserId: String? = nil,
            testId: String? = nil,
            startTime: Int64? = nil,
            endTime: Int64? = nil,
            versionId: String? = nil,
            pageSize: Int64? = nil,
            search: String? = nil,
            cursor: String? = nil
        ) {
            self.agentId = agentId
            self.branchId = branchId
            self.createdByUserId = createdByUserId
            self.testId = testId
            self.startTime = startTime
            self.endTime = endTime
            self.versionId = versionId
            self.pageSize = pageSize
            self.search = search
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TestInvocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.TestInvocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resubmit: Hashable, Sendable, JSON.Coded {
        public var testRunIds: [String]
        public var agentId: String
        public var agentConfigOverride: ElevenLabs.AdhocAgentConfigOverrideForTestRequestModel?
        public var branchId: String?

        @inline(never)
        public init(testRunIds: [String], agentId: String, agentConfigOverride: ElevenLabs.AdhocAgentConfigOverrideForTestRequestModel? = nil, branchId: String? = nil) {
            self.testRunIds = testRunIds
            self.agentId = agentId
            self.agentConfigOverride = agentConfigOverride
            self.branchId = branchId
        }
    }
}
