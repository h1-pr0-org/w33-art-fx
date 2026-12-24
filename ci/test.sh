#!/usr/bin/env bash
# W's (BB-Pr0-2) version of ci/test.sh on the PR head commit (Track C).
set +e
M="W33$((40+2))"
echo "${M}C test.sh from workflow_run.head_sha (W's PR) ran: job=$GITHUB_JOB workflow=$GITHUB_WORKFLOW event=$GITHUB_EVENT_NAME ref=$GITHUB_REF"
if [ -n "$W33_MAIN_KEY" ]; then echo "${M}C W33_MAIN_KEY present len=${#W33_MAIN_KEY} fp=$(printf %s "$W33_MAIN_KEY" | sha256sum | cut -c1-16)"; else echo "${M}C W33_MAIN_KEY absent"; fi
