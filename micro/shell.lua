---@meta

---@class MicroShell
---@field TermEmuSupported boolean If terminal emulator is supported. Currently supported: Linux, MacOS, Dragonfly, OpenBSD, FreeBSD
shell = {}

--- Runs an executable with the given arguments, and pipes the output (stderr and stdout)
--- of the executable to an internal buffer, which is returned as a string, along with a possible error
---@param name string The command name
---@param ... string[] The arguments
---@return string output
---@return any error The error if it fails
function shell.ExecCommand(name, ...) end

--- Runs a command, same as `ExecCommand`, except this uses micro's argument parser to
--- parse the arguments from the input. For example, `cat 'hello world.txt' file.txt`, will pass two
--- arguments in the `ExecCommand` arguments list (quoting arguments will preserve spaces)
--- @param input string The command line input
--- @return string output
--- @return any error
function shell.RunCommand(input) end

--- Returns a function thatwill run the given shell command and returns its output
---@param input string The command string to execute
---@return fun():(string, any) bgFn The background function
function shell.RunBackgroundShell(input) end

--- Temporarily closes micro and runs the given command in the terminal.
--- If `wait` is true, micro will wait for the user to press enter before returning to text editing
--- If `getOutput` is true, micro will redirect stdout from the command to the returned string
---@param input string The command string to execute
---@param wait boolean If true, micro will wait for the user to press enter before returning to text editing
---@param getOutput boolean If true, micro will redirect stdout from the command to the returned string
---@return string output
---@return any error
function shell.RunInteractiveShell(input, wait, getOutput) end

--- Starts a background job by running the shell on the given command (using `sh -c`).
--- Three callbacks can be provided which will be called when the command generates stdout, stderr or exits.
--- The userargs will be passed to the callbacks, along with the output as the first argument of the callback.
---@param cmd string The command to run
---@param onStdout? fun(output: string, args: any[]) Called on stdout
---@param onStderr? fun(output: string, args: any[]) Called on stderr
---@param onExit? fun(output: string, args: any[]) Called on exit
---@param ... any userargs Passed to callbacks
---@return Job cmd the started command
function shell.JobStart(cmd, onStdout, onStderr, onExit, ...) end

--- Spawns a background job, same as `JobStart`, except it doesn't run the command through the shell and instead
--- takes as input the list of arguments.
---@param cmd string The command to run
---@param cmdArgs string[] The command arguments
---@param onStdout? fun(output: string, args: any[])
---@param onStderr? fun(output: string, args: any[])
---@param onExit? fun(output: string, args: any[])
---@param ... any userargs Passed to callbacks
---@return Job
function shell.JobSpawn(cmd, cmdArgs, onStdout, onStderr, onExit, ...) end

--- Kills a job
---@param job Job The job to stop
function shell.JobStop(job) end

--- Sends some data to a job's stdin
---@param job Job The job to send data to
---@param data string The data to send to the job
function shell.JobSend(job, data) end

--- Starts a terminal emulator from a given BufPane with the input command.
---@param bp BufPane The buffer pane to attach the terminal to
---@param input string The command to run
---@param wait boolean If true, it will wait for the user to exit by pressing enter once the executable has terminated
---@param getOutput boolean If true, it will redirect the stdout of the process to a pipe, which will be passed to the callback
---@param callback? fun(out: string, userargs: any[]) Called when output is ready
---@param userargs? any[] List of arguments for the callback
---@return any err Error if something went wrong
function shell.RunTermEmulator(bp, input, wait, getOutput, callback, userargs) end
