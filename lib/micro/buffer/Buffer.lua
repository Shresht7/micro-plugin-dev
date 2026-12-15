---@meta

--- Buffer stores the main information about a currently open file including
--- the actual text (in a LineArray), the undo/redo stack (in an EventHandler)
--- all the cursors, the syntax highlighting info, the settings for the buffer
--- and some misc info about modification time and path location.
--- The syntax highlighting info must be stored with the buffer because the syntax
--- highlighter attaches information to each line of the buffer for optimization
--- purposes so it doesn't have to rehighlight everything on every update.
--- Likewise for the search highlighting.
---@class Buffer
---@operator unm: Buffer
---@field UndoStack TEStack
---@field RedoStack TEStack
---@field ModTime time.Time Stores the last modification time of the file the buffer is pointing to
---@field Type BufType Type of the buffer (e.g. help, raw, scratch etc..)
---@field Path string Path to the file on disk
---@field AbsPath string Absolute path to the file on disk
---@field Settings table<string,any> Settings customized by the user
---@field LocalSettings table<string,boolean> LocalSettings customized by the user for this buffer only
---@field Suggestions string[]
---@field Completions string[]
---@field CurSuggestion integer
---@field Messages Message[]
---@field ReloadDisabled boolean ReloadDisabled allows the user to disable reloads if they are viewing a file that is constantly changing
---@field HasSuggestions boolean Whether or not suggestions can be autocompleted must be shared because it changes based on how the buffer has changed
---@field Highlighter Highlighter The Highlighter struct actually performs the highlighting
---@field SyntaxDef Def SyntaxDef represents the syntax highlighting definition being used This stores the highlighting rules and filetype detection info
---@field ModifiedThisFrame boolean
---@field Endings FileFormat
---@field StartCursor Loc
---@field OptionCallback fun(option: string, nativeValue: any) OptionCallback is called after a buffer option value is changed. The display module registers its OptionCallback to ensure the buffer window is properly updated when needed. This is a workaround for the fact that the buffer module cannot directly call the display's API (it would mean a circular dependency between packages).
---@field GetVisualX fun(loc: Loc): integer The display module registers its own GetVisualX function for getting the correct visual x location of a cursor when softwrap is used. This is hacky. Maybe it would be better to move all the visual x logic from buffer to display, but it would require rewriting a lot of code.
---@field LastSearch string Last search stores the last successful search
---@field LastSearchRegex boolean
---@field HighlightSearch boolean HighlightSearch enables highlighting all instances of the last successful search
---@field OverwriteMode boolean OverwriteMode indicates that we are in overwrite mode (toggled by Insert key by default) i.e. that typing a character shall replace the character under the cursor instead of inserting a character before it.
local Buffer = {}

--- DoTextEvent runs a text event
---@param t TextEvent
---@param useUndo boolean
function Buffer:DoTextEvent(t, useUndo) end

--- UndoTextEvent undoes a text event
---@param t TextEvent
function Buffer:UndoTextEvent(t) end

--- ApplyDiff takes a string and runs the necessary insertion and deletion events to make
--- the buffer equal to that string
--- This means that we can transform the buffer into any string and still preserve undo/redo
--- through insert and delete events
---@param new string
function Buffer:ApplyDiff(new) end

--- InsertBytes creates an insert text event and executes it
---@param start Loc
---@param text integer[]
function Buffer:InsertBytes(start, text) end

--- MultipleReplace creates a replace text event with multiple deltas and executes it
---@param deltas Delta[]
function Buffer:MultipleReplace(deltas) end

--- Replace deletes from start to end and replaces it with the given string
---@param start Loc
---@param stop Loc
---@param replace string
function Buffer:Replace(start, stop, replace) end

--- Execute a textevent and add it to the undo stack
---@param t TextEvent
function Buffer:Execute(t) end

--- Undo the first event in the undo stack. Returns false if the stack is empty.
---@return boolean
function Buffer:Undo() end

--- UndoOneEvent undoes one event
function Buffer:UndoOneEvent() end

--- Redo the first event in the redo stack. Returns false if the stack is empty.
---@return boolean
function Buffer:Redo() end

--- RedoOneEvent redoes one event
function Buffer:RedoOneEvent() end

function Buffer:RequestBackup() end

function Buffer:CancelBackup() end

--- Backup saves the buffer to the backups directory
---@return any
function Buffer:Backup() end

--- RemoveBackup removes any backup file associated with this buffer
function Buffer:RemoveBackup() end

--- ApplyBackup applies the corresponding backup file to this buffer (if one exists)
--- Returns true if a backup was applied
---@param fsize integer
---@return boolean
---@return boolean
function Buffer:ApplyBackup(fsize) end

--- MarkModified marks the buffer as modified for this frame
--- and performs rehighlighting if syntax highlighting is enabled
---@param start integer
---@param stop integer
function Buffer:MarkModified(start, stop) end

--- DisableReload disables future reloads of this sharedbuffer
function Buffer:DisableReload() end

--- Bytes returns the string that should be written to disk when
--- the line array is saved
---@return integer[]
function Buffer:Bytes() end

--- Substr returns the string representation between two locations
---@param start Loc
---@param stop Loc
---@return integer[]
function Buffer:Substr(start, stop) end

--- LinesNum returns the number of lines in the buffer
---@return integer
function Buffer:LinesNum() end

--- Start returns the start of the buffer
---@return Loc
function Buffer:Start() end

--- End returns the location of the last character in the buffer
---@return Loc
function Buffer:End() end

--- LineBytes returns line n as an array of bytes
---@param lineN integer
---@return integer[]
function Buffer:LineBytes(lineN) end

--- State gets the highlight state for the given line number
---@param lineN integer
---@return State
function Buffer:State(lineN) end

--- SetState sets the highlight state at the given line number
---@param lineN integer
---@param s State
function Buffer:SetState(lineN, s) end

--- SetMatch sets the match at the given line number
---@param lineN integer
---@param m LineMatch
function Buffer:SetMatch(lineN, m) end

--- Match retrieves the match for the given line number
---@param lineN integer
---@return LineMatch
function Buffer:Match(lineN) end

--- Locks the whole LineArray
function Buffer:Lock() end

--- Unlocks the whole LineArray
function Buffer:Unlock() end

function Buffer:GetSuggestions() end

--- Autocomplete starts the autocomplete process
---@param c Completer
---@return boolean
function Buffer:Autocomplete(c) end

---@param c Completer
---@param checkCB fun(arg1: Cursor): boolean
---@return boolean
function Buffer:AutocompleteCB(c, checkCB) end

--- CycleAutocomplete moves to the next suggestion
---@param forward boolean
function Buffer:CycleAutocomplete(forward) end

---@param forward boolean
---@param checkCB fun(arg1: Cursor): boolean
function Buffer:CycleAutocompleteCB(forward, checkCB) end

---@return integer[]
---@return integer
function Buffer:GetWord() end

--- GetArg gets the most recent word (separated by ' ' only)
---@return string
---@return integer
function Buffer:GetArg() end

--- Close removes this buffer from the list of open buffers
function Buffer:Close() end

--- Fini should be called when a buffer is closed and performs
--- some cleanup
function Buffer:Fini() end

--- GetName returns the name that should be displayed in the statusline
--- for this buffer
---@return string
function Buffer:GetName() end

--- SetName changes the name for this buffer
---@param s string
function Buffer:SetName(s) end

--- Insert inserts the given string of text at the start location
---@param start Loc
---@param text string
function Buffer:Insert(start, text) end

--- Remove removes the characters between the start and end locations
---@param start Loc
---@param stop Loc
function Buffer:Remove(start, stop) end

--- FileType returns the buffer's filetype
---@return string
function Buffer:FileType() end

--- ExternallyModified returns whether the file being edited has
--- been modified by some external process
---@return boolean
function Buffer:ExternallyModified() end

--- UpdateModTime updates the modtime of this file
---@return any err
function Buffer:UpdateModTime() end

--- ReOpen reloads the current buffer from disk
---@return any
function Buffer:ReOpen() end

--- RelocateCursors relocates all cursors (makes sure they are in the buffer)
function Buffer:RelocateCursors() end

--- DeselectCursors removes selection from all cursors
function Buffer:DeselectCursors() end

--- RuneAt returns the rune at a given location in the buffer
---@param loc Loc
---@return integer
function Buffer:RuneAt(loc) end

--- WordAt returns the word around a given location in the buffer
---@param loc Loc
---@return integer[]
function Buffer:WordAt(loc) end

--- Shared returns if there are other buffers with the same file as this buffer
---@return boolean
function Buffer:Shared() end

--- Modified returns if this buffer has been modified since
--- being opened
---@return boolean
function Buffer:Modified() end

--- Size returns the number of bytes in the current buffer
---@return integer
function Buffer:Size() end

--- UpdateRules updates the syntax rules and filetype for this buffer
--- This is called when the colorscheme changes
function Buffer:UpdateRules() end

--- ClearMatches clears all of the syntax highlighting for the buffer
function Buffer:ClearMatches() end

--- IndentString returns this buffer's indent method (a tabstop or n spaces
--- depending on the settings)
---@param tabsize integer
---@return string
function Buffer:IndentString(tabsize) end

--- SetCursors resets this buffer's cursors to a new list
---@param c Cursor[]
function Buffer:SetCursors(c) end

--- AddCursor adds a new cursor to the list
---@param c Cursor
function Buffer:AddCursor(c) end

--- SetCurCursor sets the current cursor
---@param n integer
function Buffer:SetCurCursor(n) end

--- GetActiveCursor returns the main cursor in this buffer
---@return Cursor
function Buffer:GetActiveCursor() end

--- GetCursor returns the nth cursor
---@param n integer
---@return Cursor
function Buffer:GetCursor(n) end

--- GetCursors returns the list of cursors in this buffer
---@return Cursor[]
function Buffer:GetCursors() end

--- NumCursors returns the number of cursors
---@return integer
function Buffer:NumCursors() end

--- MergeCursors merges any cursors that are at the same position
--- into one cursor
function Buffer:MergeCursors() end

--- UpdateCursors updates all the cursors indices
function Buffer:UpdateCursors() end

---@param i integer
function Buffer:RemoveCursor(i) end

--- ClearCursors removes all extra cursors
function Buffer:ClearCursors() end

--- MoveLinesUp moves the range of lines up one row
---@param start integer
---@param stop integer
function Buffer:MoveLinesUp(start, stop) end

--- MoveLinesDown moves the range of lines down one row
---@param start integer
---@param stop integer
function Buffer:MoveLinesDown(start, stop) end

--- If there is a brace character (for example '{' or ']') at the given start location,
--- FindMatchingBrace returns the location of the matching brace for it (for example '}'
--- or '['). The second returned value is true if there was no matching brace found
--- for given starting location but it was found for the location one character left
--- of it. The third returned value is true if the matching brace was found at all.
---@param start Loc
---@return Loc
---@return boolean
---@return boolean
function Buffer:FindMatchingBrace(start) end

--- Retab changes all tabs to spaces or vice versa
function Buffer:Retab() end

--- Line returns the string representation of the given line number
---@param i integer
---@return string
function Buffer:Line(i) end

---@param bytes integer[]
---@return integer n
---@return any err
function Buffer:Write(bytes) end

--- UpdateDiff computes the diff between the diff base and the buffer content.
--- The update may be performed synchronously or asynchronously.
--- If an asynchronous update is already pending when UpdateDiff is called,
--- UpdateDiff does not schedule another update.
function Buffer:UpdateDiff() end

--- SetDiffBase sets the text that is used as the base for diffing the buffer content
---@param diffBase integer[]
function Buffer:SetDiffBase(diffBase) end

--- DiffStatus returns the diff status for a line in the buffer
---@param lineN integer
---@return DiffStatus
function Buffer:DiffStatus(lineN) end

--- FindNextDiffLine returns the line number of the next block of diffs.
--- If `startLine` is already in a block of diffs, lines in that block are skipped.
---@param startLine integer
---@param forward boolean
---@return integer
---@return any
function Buffer:FindNextDiffLine(startLine, forward) end

--- SearchMatch returns true if the given location is within a match of the last search.
--- It is used for search highlighting
---@param pos Loc
---@return boolean
function Buffer:SearchMatch(pos) end

---@param m Message
function Buffer:AddMessage(m) end

---@param owner string
function Buffer:ClearMessages(owner) end

function Buffer:ClearAllMessages() end

--- Save saves the buffer to its default path
---@return any
function Buffer:Save() end

--- AutoSave saves the buffer to its default path
---@return any
function Buffer:AutoSave() end

--- SaveAs saves the buffer to a specified path (filename), creating the file if it does not exist
---@param filename string
---@return any
function Buffer:SaveAs(filename) end

---@return any
function Buffer:SaveWithSudo() end

---@param filename string
---@return any
function Buffer:SaveAsWithSudo(filename) end

--- FindNext finds the next occurrence of a given string in the buffer
--- It returns the start and end location of the match (if found) and
--- a boolean indicating if it was found
--- May also return an error if the search regex is invalid
---@param s string
---@param start Loc
---@param stop Loc
---@param from Loc
---@param down boolean
---@param useRegex boolean
---@return Loc[]
---@return boolean
---@return any
function Buffer:FindNext(s, start, stop, from, down, useRegex) end

--- ReplaceRegex replaces all occurrences of 'search' with 'replace' in the given area
--- and returns the number of replacements made and the number of characters
--- added or removed on the last line of the range
---@param start Loc
---@param stop Loc
---@param search regexp.Regexp
---@param replace integer[]
---@param captureGroups boolean
---@return integer
---@return integer
function Buffer:ReplaceRegex(start, stop, search, replace, captureGroups) end

--- Serialize serializes the buffer to config.ConfigDir/buffers
---@return any
function Buffer:Serialize() end

--- Unserialize loads the buffer info from config.ConfigDir/buffers
---@return any
function Buffer:Unserialize() end

---@param reloadFiletype boolean
function Buffer:ReloadSettings(reloadFiletype) end

---@param option string
---@param nativeValue any
function Buffer:DoSetOptionNative(option, nativeValue) end

---@param option string
---@param nativeValue any
---@return any
function Buffer:SetOptionNative(option, nativeValue) end

--- SetOption sets a given option to a value just for this buffer
---@param option string
---@param value string
---@return any
function Buffer:SetOption(option, value) end
