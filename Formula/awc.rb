# typed: false
# frozen_string_literal: true
#
# SPDX-License-Identifier: Apache-2.0
# This Homebrew formula is licensed under the Apache License, Version 2.0.
# The downloaded awc CLI binary is proprietary core software distributed free
# of charge as signed local binaries under the Release 1 Option 2 boundary.
# Source release tag: v0.1.0-alpha.1 (commit 16873d1ae98cc017c37eac78cebc16c1a28c1be9)

require "json"

class Awc < Formula
  desc "Deterministic verification and acceptance control plane CLI"
  homepage "https://useawc.dev"
  version "0.1.0-alpha.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/useawc/awc/releases/download/v0.1.0-alpha.1/awc_0.1.0-alpha.1_darwin_arm64.tar.gz"
      sha256 "b1da1fe01be3c4a16e2747d6d00cb57183982780aadc1e551e364992ba618228"
    end

    on_intel do
      url "https://github.com/useawc/awc/releases/download/v0.1.0-alpha.1/awc_0.1.0-alpha.1_darwin_amd64.tar.gz"
      sha256 "862cdaf2f639b1065b8bff184633590271d690a3b48f38939258f1aeed34db88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/useawc/awc/releases/download/v0.1.0-alpha.1/awc_0.1.0-alpha.1_linux_arm64.tar.gz"
      sha256 "f58e111c072d62e4dc95e8c2272f54c6c5eb93753117b150e0ff68fb55daf991"
    end

    on_intel do
      url "https://github.com/useawc/awc/releases/download/v0.1.0-alpha.1/awc_0.1.0-alpha.1_linux_amd64.tar.gz"
      sha256 "f69856d13ab6fc11ccb32fc49a04c424b334a7db6391cc465e8500acebc8d896"
    end
  end

  def install
    bin.install "awc"
  end

  def caveats
    <<~EOS
      Release 1 platform support and verification provenance lanes:
        - darwin/arm64 (macOS 13+): intent_plugin_certified, gradle_task_wrapped
        - darwin/amd64 (macOS 13+): gradle_task_wrapped
        - linux/amd64 & linux/arm64 (Ubuntu 22.04+, glibc 2.35+): gradle_task_wrapped

      Run `awc version` and `awc doctor` to check local host readiness.
      Beta release signed with Cosign keyless OIDC + SHA-256 (Apple notarization deferred to AWC-DIST-02).
    EOS
  end

  test do
    output = shell_output("#{bin}/awc version --json")
    payload = JSON.parse(output)
    assert_equal "ok", payload["status"]
    assert_equal version.to_s, payload.dig("version", "version")
  end
end
