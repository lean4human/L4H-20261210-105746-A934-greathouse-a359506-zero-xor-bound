-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Arith.Additive.GreathouseA359506XorBound

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    GreathouseA359506Target.IsLeastEnder,
    GreathouseA359506Target.HasZeroXorSequence,
    D5.S3.Arith.Additive.GreathouseA359506XorBound.claim,
    D5.S3.Arith.Additive.GreathouseA359506XorBound.IsLeastEnder,
    D5.S3.Arith.Additive.GreathouseA359506XorBound.HasZeroXorSequence]
    using D5.S3.Arith.Additive.GreathouseA359506XorBound.result
