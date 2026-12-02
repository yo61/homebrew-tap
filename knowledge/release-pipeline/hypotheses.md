# Release pipeline: hypotheses

Promote to `rules.md` after three confirmations; discard on contradiction.

## A test-bot leg lost to infrastructure stalls a release until someone re-runs it

**Claim:** When one `brew test-bot` matrix job fails for a reason unrelated to
the formula, the bump PR stays a draft indefinitely. `publish-bottles.yaml`
only acts on a test-bot run that concludes `success`, and nothing retries the
run or reports the stall.

**Recovery, if the claim holds:** `gh run rerun <run-id> --failed`. Re-running
only the failed job keeps the run ID, so `gh run download` in the publish job
gets the bottles from both attempts.

**How to recognise it:** the job is `cancelled` with zero steps. The reason is
in the check-run annotations, not the log:
`gh api repos/yo61/homebrew-tap/check-runs/<job-id>/annotations`.

**Confirmations: 1**

- 2026-12-02, PR #158 (jobhound 0.18.14). `test-bot (macos-26)` in run
  46777319395 was cancelled after 15 minutes: "The job was not acquired by
  Runner of type hosted even after multiple attempts", with GitHub's macOS
  arm64 capacity notice. The publish run was skipped and the PR sat as a draft
  for 13 hours. Re-running the failed job produced both bottles and the PR
  merged with no other change.

**Looked at, not counted:**

- 2026-11-12, run 43226931042 (jobhound 0.18.11). The Linux `Build bottle`
  step failed on "Failed to parse JSON response", a transient API error. This
  was the run triggered by the bottle commit, after PR #154 had merged, so
  nothing was waiting on it. It shows infrastructure failures happen on this
  workflow, not that they stall a release.

**Would contradict it:** a bump PR that recovers from an infrastructure
failure without a manual re-run, or a re-run of failed jobs whose publish
fails for want of the first attempt's bottles.

**Open question:** whether an automatic retry is worth adding. One stall in
the recorded history does not justify it yet.
