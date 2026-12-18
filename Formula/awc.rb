# typed: false
# frozen_string_literal: true
#
# SPDX-License-Identifier: Apache-2.0
# This Homebrew formula is licensed under the Apache License, Version 2.0.
# The downloaded awc CLI binary is proprietary core software distributed free
# of charge as signed local binaries under the Release 1 Option 2 boundary.
# Source release tag: v0.1.0-alpha.2 (commit 44b8ae32189aac6195daf8c91e2746d6b0fb8c52)

require "json"

class Awc < Formula
  desc "Deterministic verification and acceptance control plane CLI"
  homepage "https://useawc.dev"
  version "0.1.0-alpha.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/useawc/awc/releases/download/v0.1.0-alpha.2/awc_0.1.0-alpha.2_darwin_arm64.tar.gz"
      sha256 "17b70bf6ca06be1f67def6f3559b4471833762be5c01c861ade3a2a9f4cb287e"
    end

    on_intel do
      url "https://github.com/useawc/awc/releases/download/v0.1.0-alpha.2/awc_0.1.0-alpha.2_darwin_amd64.tar.gz"
      sha256 "d5f364b47aeb6b4af1412762c44e7d4cb971c90f42ae9a087a2d3435f160dcca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/useawc/awc/releases/download/v0.1.0-alpha.2/awc_0.1.0-alpha.2_linux_arm64.tar.gz"
      sha256 "ca986ed53244da061cba549393aff5085f52c65d5ad0c2e1fae5f6721ea515c2"
    end

    on_intel do
      url "https://github.com/useawc/awc/releases/download/v0.1.0-alpha.2/awc_0.1.0-alpha.2_linux_amd64.tar.gz"
      sha256 "036222c9f7c7a6a73f7de2f41c185682f4055984cc92552b8c1bc0a7de9750ba"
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
