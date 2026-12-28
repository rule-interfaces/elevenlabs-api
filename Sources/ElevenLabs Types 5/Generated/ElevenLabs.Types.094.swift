public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceAuditLogEntryResponse: Hashable, Sendable, JSON.Coded {
        public var activityId: ElevenLabs.WorkspaceAuditLogEntryResponse.ActivityId
        public var activityName: String
        public var statusId: Int64
        public var actor: ElevenLabs.ActorModel
        public var message: String
        public var id: String
        public var timeDt: String
        public var typeUid: Int64
        public var typeName: String
        public var metadata: JSON?
        public var time: Int64?
        public var categoryName: String?
        public var categoryUid: Int64?
        public var className: String?
        public var classUid: Int64?
        public var severityId: Int64?
        public var device: ElevenLabs.DeviceModel?
        public var httpRequest: ElevenLabs.HttpRequestModel?
        public var unmapped: JSON?

        public init(
            activityId: ElevenLabs.WorkspaceAuditLogEntryResponse.ActivityId,
            activityName: String,
            statusId: Int64,
            actor: ElevenLabs.ActorModel,
            message: String,
            id: String,
            timeDt: String,
            typeUid: Int64,
            typeName: String,
            metadata: JSON? = nil,
            time: Int64? = nil,
            categoryName: String? = nil,
            categoryUid: Int64? = nil,
            className: String? = nil,
            classUid: Int64? = nil,
            severityId: Int64? = nil,
            device: ElevenLabs.DeviceModel? = nil,
            httpRequest: ElevenLabs.HttpRequestModel? = nil,
            unmapped: JSON? = nil
        ) {
            self.activityId = activityId
            self.activityName = activityName
            self.statusId = statusId
            self.actor = actor
            self.message = message
            self.id = id
            self.timeDt = timeDt
            self.typeUid = typeUid
            self.typeName = typeName
            self.metadata = metadata
            self.time = time
            self.categoryName = categoryName
            self.categoryUid = categoryUid
            self.className = className
            self.classUid = classUid
            self.severityId = severityId
            self.device = device
            self.httpRequest = httpRequest
            self.unmapped = unmapped
        }
    }
}

extension ElevenLabs.WorkspaceAuditLogEntryResponse.ActivityId {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .accountChangeActivityId(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .authenticationActivityId(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .entityManagementActivityId(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .userAccessManagementActivityId(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .groupManagementActivityId(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accountChangeActivityId(let value): try Int64.coder.json(value)
                case .authenticationActivityId(let value): try Int64.coder.json(value)
                case .entityManagementActivityId(let value): try Int64.coder.json(value)
                case .userAccessManagementActivityId(let value): try Int64.coder.json(value)
                case .groupManagementActivityId(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkspaceAuditLogEntryResponse {
    public enum ActivityId: Hashable, Sendable, JSON.Coded {
        indirect case accountChangeActivityId(Int64)
        indirect case authenticationActivityId(Int64)
        indirect case entityManagementActivityId(Int64)
        indirect case userAccessManagementActivityId(Int64)
        indirect case groupManagementActivityId(Int64)
        case other(JSON)
    }
}
