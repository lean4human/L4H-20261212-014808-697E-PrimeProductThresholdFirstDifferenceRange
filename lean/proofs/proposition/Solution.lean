-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Arith.Abundancy.ZelinskyNortonFirstDifference

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro everyThreshold
  unfold wishpool_target_prop at everyThreshold
  exact D5.S3.Arith.Abundancy.ZelinskyNortonFirstDifference.result
    (everyThreshold 2 (by norm_num))
