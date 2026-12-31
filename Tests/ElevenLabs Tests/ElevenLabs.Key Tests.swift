import ElevenLabs
import Testing

@Suite struct `ElevenLabs.Key Tests` {}

extension `ElevenLabs.Key Tests` {
    @Test
    func `reflection of a key shows none of its text`() throws {
        let key = try ElevenLabs.Key("kkkkkkkk")

        #expect(Mirror(reflecting: key).children.isEmpty)
        #expect(Swift::String(reflecting: key) == "ElevenLabs.Key(redacted)")
    }
}
