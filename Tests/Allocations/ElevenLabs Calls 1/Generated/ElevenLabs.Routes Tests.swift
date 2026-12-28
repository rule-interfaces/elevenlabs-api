#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ElevenLabs_Calls_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElevenLabsContracts.API.V2.Voices.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts.API.V2.Voices.List.route) }
        }
    }
#endif
