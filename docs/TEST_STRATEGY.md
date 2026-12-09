> **TEMPLATE.** Replace this file's content with your project's. The explanation in this box tells you
> what belongs here and why the workflow needs it; delete the box when the file is filled.

# Test strategy

## What this file is for
How the application is tested: the test layers, the commands, what each layer must cover and what counts
as evidence. The coder follows it in every story, the reviewer checks MRs against it, and the coder
instructions point here for the test command to run before finishing.

## What belongs here
- **Test layers:** for example unit, integration, end-to-end; what each layer covers and what it does not.
- **Commands:** the exact command for a focused run (one module, one test class) and for the full
  verification, and where to run them.
- **Naming and placement:** where tests live and how they are named (name tests for behavior).
- **Test data:** fixtures, test databases, how to keep them small and stable.
- **Coverage policy:** a target if you have one, and whether it is a warning or a gate.
- **Limits:** what cannot be tested automatically and how it is verified instead.

## Rules for the content
- Every command is copy-ready and was run at least once.
- A green suite alone does not prove that required behavior is correct; the reviewer checks the test
  diff and the acceptance evidence.
- Changed or weakened assertions need a stated reason in the MR.
- Numbered sections, so stories and review comments can cite them.
