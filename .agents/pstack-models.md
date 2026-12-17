# pstack model configuration. One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit the subagent `model` and spawn a general-purpose subagent). Alias entries in a panel list still count toward its fan-out.
# defaults: 3
# budget: custom (max for deepseek/glm; high for gemini)
feature, refactoring: opencode-go/deepseek-v4.1-flash:max
bug-fix: opencode-go/deepseek-v4.1-flash:max
perf-issue: opencode-go/deepseek-v4.1-flash:max
hillclimb: opencode-go/deepseek-v4.1-flash:max
judgment and prose: antigravity/gemini-4-neon:high
arena runners: opencode-go/deepseek-v4.1-flash:max, opencode-go/glm-5.3-flash:max, opencode-go/glm-5.3:max
arena cross-judge pool: antigravity/gemini-4-neon:high, opencode-go/glm-5.3:max
swarm workers: opencode-go/glm-5.3-flash:max
interrogate reviewers: opencode-go/deepseek-v4.1-flash:max, opencode-go/glm-5.3-flash:max, opencode-go/glm-5.3:max
