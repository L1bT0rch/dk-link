import Foundation
@testable import DKCore

/// Switches CI sets on runners that cannot do what a test needs.
enum TestEnvironment {
    /// The Intel CI runner is a virtual machine whose paravirtual Metal device
    /// neither computes nor renders reliably: its depth pass differs from the
    /// CPU's by a unit on a handful of pixels from one run to the next. With
    /// this set the GPU checks are skipped; the CPU checks still run.
    static var skipGPU: Bool { ProcessInfo.processInfo.environment["DKLINK_SKIP_GPU_TESTS"] != nil }

    /// The Metal depth decoder, or nil where there is none or GPU tests are off.
    static func metalDecoder() -> UnsafeMutableRawPointer? {
        skipGPU ? nil : openk4a_metal_decoder_create()
    }
}
