# Shape

How a file and its comments are laid out.

**NAME THE BLOCK** – A block that needs a comment to say what it does is a function waiting for a name. Extract it; the name replaces the comment.

**THE FIRST SCREEN SAYS WHAT THE FILE IS** – A strategy for code humans maintain, not a hard rule: the first ~50 lines are what an editor shows without scrolling, so they carry what the file holds, can throw and exports; a reader holds a file whole up to ~200 lines. Important = worth that screen: a cheap constant or state cell sits above the functions that read it. Reason: "public first" alone filed a module's state and error below its getters; the screen test says why and how to shape a file for a human reader, where a kinds table cannot.

**A COMMENT IS FOR THE NEXT EDIT, NOT THE LAST ONE** – A comment is a warning to the next editor: keep it only if deleting it could let a bug back in. The story of the last edit — what was wrong, why it changed — belongs in the commit, the spec, or a test, never the file.
