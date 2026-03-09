# Phase Plan: [Phase Name]

> Atomic tasks per wave. Each task = one agent = one commit. Independent tasks in a wave run in PARALLEL.

## Agent reference (React suite)

| Agent | Typical wave |
|-------|--------------|
| tdd_red_agent | 1 (RED) |
| component_agent | 2–3 |
| hook_agent | 2–3 |
| state_agent | 2–3 |
| tailwind_agent | 3 |
| typescript_agent | 2–4 |
| lint_agent | 4–5 |
| review_agent | 5 |
| a11y_agent | 4–5 |

## Wave structure

```xml
<phase name="Phase 1: Foundation" branch="feature/phase-1-foundation">

  <wave number="1" parallel="true" description="RED - failing tests">
    <task id="1.1" agent="tdd_red_agent" skills="vitest-patterns" depends_on="">
      <title>Failing tests for Button component</title>
      <files>src/components/Button/Button.test.tsx</files>
      <verification>pnpm test src/components/Button --run 2>&1 | grep -E "FAIL|0 passed"</verification>
      <commit>test(red): failing Button tests</commit>
    </task>
  </wave>

  <wave number="2" parallel="true" description="Components + types">
    <task id="2.1" agent="component_agent" skills="react-patterns" depends_on="1.1">
      <title>Button component implementation</title>
      <files>src/components/Button/Button.tsx</files>
      <verification>pnpm test src/components/Button --run</verification>
      <commit>feat: Button component</commit>
    </task>
  </wave>

  <wave number="3" parallel="true" description="QA">
    <task id="3.1" agent="lint_agent" depends_on="2.1">
      <title>ESLint/Prettier</title>
      <files>src/components/Button/</files>
      <verification>pnpm lint</verification>
      <commit>style: lint Button</commit>
    </task>
  </wave>

</phase>
```

## Task definitions

Add tasks here following the XML pattern above. Wave 1 = RED (failing tests). Later waves = implementation and QA.
