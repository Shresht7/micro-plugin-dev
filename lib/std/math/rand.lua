---@meta



--- Go math/rand package bindings exposed by Micro.

---@class rand

rand = {}



--- Seed uses the provided seed value to initialize the default Source to a
--- deterministic state. Seed values that have the same remainder when
--- divided by 2³¹-1 generate the same pseudo-random sequence.
--- Seed, unlike the [Rand.Seed] method, is safe for concurrent use.
--- 
--- If Seed is not called, the generator is seeded randomly at program startup.
--- 
--- Prior to Go 1.20, the generator was seeded like Seed(1) at program startup.
--- To force the old behavior, call Seed(1) at program startup.
--- Alternately, set GODEBUG=randautoseed=0 in the environment
--- before making any calls to functions in this package.
--- 
--- Deprecated: As of Go 1.20 there is no reason to call Seed with
--- a random value. Programs that call Seed with a known value to get
--- a specific sequence of results should use New(NewSource(seed)) to
--- obtain a local random generator.
--- 
--- As of Go 1.24 [Seed] is a no-op. To restore the previous behavior set
--- GODEBUG=randseednop=0.
---@param seed integer
function rand.Seed(seed) end

--- Int63 returns a non-negative pseudo-random 63-bit integer as an int64
--- from the default [Source].
---@return integer
function rand.Int63() end

--- Uint32 returns a pseudo-random 32-bit value as a uint32
--- from the default [Source].
---@return integer
function rand.Uint32() end

--- Int31 returns a non-negative pseudo-random 31-bit integer as an int32
--- from the default [Source].
---@return integer
function rand.Int31() end

--- Int returns a non-negative pseudo-random int from the default [Source].
---@return integer
function rand.Int() end

--- Int63n returns, as an int64, a non-negative pseudo-random number in the half-open interval [0,n)
--- from the default [Source].
--- It panics if n <= 0.
---@param n integer
---@return integer
function rand.Int63n(n) end

--- Int31n returns, as an int32, a non-negative pseudo-random number in the half-open interval [0,n)
--- from the default [Source].
--- It panics if n <= 0.
---@param n integer
---@return integer
function rand.Int31n(n) end

--- Intn returns, as an int, a non-negative pseudo-random number in the half-open interval [0,n)
--- from the default [Source].
--- It panics if n <= 0.
---@param n integer
---@return integer
function rand.Intn(n) end

--- Float64 returns, as a float64, a pseudo-random number in the half-open interval [0.0,1.0)
--- from the default [Source].
---@return number
function rand.Float64() end

--- Float32 returns, as a float32, a pseudo-random number in the half-open interval [0.0,1.0)
--- from the default [Source].
---@return number
function rand.Float32() end

--- Perm returns, as a slice of n ints, a pseudo-random permutation of the integers
--- in the half-open interval [0,n) from the default [Source].
---@param n integer
---@return integer[]
function rand.Perm(n) end

--- NormFloat64 returns a normally distributed float64 in the range
--- [-[math.MaxFloat64], +[math.MaxFloat64]] with
--- standard normal distribution (mean = 0, stddev = 1)
--- from the default [Source].
--- To produce a different normal distribution, callers can
--- adjust the output using:
--- 
--- 	sample = NormFloat64() * desiredStdDev + desiredMean
---@return number
function rand.NormFloat64() end

--- ExpFloat64 returns an exponentially distributed float64 in the range
--- (0, +[math.MaxFloat64]] with an exponential distribution whose rate parameter
--- (lambda) is 1 and whose mean is 1/lambda (1) from the default [Source].
--- To produce a distribution with a different rate parameter,
--- callers can adjust the output using:
--- 
--- 	sample = ExpFloat64() / desiredRateParameter
---@return number
function rand.ExpFloat64() end
