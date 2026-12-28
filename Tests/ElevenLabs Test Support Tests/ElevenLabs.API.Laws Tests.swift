import ElevenLabs
import ElevenLabs_Test_Support
import Testing

@Suite struct `ElevenLabs.API.Laws Tests` {}

extension `ElevenLabs.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: ElevenLabs.API.Call = .v1(.voices(.delete(.init(voiceId: "v1"))))
        let api = ElevenLabs.API(sending: { request in
            guard request.target.reference == "/v1/voices/v1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"status":"ok"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try ElevenLabs.API.router.request(for: call).target.reference == "/v1/voices/v1")
        #expect(try ElevenLabs.API.Laws.reads(call))
        #expect(try await ElevenLabs.Path(api).v1.voices("v1").delete().status == "ok")
    }
}
