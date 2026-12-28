import Byte
import ElevenLabs
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `ElevenLabs.API Tests` {}

extension `ElevenLabs.API Tests` {
    struct Lost: Swift.Error {}

    struct Wire: HTTP.Transport {
        var chunks: [Swift.String]

        func send(_ request: HTTP.Router.Request) async throws(Lost) -> HTTP.Router.Response {
            .init(status: .ok, headers: [], content: chunks.joined().utf8.map(Byte.init(bitPattern:)))
        }

        func stream(_ request: HTTP.Router.Request) async throws(Lost) -> HTTP.Message.Response<AsyncThrowingStream<[Byte], any Swift.Error>> {
            let chunks = chunks
            return .init(
                status: .ok,
                headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "audio/mpeg"))],
                content: AsyncThrowingStream { continuation in
                    for chunk in chunks { continuation.yield(chunk.utf8.map(Byte.init(bitPattern:))) }
                    continuation.finish()
                }
            )
        }
    }

    static func text(_ content: [Byte]) -> Swift.String {
        Swift::String(decoding: content.map(\.bitPattern), as: UTF8.self)
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> ElevenLabs.Path {
        ElevenLabs.Path(
            ElevenLabs.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `speech is given as the audio's bytes`() async throws {
        let audio = try await Self.answering(.ok, "ID3").v1.textToSpeech("voice").convert(.init(), .init(text: "Hello"))

        #expect(Self.text(audio) == "ID3")
    }

    @Test
    func `streamed speech is given a chunk at a time`() async throws {
        let elevenLabs = ElevenLabs.Path(ElevenLabs.API(over: Wire(chunks: ["ID3", "audio"])))
        var chunks: [Swift.String] = []
        for try await chunk in try await elevenLabs.v1.textToSpeech("voice").stream(.init(), .init(text: "Hello")) {
            chunks.append(Self.text(chunk))
        }

        #expect(chunks == ["ID3", "audio"])
    }

    @Test
    func `the description's example of a transcript is read`() async throws {
        let example = #"""
            {"language_code":"en","language_probability":0.98,"text":"Hello world!","words":[{"text":"Hello","start":0,"end":0.5,"type":"word","speaker_id":"speaker_1","logprob":-0.124}]}
            """#
        let file = HTTP.Body.Multipart.File(name: "a.mp3", content: "ID3".utf8.map(Byte.init(bitPattern:)))
        let reply = try await Self.answering(.ok, example).v1.speechToText.create(.init(), .init(modelId: "scribe_v2", file: file))

        guard case .ok(.speechToTextChunkResponseModel(let transcript)) = reply else {
            Issue.record("not read as a transcript of one channel")
            return
        }
        #expect(transcript.text == "Hello world!")
        #expect(transcript.words.map(\.text) == ["Hello"])
    }

    @Test
    func `the description's example of voices is read and written`() async throws {
        let example = try JSON.parse(#"{"voice_id":"a","name":"Rachel","category":"professional"}"#)
        let voice = try ElevenLabs.VoiceResponseModel.coder.parse(json: example)

        #expect(voice.voiceId == "a")
        #expect(voice.name == "Rachel")
        #expect(try ElevenLabs.VoiceResponseModel.coder.json(voice) == example)
    }

    @Test(
        arguments: [
            (#"{"detail":{"status":"unauthorized","message":"Authentication required."}}"#, "unauthorized", "Authentication required."),
            (#"{"detail":[{"loc":["body"],"msg":"field required","type":"missing"}]}"#, nil, "field required"),
            (#"{"error":"dubbing_not_found","message":"There is no dubbing."}"#, "dubbing_not_found", "There is no dubbing."),
            ("Bad Gateway", nil, "Bad Gateway"),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives ElevenLabs' code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let elevenLabs = Self.answering(.badRequest, body)

        await #expect(throws: ElevenLabs.Failure.refused(.badRequest, code: code, reason: reason)) {
            _ = try await elevenLabs.v1.user.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = ElevenLabs.Failure.refused(.badRequest, code: "unauthorized", reason: "no key")
        var response = HTTP.Router.Response(status: .ok)
        try ElevenLabs.Failure.refusal.serialize(failure, into: &response)

        #expect(try ElevenLabs.Failure.refusal.parse(&response) == failure)
    }
}
