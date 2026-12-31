*! version 1.0.1  31dec2026  Gorkem Aksaray <aksarayg@tcd.ie>
*! Purge (reduce) Stata memory while preserving the dataset

program purge	
	preserve
	quietly query memory
	capture set segmentsize `r(segmentsize)'
	restore
end
