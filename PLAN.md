# Open Work

Small findings and bug fixes that are left after the stabilization. Remove a step when it's done, as the history is in git. New features belong to [ROADMAP.md](ROADMAP.md).

## How we work

- One commit per step.
- After each step: stop, review, and only commit and continue when told to.
- Each bug fix brings a test that fails without it.
- A step is done when its "Done when" holds and the full test suite passes in Debug with sanitizers.
- Steps marked **(tried)** worked in a throwaway prototype. The real change still has to be written properly.

## Findings

- [ ] **1. Report output that can't be written completely (tried)**
  - Problem: `write_output` never checks whether writing worked. With a full disk, the file is empty or cut off, but the compiler still exits with 0. `arkoi -c -o /dev/full program.ark` shows it.
  - Fix: close the file after writing, and report `UnwritableFile` if anything failed.
  - Files: `src/arkoi_language/utils/driver.cpp`
  - Done when: writing to `/dev/full` gives `E0002` and exits with 1.
- [ ] **2. Reject several outputs with the same path (tried)**
  - Problem: the later output silently replaces the earlier one, for example in `arkoi -a program.ark program.txt` or `arkoi --emit-il -o program.il program.ark`.
  - Fix: compare the output paths before anything is written, and add a report with a new error code.
  - Files: `src/main.cpp`, `include/arkoi_language/utils/reports.hpp`
  - Done when: both commands give an error and write nothing.
- [ ] **3. Clean up when a program is interrupted during `--run` (tried)**
  - Problem: Ctrl-C also ends the compiler, so its temporary directory is left behind.
  - Fix: ignore `SIGINT` and `SIGQUIT` in the compiler while it waits for the program, but not in the program itself.
  - Files: `src/arkoi_language/utils/driver.cpp`
  - Done when: Ctrl-C ends the program, the compiler exits with 130, and no temporary directory is left.
- [ ] **4. Accept every source path in the debug information (tried)**
  - Problem: `{:?}` writes bytes that aren't valid UTF-8 as `\x{e4}`, which `as` rejects, so such a path is reported as a bug in the compiler. Control characters become `\u{1}`, which `as` accepts, but the debug information then contains a wrong path.
  - Fix: only escape `"`, `\` and control characters, the last ones as octal numbers with three digits.
  - Files: `src/arkoi_language/x86_64/generator.cpp`
  - Done when: a source with a Latin-1 name compiles, and the debug information contains the right path for it and for one with a control character.
- [ ] **5. Handle UTF-8 safely in the scanner (tried)**
  - Problem: the scanner reads single bytes, so `ä` is reported twice and `€` three times, and only as a "non-ASCII character".
  - A text literal can contain any byte, and `Token::describe` quotes it as written (e.g. "Unexpected text literal …"). An invalid byte makes such a message invalid UTF-8, and a control character reaches the terminal.
  - Fix:
    - Read the whole character with `pretty_diagnostics::utf8_size`, which returns 0 for an invalid one.
    - Show it with `std::format("{:?}", ...)`, which escapes invalid bytes. This replaces `describe_char`, but uses double quotes.
    - Skip the whole character after an error, instead of one byte.
    - Escape invalid bytes and control characters in the text literal that `Token::describe` quotes, but keep its quotes and escape sequences as written.
  - A label for the whole character is drawn too wide (`╰┴─▶` for `ä`), so `pretty_diagnostics` must be fixed before the span can cover all bytes.
  - Done when: `ä`, `€` and an invalid byte each give a single error, and the message is always valid UTF-8 without control characters, also for a text literal that contains them.
