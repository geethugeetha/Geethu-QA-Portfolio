# Test Plan – ISOP

## Objective
Validate the documented ISOP planning lifecycle and related project-management, task, document, meeting, role/permission and user-management workflows.

## Scope
Planning initiation; revision request; approval email and external-email tracking; approved projects; activity log; project phases and milestones; Kanban task board; project documents; project meetings and recurrence; role/permission matrix; user management.

## Test types
Functional, positive, negative, boundary, integration, end-to-end, UI, regression and role-based access testing.

## Approach
Derive test conditions from supplied user stories and acceptance criteria. Validate required fields, status transitions, activity logging, attachment handling, filtering, sorting, recurrence scopes, persistence and access control.

## Entry criteria
ISOP QA build deployed; Planning Manager, department, finance and administrator roles available; test projects and CAPEX/OPEX files prepared; email service available for portal-flow tests.

## Exit criteria
All in-scope scenarios executed or dispositioned; critical/high issues resolved or accepted; status transitions and activity records verified; regression completed.

## Assumptions and gaps
Where the source does not define exact field limits, file-size limits, browser matrix or API behavior, those details are not invented and should be confirmed with product/engineering.
