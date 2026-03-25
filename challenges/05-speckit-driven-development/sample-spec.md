# Sample Specification — Task Manager

Use this as inspiration for your SpecKit challenge. This shows what a good specification looks like.

## Application Overview

A web-based task management application that helps individuals organize their daily work.

## User Stories

### US-1: View Task List
As a user, I want to see all my tasks in a list so that I can understand what needs to be done.

**Acceptance Criteria:**
- Tasks are displayed in a scrollable list
- Each task shows its title, status (todo/in-progress/done), and due date
- Tasks are sorted by due date (nearest first)
- The list updates in real-time when tasks change

### US-2: Create a Task
As a user, I want to create new tasks so that I can track work I need to do.

**Acceptance Criteria:**
- A form allows entering title (required), description (optional), and due date (optional)
- The form validates that a title is provided
- After creating, the task appears in the list immediately
- The form clears after successful creation

### US-3: Update Task Status
As a user, I want to change a task's status so that I can track my progress.

**Acceptance Criteria:**
- Tasks can be moved between three states: Todo → In Progress → Done
- Status changes are persisted immediately
- Visual indicators distinguish the three states (color or icon)

### US-4: Delete a Task
As a user, I want to delete tasks I no longer need so that my list stays clean.

**Acceptance Criteria:**
- Each task has a delete action
- Deletion requires confirmation
- Deleted tasks are removed from the list immediately

### US-5: Filter Tasks
As a user, I want to filter tasks by status so that I can focus on what matters.

**Acceptance Criteria:**
- Filter buttons for: All, Todo, In Progress, Done
- The active filter is visually highlighted
- The count of tasks in each status is shown

## Non-Functional Requirements

- **Performance**: Initial load under 2 seconds
- **Accessibility**: Meets WCAG 2.1 AA standards
- **Responsive**: Works on desktop and mobile screens
- **Persistence**: Data survives page refresh (use localStorage or a backend)
