# 可选强化验证矩阵

沿用原标准的维度与轮次；采用前说明范围并取得确认。未采用时执行风险相称的普通或标准验证，不宣称完成矩阵。

## 10D/2R Protocol

Use 10D/2R only after user confirmation.

Dimensions:

1. Requirement or change source.
2. PRD or PRD delta synchronization.
3. SPEC or SPEC delta synchronization.
4. Test scope.
5. Positive path.
6. Failure or rollback path.
7. Regression boundary.
8. Documentation or template terminology consistency.
9. Validation evidence persistence.
10. Unfinished item routing.

Rounds:

1. Scope and terminology.
2. Behavior and evidence.

## 20D/5R Protocol

Use 20D/5R only after user confirmation.

Dimensions:

1. Requirement source.
2. PRD synchronization.
3. SPEC synchronization.
4. Design impact.
5. Execution plan.
6. Test scope.
7. Positive path.
8. Failure path.
9. Boundary conditions.
10. Regression range.
11. Data or configuration impact.
12. Permission or security impact.
13. Template terminology consistency.
14. README index-only rule.
15. TEMPLATE no-module-facts rule.
16. Module numbering and naming.
17. Documentation links.
18. Historical terminology or dirty data residue.
19. Validation evidence persistence.
20. Unfinished item routing.

Rounds:

1. Structure.
2. Terminology.
3. Functional.
4. Regression.
5. Evidence.

## Result Rules

- Every matrix cell must be marked `PASS`, `FAIL`, or `N/A`.
- `FAIL` requires cause, fix action, and retest result.
- `N/A` requires a reason.
- Any unrepaired `FAIL` blocks completion.
- Accepted exceptions must be written as risk or pending cleanup.

