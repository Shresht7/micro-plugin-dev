---@meta

--- The BufPane connects the buffer and the window
--- It provides a cursor (or multiple) and defines a set of actions
--- that can be taken on the buffer
--- The ActionHandler can access the window for necessary info about
--- visual positions for mouse clicks and scrolling
---@class BufPane
---@operator unm: BufPane
---@field Buf Buffer Buf is the buffer this BufPane views
---@field Cursor Cursor Cursor is the currently active buffer cursor
---@field DoubleClick boolean Was the last mouse event actually a double click? Useful for detecting triple clicks -- if a double click is detected but the last mouse event was actually a double click, it's a triple click
---@field TripleClick boolean Same here, just to keep track for mouse move events
local BufPane = {}

--- ScrollUp is not an action
---@param n integer
function BufPane:ScrollUp(n) end

--- ScrollDown is not an action
---@param n integer
function BufPane:ScrollDown(n) end

--- ScrollAdjust can be used to shift the view so that the last line is at the
--- bottom if the user has scrolled past the last line.
function BufPane:ScrollAdjust() end

--- ScrollReachedEnd returns true if the view is at the end of the buffer,
--- i.e. the last line of the buffer is in the view.
---@return boolean
function BufPane:ScrollReachedEnd() end

--- MousePress is the event that should happen when a normal click happens
--- This is almost always bound to left click
---@param e EventMouse
---@return boolean
function BufPane:MousePress(e) end

---@param e EventMouse
---@return boolean
function BufPane:MouseDrag(e) end

---@param e EventMouse
---@return boolean
function BufPane:MouseRelease(e) end

--- ScrollUpAction scrolls the view up
---@return boolean
function BufPane:ScrollUpAction() end

--- ScrollDownAction scrolls the view down
---@return boolean
function BufPane:ScrollDownAction() end

--- Center centers the view on the cursor
---@return boolean
function BufPane:Center() end

--- CursorToViewTop moves the cursor to the top of the view,
--- offset by scrollmargin unless at the beginning or end of the file
---@return boolean
function BufPane:CursorToViewTop() end

--- CursorToViewCenter moves the cursor to the center of the view
---@return boolean
function BufPane:CursorToViewCenter() end

--- CursorToViewBottom moves the cursor to the bottom of the view,
--- offset by scrollmargin unless at the beginning or end of the file
---@return boolean
function BufPane:CursorToViewBottom() end

--- MoveCursorUp is not an action
---@param n integer
function BufPane:MoveCursorUp(n) end

--- MoveCursorDown is not an action
---@param n integer
function BufPane:MoveCursorDown(n) end

--- CursorUp moves the cursor up
---@return boolean
function BufPane:CursorUp() end

--- CursorDown moves the cursor down
---@return boolean
function BufPane:CursorDown() end

--- CursorLeft moves the cursor left
---@return boolean
function BufPane:CursorLeft() end

--- CursorRight moves the cursor right
---@return boolean
function BufPane:CursorRight() end

--- WordRight moves the cursor one word to the right
---@return boolean
function BufPane:WordRight() end

--- WordLeft moves the cursor one word to the left
---@return boolean
function BufPane:WordLeft() end

--- SubWordRight moves the cursor one sub-word to the right
---@return boolean
function BufPane:SubWordRight() end

--- SubWordLeft moves the cursor one sub-word to the left
---@return boolean
function BufPane:SubWordLeft() end

--- SelectUp selects up one line
---@return boolean
function BufPane:SelectUp() end

--- SelectDown selects down one line
---@return boolean
function BufPane:SelectDown() end

--- SelectLeft selects the character to the left of the cursor
---@return boolean
function BufPane:SelectLeft() end

--- SelectRight selects the character to the right of the cursor
---@return boolean
function BufPane:SelectRight() end

--- SelectWordRight selects the word to the right of the cursor
---@return boolean
function BufPane:SelectWordRight() end

--- SelectWordLeft selects the word to the left of the cursor
---@return boolean
function BufPane:SelectWordLeft() end

--- SelectSubWordRight selects the sub-word to the right of the cursor
---@return boolean
function BufPane:SelectSubWordRight() end

--- SelectSubWordLeft selects the sub-word to the left of the cursor
---@return boolean
function BufPane:SelectSubWordLeft() end

--- StartOfText moves the cursor to the start of the text of the line
---@return boolean
function BufPane:StartOfText() end

--- StartOfTextToggle toggles the cursor between the start of the text of the line
--- and the start of the line
---@return boolean
function BufPane:StartOfTextToggle() end

--- StartOfLine moves the cursor to the start of the line
---@return boolean
function BufPane:StartOfLine() end

--- EndOfLine moves the cursor to the end of the line
---@return boolean
function BufPane:EndOfLine() end

--- SelectLine selects the entire current line
---@return boolean
function BufPane:SelectLine() end

--- SelectToStartOfText selects to the start of the text on the current line
---@return boolean
function BufPane:SelectToStartOfText() end

--- SelectToStartOfTextToggle toggles the selection between the start of the text
--- on the current line and the start of the line
---@return boolean
function BufPane:SelectToStartOfTextToggle() end

--- SelectToStartOfLine selects to the start of the current line
---@return boolean
function BufPane:SelectToStartOfLine() end

--- SelectToEndOfLine selects to the end of the current line
---@return boolean
function BufPane:SelectToEndOfLine() end

--- ParagraphPrevious moves the cursor to the first empty line that comes before
--- the paragraph closest to the cursor, or beginning of the buffer if there
--- isn't a paragraph
---@return boolean
function BufPane:ParagraphPrevious() end

--- ParagraphNext moves the cursor to the first empty line that comes after the
--- paragraph closest to the cursor, or end of the buffer if there isn't a
--- paragraph
---@return boolean
function BufPane:ParagraphNext() end

--- SelectToParagraphPrevious selects to the first empty line that comes before
--- the paragraph closest to the cursor, or beginning of the buffer if there
--- isn't a paragraph
---@return boolean
function BufPane:SelectToParagraphPrevious() end

--- SelectToParagraphNext selects to the first empty line that comes after the
--- paragraph closest to the cursor, or end of the buffer if there isn't a
--- paragraph
---@return boolean
function BufPane:SelectToParagraphNext() end

--- Retab changes all tabs to spaces or all spaces to tabs depending
--- on the user's settings
---@return boolean
function BufPane:Retab() end

--- CursorStart moves the cursor to the start of the buffer
---@return boolean
function BufPane:CursorStart() end

--- CursorEnd moves the cursor to the end of the buffer
---@return boolean
function BufPane:CursorEnd() end

--- SelectToStart selects the text from the cursor to the start of the buffer
---@return boolean
function BufPane:SelectToStart() end

--- SelectToEnd selects the text from the cursor to the end of the buffer
---@return boolean
function BufPane:SelectToEnd() end

--- InsertNewline inserts a newline plus possible some whitespace if autoindent is on
---@return boolean
function BufPane:InsertNewline() end

--- Backspace deletes the previous character
---@return boolean
function BufPane:Backspace() end

--- DeleteWordRight deletes the word to the right of the cursor
---@return boolean
function BufPane:DeleteWordRight() end

--- DeleteWordLeft deletes the word to the left of the cursor
---@return boolean
function BufPane:DeleteWordLeft() end

--- DeleteSubWordRight deletes the sub-word to the right of the cursor
---@return boolean
function BufPane:DeleteSubWordRight() end

--- DeleteSubWordLeft deletes the sub-word to the left of the cursor
---@return boolean
function BufPane:DeleteSubWordLeft() end

--- Delete deletes the next character
---@return boolean
function BufPane:Delete() end

--- DeleteSelections checks for selections on all cursors and deletes
--- them. It returns true when at least one selection was deleted, and
--- false when there were none, so it can be chained with an action that
--- should only run when no selection was present, for example
--- `DeleteSelections|DeleteWordLeft`.
---@return boolean
function BufPane:DeleteSelections() end

--- IndentSelection indents the current selection
---@return boolean
function BufPane:IndentSelection() end

--- IndentLine moves the current line forward one indentation
---@return boolean
function BufPane:IndentLine() end

--- OutdentLine moves the current line back one indentation
---@return boolean
function BufPane:OutdentLine() end

--- OutdentSelection takes the current selection and moves it back one indent level
---@return boolean
function BufPane:OutdentSelection() end

--- Autocomplete cycles the suggestions and performs autocompletion if there are suggestions
---@return boolean
function BufPane:Autocomplete() end

--- CycleAutocompleteBack cycles back in the autocomplete suggestion list
---@return boolean
function BufPane:CycleAutocompleteBack() end

--- InsertTab inserts a tab or spaces
---@return boolean
function BufPane:InsertTab() end

--- SaveAll saves all open buffers
---@return boolean
function BufPane:SaveAll() end

--- SaveCB performs a save and does a callback at the very end (after all prompts have been resolved)
---@param action string
---@param callback fun()
---@return boolean
function BufPane:SaveCB(action, callback) end

--- Save the buffer to disk
---@return boolean
function BufPane:Save() end

--- SaveAsCB performs a save as and does a callback at the very end (after all prompts have been resolved)
--- The callback is only called if the save was successful
---@param action string
---@param callback fun()
---@return boolean
function BufPane:SaveAsCB(action, callback) end

--- SaveAs saves the buffer to disk with the given name
---@return boolean
function BufPane:SaveAs() end

--- Find opens a prompt and searches forward for the input
---@return boolean
function BufPane:Find() end

--- FindLiteral is the same as Find() but does not support regular expressions
---@return boolean
function BufPane:FindLiteral() end

--- Search searches for a given string/regex in the buffer and selects the next
--- match if a match is found
--- This function behaves the same way as Find and FindLiteral actions:
--- it affects the buffer's LastSearch and LastSearchRegex (saved searches)
--- for use with FindNext and FindPrevious, and turns HighlightSearch on or off
--- according to hlsearch setting
---@param str string
---@param useRegex boolean
---@param searchDown boolean
---@return any
function BufPane:Search(str, useRegex, searchDown) end

--- ToggleHighlightSearch toggles highlighting all instances of the last used search term
---@return boolean
function BufPane:ToggleHighlightSearch() end

--- UnhighlightSearch unhighlights all instances of the last used search term
---@return boolean
function BufPane:UnhighlightSearch() end

--- ResetSearch resets the last used search term
---@return boolean
function BufPane:ResetSearch() end

--- FindNext searches forwards for the last used search term
---@return boolean
function BufPane:FindNext() end

--- FindPrevious searches backwards for the last used search term
---@return boolean
function BufPane:FindPrevious() end

--- DiffNext searches forward until the beginning of the next block of diffs
---@return boolean
function BufPane:DiffNext() end

--- DiffPrevious searches forward until the end of the previous block of diffs
---@return boolean
function BufPane:DiffPrevious() end

--- Undo undoes the last action
---@return boolean
function BufPane:Undo() end

--- Redo redoes the last action
---@return boolean
function BufPane:Redo() end

--- Copy the selection to the system clipboard
---@return boolean
function BufPane:Copy() end

--- CopyLine copies the current line to the clipboard. If there is a selection,
--- CopyLine copies all the lines that are (fully or partially) in the selection.
---@return boolean
function BufPane:CopyLine() end

--- Cut the selection to the system clipboard
---@return boolean
function BufPane:Cut() end

--- CutLine cuts the current line to the clipboard. If there is a selection,
--- CutLine cuts all the lines that are (fully or partially) in the selection.
---@return boolean
function BufPane:CutLine() end

--- Duplicate the selection
---@return boolean
function BufPane:Duplicate() end

--- DuplicateLine duplicates the current line. If there is a selection, DuplicateLine
--- duplicates all the lines that are (fully or partially) in the selection.
---@return boolean
function BufPane:DuplicateLine() end

--- DeleteLine deletes the current line. If there is a selection, DeleteLine
--- deletes all the lines that are (fully or partially) in the selection.
---@return boolean
function BufPane:DeleteLine() end

--- MoveLinesUp moves up the current line or selected lines if any
---@return boolean
function BufPane:MoveLinesUp() end

--- MoveLinesDown moves down the current line or selected lines if any
---@return boolean
function BufPane:MoveLinesDown() end

--- Paste whatever is in the system clipboard into the buffer
--- Delete and paste if the user has a selection
---@return boolean
function BufPane:Paste() end

--- PastePrimary pastes from the primary clipboard (only use on linux)
---@return boolean
function BufPane:PastePrimary() end

--- JumpToMatchingBrace moves the cursor to the matching brace if it is
--- currently on a brace
---@return boolean
function BufPane:JumpToMatchingBrace() end

--- SelectAll selects the entire buffer
---@return boolean
function BufPane:SelectAll() end

--- OpenFile opens a new file in the buffer
---@return boolean
function BufPane:OpenFile() end

--- JumpLine asks the user to enter a line number to jump to
---@return boolean
function BufPane:JumpLine() end

--- Start moves the viewport to the start of the buffer
---@return boolean
function BufPane:Start() end

--- End moves the viewport to the end of the buffer
---@return boolean
function BufPane:End() end

--- PageUp scrolls the view up a page
---@return boolean
function BufPane:PageUp() end

--- PageDown scrolls the view down a page
---@return boolean
function BufPane:PageDown() end

--- SelectPageUp selects up one page
---@return boolean
function BufPane:SelectPageUp() end

--- SelectPageDown selects down one page
---@return boolean
function BufPane:SelectPageDown() end

--- CursorPageUp places the cursor a page up,
--- moving the view to keep cursor at the same relative position in the view
---@return boolean
function BufPane:CursorPageUp() end

--- CursorPageDown places the cursor a page down,
--- moving the view to keep cursor at the same relative position in the view
---@return boolean
function BufPane:CursorPageDown() end

--- HalfPageUp scrolls the view up half a page
---@return boolean
function BufPane:HalfPageUp() end

--- HalfPageDown scrolls the view down half a page
---@return boolean
function BufPane:HalfPageDown() end

--- ToggleDiffGutter turns the diff gutter off and on
---@return boolean
function BufPane:ToggleDiffGutter() end

--- ToggleRuler turns line numbers off and on
---@return boolean
function BufPane:ToggleRuler() end

--- ClearStatus clears the infobar. It is an alias for ClearInfo.
---@return boolean
function BufPane:ClearStatus() end

--- ToggleHelp toggles the help screen
---@return boolean
function BufPane:ToggleHelp() end

--- ToggleKeyMenu toggles the keymenu option and resizes all tabs
---@return boolean
function BufPane:ToggleKeyMenu() end

--- ShellMode opens a terminal to run a shell command
---@return boolean
function BufPane:ShellMode() end

--- CommandMode lets the user enter a command
---@return boolean
function BufPane:CommandMode() end

--- ToggleOverwriteMode lets the user toggle the text overwrite mode
---@return boolean
function BufPane:ToggleOverwriteMode() end

--- Escape leaves current mode
---@return boolean
function BufPane:Escape() end

--- Deselect deselects on the current cursor
---@return boolean
function BufPane:Deselect() end

--- ClearInfo clears the infobar
---@return boolean
function BufPane:ClearInfo() end

--- ForceQuit closes the tab or view even if there are unsaved changes
--- (no prompt)
---@return boolean
function BufPane:ForceQuit() end

--- Quit this will close the current tab or view that is open
---@return boolean
function BufPane:Quit() end

--- QuitAll quits the whole editor; all splits and tabs
---@return boolean
function BufPane:QuitAll() end

--- AddTab adds a new tab with an empty buffer
---@return boolean
function BufPane:AddTab() end

--- PreviousTab switches to the previous tab in the tab list
---@return boolean
function BufPane:PreviousTab() end

--- NextTab switches to the next tab in the tab list
---@return boolean
function BufPane:NextTab() end

--- FirstTab switches to the first tab in the tab list
---@return boolean
function BufPane:FirstTab() end

--- LastTab switches to the last tab in the tab list
---@return boolean
function BufPane:LastTab() end

--- VSplitAction opens an empty vertical split
---@return boolean
function BufPane:VSplitAction() end

--- HSplitAction opens an empty horizontal split
---@return boolean
function BufPane:HSplitAction() end

--- Unsplit closes all splits in the current tab except the active one
---@return boolean
function BufPane:Unsplit() end

--- NextSplit changes the view to the next split
---@return boolean
function BufPane:NextSplit() end

--- PreviousSplit changes the view to the previous split
---@return boolean
function BufPane:PreviousSplit() end

--- FirstSplit changes the view to the first split
---@return boolean
function BufPane:FirstSplit() end

--- LastSplit changes the view to the last split
---@return boolean
function BufPane:LastSplit() end

--- ToggleMacro toggles recording of a macro
---@return boolean
function BufPane:ToggleMacro() end

--- PlayMacro plays back the most recently recorded macro
---@return boolean
function BufPane:PlayMacro() end

--- SpawnMultiCursor creates a new multiple cursor at the next occurrence of the current selection or current word
---@return boolean
function BufPane:SpawnMultiCursor() end

--- SpawnCursorAtLoc spawns a new cursor at a location and merges the cursors
---@param loc Loc
---@return Cursor
function BufPane:SpawnCursorAtLoc(loc) end

--- SpawnMultiCursorUpN is not an action
---@param n integer
---@return boolean
function BufPane:SpawnMultiCursorUpN(n) end

--- SpawnMultiCursorUp creates additional cursor, at the same X (if possible), one Y less.
---@return boolean
function BufPane:SpawnMultiCursorUp() end

--- SpawnMultiCursorDown creates additional cursor, at the same X (if possible), one Y more.
---@return boolean
function BufPane:SpawnMultiCursorDown() end

--- SpawnMultiCursorSelect adds a cursor at the beginning of each line of a selection
---@return boolean
function BufPane:SpawnMultiCursorSelect() end

--- MouseMultiCursor is a mouse action which puts a new cursor at the mouse position,
--- or removes a cursor if it is already there
---@param e EventMouse
---@return boolean
function BufPane:MouseMultiCursor(e) end

--- SkipMultiCursor moves the current multiple cursor to the next available position
---@return boolean
function BufPane:SkipMultiCursor() end

--- SkipMultiCursorBack moves the current multiple cursor to the previous available position
---@return boolean
function BufPane:SkipMultiCursorBack() end

--- RemoveMultiCursor removes the latest multiple cursor
---@return boolean
function BufPane:RemoveMultiCursor() end

--- RemoveAllMultiCursors removes all cursors except the base cursor
---@return boolean
function BufPane:RemoveAllMultiCursors() end

--- None is an action that does nothing
---@return boolean
function BufPane:None() end

---@return boolean
function BufPane:Suspend() end

--- Resize resizes the pane
---@param width integer
---@param height integer
function BufPane:Resize(width, height) end

--- SetTab sets this pane's tab.
---@param t Tab
function BufPane:SetTab(t) end

--- Tab returns this pane's tab.
---@return Tab
function BufPane:Tab() end

---@param size integer
function BufPane:ResizePane(size) end

--- PluginCB calls all plugin callbacks with a certain name and displays an
--- error if there is one and returns the aggregate boolean response.
--- The bufpane is passed as the first argument to the callbacks,
--- optional args are passed as the next arguments.
---@param cb string
---@param ... any
---@return boolean
function BufPane:PluginCB(cb, ...) end

--- OpenBuffer opens the given buffer in this pane.
---@param b Buffer
function BufPane:OpenBuffer(b) end

--- GotoLoc moves the cursor to a new location and adjusts the view accordingly.
--- Use GotoLoc when the new location may be far away from the current location.
---@param loc Loc
function BufPane:GotoLoc(loc) end

--- ID returns this pane's split id.
---@return integer
function BufPane:ID() end

--- SetID sets the split ID of this pane.
---@param i integer
function BufPane:SetID(i) end

--- Name returns the BufPane's name.
---@return string
function BufPane:Name() end

--- ReOpen reloads the file opened in the bufpane from disk
function BufPane:ReOpen() end

--- HandleEvent executes the tcell event properly
---@param event Event
function BufPane:HandleEvent(event) end

--- Bindings returns the current bindings tree for this buffer.
---@return KeyTree
function BufPane:Bindings() end

--- DoKeyEvent executes a key event by finding the action it is bound
--- to and executing it (possibly multiple times for multiple cursors).
--- Returns true if the action was executed OR if there are more keys
--- remaining to process before executing an action (if this is a key
--- sequence event). Returns false if no action found.
---@param e Event
---@return boolean
function BufPane:DoKeyEvent(e) end

---@param e Event
---@return boolean
function BufPane:HasKeyEvent(e) end

--- DoMouseEvent executes a mouse event by finding the action it is bound
--- to and executing it
---@param e MouseEvent
---@param te EventMouse
---@return boolean
function BufPane:DoMouseEvent(e, te) end

--- DoRuneInsert inserts a given rune into the current buffer
--- (possibly multiple times for multiple cursors)
---@param r integer
function BufPane:DoRuneInsert(r) end

--- VSplitIndex opens the given buffer in a vertical split on the given side.
---@param buf Buffer
---@param right boolean
---@return BufPane
function BufPane:VSplitIndex(buf, right) end

--- HSplitIndex opens the given buffer in a horizontal split on the given side.
---@param buf Buffer
---@param bottom boolean
---@return BufPane
function BufPane:HSplitIndex(buf, bottom) end

--- VSplitBuf opens the given buffer in a new vertical split.
---@param buf Buffer
---@return BufPane
function BufPane:VSplitBuf(buf) end

--- HSplitBuf opens the given buffer in a new horizontal split.
---@param buf Buffer
---@return BufPane
function BufPane:HSplitBuf(buf) end

--- Close this pane.
function BufPane:Close() end

--- SetActive marks this pane as active.
---@param b boolean
function BufPane:SetActive(b) end

--- PluginCmd installs, removes, updates, lists, or searches for given plugins
---@param args string[]
function BufPane:PluginCmd(args) end

--- RetabCmd changes all spaces to tabs or all tabs to spaces
--- depending on the user's settings
---@param args string[]
function BufPane:RetabCmd(args) end

--- RawCmd opens a new raw view which displays the escape sequences micro
--- is receiving in real-time
---@param args string[]
function BufPane:RawCmd(args) end

--- TextFilterCmd filters the selection through the command.
--- Selection goes to the command input.
--- On successful run command output replaces the current selection.
---@param args string[]
function BufPane:TextFilterCmd(args) end

--- TabMoveCmd moves the current tab to a given index (starts at 1). The
--- displaced tabs are moved up.
---@param args string[]
function BufPane:TabMoveCmd(args) end

--- TabSwitchCmd switches to a given tab either by name or by number
---@param args string[]
function BufPane:TabSwitchCmd(args) end

--- CdCmd changes the current working directory
---@param args string[]
function BufPane:CdCmd(args) end

--- MemUsageCmd prints micro's memory usage
--- Alloc shows how many bytes are currently in use
--- Sys shows how many bytes have been requested from the operating system
--- NumGC shows how many times the GC has been run
--- Note that Go commonly reserves more memory from the OS than is currently in-use/required
--- Additionally, even if Go returns memory to the OS, the OS does not always claim it because
--- there may be plenty of memory to spare
---@param args string[]
function BufPane:MemUsageCmd(args) end

--- PwdCmd prints the current working directory
---@param args string[]
function BufPane:PwdCmd(args) end

--- OpenCmd opens a new buffer with a given filename
---@param args string[]
function BufPane:OpenCmd(args) end

--- ToggleLogCmd toggles the log view
---@param args string[]
function BufPane:ToggleLogCmd(args) end

--- ReloadCmd reloads all files (syntax files, colorschemes, plugins...)
---@param args string[]
function BufPane:ReloadCmd(args) end

--- ReopenCmd reopens the buffer (reload from disk)
---@param args string[]
function BufPane:ReopenCmd(args) end

--- HelpCmd tries to open the given help page according to the split type
--- configured with the "helpsplit" option. It can be overridden by the optional
--- arguments "-vpslit" or "-hsplit". In case more than one help page is given
--- as argument then it opens all of them with the defined split type.
---@param args string[]
function BufPane:HelpCmd(args) end

--- VSplitCmd opens one or more vertical splits with the files given as arguments
--- If no file is given, it opens an empty buffer in a new split
---@param args string[]
function BufPane:VSplitCmd(args) end

--- HSplitCmd opens one or more horizontal splits with the files given as arguments
--- If no file is given, it opens an empty buffer in a new split
---@param args string[]
function BufPane:HSplitCmd(args) end

--- EvalCmd evaluates a lua expression
---@param args string[]
function BufPane:EvalCmd(args) end

--- NewTabCmd opens one or more tabs with the files given as arguments
--- If no file is given, it opens an empty buffer in a new tab
---@param args string[]
function BufPane:NewTabCmd(args) end

--- ResetCmd resets a setting to its default value
---@param args string[]
function BufPane:ResetCmd(args) end

--- SetCmd sets an option
---@param args string[]
function BufPane:SetCmd(args) end

--- SetLocalCmd sets an option local to the buffer
---@param args string[]
function BufPane:SetLocalCmd(args) end

--- ToggleCmd toggles a toggleable option
---@param args string[]
function BufPane:ToggleCmd(args) end

--- ToggleCmd toggles a toggleable option local to the buffer
---@param args string[]
function BufPane:ToggleLocalCmd(args) end

--- ShowCmd shows the value of the given option
---@param args string[]
function BufPane:ShowCmd(args) end

--- ShowKeyCmd displays the action that a key is bound to
---@param args string[]
function BufPane:ShowKeyCmd(args) end

--- BindCmd creates a new keybinding
---@param args string[]
function BufPane:BindCmd(args) end

--- UnbindCmd binds a key to its default action
---@param args string[]
function BufPane:UnbindCmd(args) end

--- RunCmd runs a shell command in the background
---@param args string[]
function BufPane:RunCmd(args) end

--- QuitCmd closes the main view
---@param args string[]
function BufPane:QuitCmd(args) end

--- GotoCmd is a command that will send the cursor to a certain
--- position in the buffer
--- For example: `goto line`, or `goto line:col`
---@param args string[]
function BufPane:GotoCmd(args) end

--- JumpCmd is a command that will send the cursor to a certain relative
--- position in the buffer
--- For example: `jump line`, `jump -line`, or `jump -line:col`
---@param args string[]
function BufPane:JumpCmd(args) end

--- SaveCmd saves the buffer optionally with an argument file name
---@param args string[]
function BufPane:SaveCmd(args) end

--- ReplaceCmd runs search and replace
---@param args string[]
function BufPane:ReplaceCmd(args) end

--- ReplaceAllCmd replaces search term all at once
---@param args string[]
function BufPane:ReplaceAllCmd(args) end

--- TermCmd opens a terminal in the current view
---@param args string[]
function BufPane:TermCmd(args) end

--- HandleCommand handles input from the user
---@param input string
function BufPane:HandleCommand(input) end

--- OpenLogBuf opens the log buffer from the current bufpane
--- If the current bufpane is a log buffer nothing happens,
--- otherwise the log buffer is opened in a horizontal split
function BufPane:OpenLogBuf() end
