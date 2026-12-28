import ElevenLabs_Types_1
import JSON

extension ElevenLabs.Failure {
    struct Explanation: Hashable {
        var code: String?
        var reason: String?
    }
}

extension ElevenLabs.Failure.Explanation {
    init(_ json: JSON) throws(JSON.Error) {
        let detail = json["detail"]
        if detail.isNull {
            code = try Self.text(json["error"])
            reason = try Self.text(json["message"])
        } else if let problems = detail.array {
            var messages: [String] = []
            messages.reserveCapacity(problems.count)
            for problem in problems {
                if let message = try Self.text(problem["msg"]) { messages.append(message) }
            }
            code = nil
            reason = messages.isEmpty ? nil : messages.joined(separator: "; ")
        } else if detail.isObject {
            let status = try Self.text(detail["status"])
            code = if let status { status } else { try Self.text(detail["code"]) }
            reason = try Self.text(detail["message"])
        } else {
            code = nil
            reason = try Self.text(detail)
        }
    }

    var json: JSON {
        var members: [(String, JSON)] = []
        if let code { members.append(("status", .string(code))) }
        if let reason { members.append(("message", .string(reason))) }
        return .object([("detail", .object(members))])
    }

    private static func text(_ json: JSON) throws(JSON.Error) -> String? {
        json.isNull ? nil : try String.coder.parse(json: json)
    }
}
