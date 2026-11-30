# SPDX-FileCopyrightText: 2026 SyuanTsai
# SPDX-License-Identifier: Apache-2.0

Describe 'Authority-published template integrity' {
    BeforeAll {
        $script:RepositoryRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
    }

    It 'matches all conversion template SHA-256 identities' {
        $expected = [ordered]@{
            'scripts/Invoke-PinnedAuthority.ps1' = 'c8e57af770ed0092576aa0d7f845720251734f73bf8785a631fbe2376aabdb4b'
            '.github/workflows/consumer-gate.yml' = 'bcdbfc8d6851240aad419789990be35efa6a0881d6198bb04662d0e48cafa094'
        }
        foreach ($entry in $expected.GetEnumerator()) {
            (Get-FileHash -LiteralPath (Join-Path $script:RepositoryRoot $entry.Key) -Algorithm SHA256).Hash.ToLowerInvariant() | Should -BeExactly $entry.Value
        }
    }

    It 'always has the permanent workflow and conditionally validates transition' {
        Test-Path -LiteralPath (Join-Path $script:RepositoryRoot '.github/workflows/consumer-gate.yml') -PathType Leaf | Should -BeTrue
        $transition = Join-Path $script:RepositoryRoot '.github/workflows/consumer-gate-transition.yml'
        if (Test-Path -LiteralPath $transition -PathType Leaf) {
            (Get-FileHash -LiteralPath $transition -Algorithm SHA256).Hash.ToLowerInvariant() | Should -BeExactly '61032baf65fd52829e327470253df22d9a832986c6efdbfb3da9d8f7bba4ffac'
        }
    }
}
