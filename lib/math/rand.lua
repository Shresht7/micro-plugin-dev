---@meta

---@class rand
rand = {}

rand.Source = {}
rand.Source64 = {}
rand.Rand = {}
rand.Zipf = {}

--- ExpFloat64 returns an exponentially distributed float64 in the range
--- (0, +[math.MaxFloat64]] with an exponential distribution whose rate parameter
--- (lambda) is 1 and whose mean is 1/lambda (1).
--- To produce a distribution with a different rate parameter,
--- callers can adjust the output using:
--- 
--- 	sample = ExpFloat64() / desiredRateParameter
---@return number
function rand.Rand:ExpFloat64() end

--- NormFloat64 returns a normally distributed float64 in
--- the range -[math.MaxFloat64] through +[math.MaxFloat64] inclusive,
--- with standard normal distribution (mean = 0, stddev = 1).
--- To produce a different normal distribution, callers can
--- adjust the output using:
--- 
--- 	sample = NormFloat64() * desiredStdDev + desiredMean
---@return number
function rand.Rand:NormFloat64() end

--- A Source represents a source of uniformly-distributed
--- pseudo-random int64 values in the range [0, 1<<63).
--- 
--- A Source is not safe for concurrent use by multiple goroutines.
---@class rand.Source

---@return integer
function rand.Source:Int63() end

---@param seed integer
function rand.Source:Seed(seed) end

--- A Source64 is a [Source] that can also generate
--- uniformly-distributed pseudo-random uint64 values in
--- the range [0, 1<<64) directly.
--- If a [Rand] r's underlying [Source] s implements Source64,
--- then r.Uint64 returns the result of one call to s.Uint64
--- instead of making two calls to s.Int63.
---@class rand.Source64

---@return integer
function rand.Source64:Int63() end

---@param seed integer
function rand.Source64:Seed(seed) end

---@return integer
function rand.Source64:Uint64() end

--- NewSource returns a new pseudo-random [Source] seeded with the given value.
--- Unlike the default [Source] used by top-level functions, this source is not
--- safe for concurrent use by multiple goroutines.
--- The returned [Source] implements [Source64].
---@param seed integer
---@return rand.Source
function rand.NewSource(seed) end

--- A Rand is a source of random numbers.
---@class rand.Rand

--- New returns a new [Rand] that uses random values from src
--- to generate other random values.
---@param src rand.Source
---@return rand.Rand
function rand.New(src) end

--- Seed uses the provided seed value to initialize the generator to a deterministic state.
--- Seed should not be called concurrently with any other [Rand] method.
---@param seed integer
function rand.Rand:Seed(seed) end

--- Int63 returns a non-negative pseudo-random 63-bit integer as an int64.
---@return integer
function rand.Rand:Int63() end

--- Uint32 returns a pseudo-random 32-bit value as a uint32.
---@return integer
function rand.Rand:Uint32() end

--- Uint64 returns a pseudo-random 64-bit value as a uint64.
---@return integer
function rand.Rand:Uint64() end

--- Int31 returns a non-negative pseudo-random 31-bit integer as an int32.
---@return integer
function rand.Rand:Int31() end

--- Int returns a non-negative pseudo-random int.
---@return integer
function rand.Rand:Int() end

--- Int63n returns, as an int64, a non-negative pseudo-random number in the half-open interval [0,n).
--- It panics if n <= 0.
---@param n integer
---@return integer
function rand.Rand:Int63n(n) end

--- Int31n returns, as an int32, a non-negative pseudo-random number in the half-open interval [0,n).
--- It panics if n <= 0.
---@param n integer
---@return integer
function rand.Rand:Int31n(n) end

--- Intn returns, as an int, a non-negative pseudo-random number in the half-open interval [0,n).
--- It panics if n <= 0.
---@param n integer
---@return integer
function rand.Rand:Intn(n) end

--- Float64 returns, as a float64, a pseudo-random number in the half-open interval [0.0,1.0).
---@return number
function rand.Rand:Float64() end

--- Float32 returns, as a float32, a pseudo-random number in the half-open interval [0.0,1.0).
---@return number
function rand.Rand:Float32() end

--- Perm returns, as a slice of n ints, a pseudo-random permutation of the integers
--- in the half-open interval [0,n).
---@param n integer
---@return integer[]
function rand.Rand:Perm(n) end

--- Shuffle pseudo-randomizes the order of elements.
--- n is the number of elements. Shuffle panics if n < 0.
--- swap swaps the elements with indexes i and j.
---@param n integer
---@param swap fun(i: integer, j: integer)
function rand.Rand:Shuffle(n, swap) end

--- Read generates len(p) random bytes and writes them into p. It
--- always returns len(p) and a nil error.
--- Read should not be called concurrently with any other Rand method.
---@param p integer[]
---@return integer n
---@return any err
function rand.Rand:Read(p) end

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

--- Uint64 returns a pseudo-random 64-bit value as a uint64
--- from the default [Source].
---@return integer
function rand.Uint64() end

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

--- Shuffle pseudo-randomizes the order of elements using the default [Source].
--- n is the number of elements. Shuffle panics if n < 0.
--- swap swaps the elements with indexes i and j.
---@param n integer
---@param swap fun(i: integer, j: integer)
function rand.Shuffle(n, swap) end

--- Read generates len(p) random bytes from the default [Source] and
--- writes them into p. It always returns len(p) and a nil error.
--- Read, unlike the [Rand.Read] method, is safe for concurrent use.
--- 
--- Deprecated: For almost all use cases, [crypto/rand.Read] is more appropriate.
--- If a deterministic source is required, use [math/rand/v2.ChaCha8.Read].
---@param p integer[]
---@return integer n
---@return any err
function rand.Read(p) end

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

--- A Zipf generates Zipf distributed variates.
---@class rand.Zipf

--- NewZipf returns a [Zipf] variate generator.
--- The generator generates values k ∈ [0, imax]
--- such that P(k) is proportional to (v + k) ** (-s).
--- Requirements: s > 1 and v >= 1.
---@param r rand.Rand
---@param s number
---@param v number
---@param imax integer
---@return rand.Zipf
function rand.NewZipf(r, s, v, imax) end

--- Uint64 returns a value drawn from the [Zipf] distribution described
--- by the [Zipf] object.
---@return integer
function rand.Zipf:Uint64() end

