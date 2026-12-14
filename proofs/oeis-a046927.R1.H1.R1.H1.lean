import OMAReductions.R_oeis_a046927_R1_H1_R1
import Mathlib


/-! Each `n ≤ 5000` is settled by an explicit witness; primality is checked by `norm_num`. -/

set_option maxHeartbeats 4000000 in
theorem OMA.solution : OMA.R_oeis_a046927_R1_H1_R1.H1 := by
  intro n h0 h1 hN
  interval_cases n
  · exfalso; revert h1; decide
  · refine ⟨3, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨5, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨7, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨7, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨11, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨13, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨13, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨17, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨19, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨19, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨23, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨23, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨17, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨29, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨31, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨31, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨29, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨37, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨37, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨41, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨43, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨43, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨47, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨47, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨41, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨53, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨53, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨47, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨59, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨61, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨61, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨59, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨67, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨67, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨71, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨73, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨73, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨71, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨79, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨79, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨83, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨83, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨53, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨89, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨89, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨83, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨89, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨97, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨97, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨101, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨103, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨103, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨107, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨109, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨109, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨113, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨113, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨107, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨113, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨103, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨113, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨107, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨127, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨127, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨131, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨131, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨113, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨137, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨139, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨139, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨137, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨139, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨137, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨149, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨151, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨151, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨149, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨157, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨157, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨151, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨163, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨163, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨167, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨167, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨149, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨173, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨173, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨167, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨179, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨181, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨181, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨179, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨181, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨179, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨191, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨193, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨193, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨197, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨199, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨199, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨197, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨199, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨197, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨199, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨211, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨211, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨197, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨211, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨197, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨211, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨223, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨223, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨227, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨229, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨229, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨233, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨233, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨227, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨239, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨241, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨241, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨239, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨241, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨239, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨251, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨251, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨233, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨257, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨257, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨251, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨263, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨263, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨257, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨269, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨271, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨271, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨269, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨277, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨277, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨281, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨283, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨283, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨281, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨283, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨281, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨293, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨293, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨263, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨293, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨283, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨293, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨283, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨307, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨307, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨311, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨313, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨313, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨317, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨317, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨311, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨317, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨307, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨317, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨311, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨331, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨331, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨317, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨337, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨337, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨331, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨337, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨311, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨347, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨349, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨349, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨353, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨353, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨347, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨359, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨359, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨353, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨359, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨367, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨367, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨353, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨373, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨373, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨367, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨379, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨379, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨383, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨383, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨353, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨389, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨389, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨383, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨389, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨397, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨397, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨401, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨401, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨383, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨401, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨409, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨409, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨383, 17, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨409, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨383, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨419, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨421, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨421, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨419, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨421, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨419, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨431, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨433, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨433, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨431, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨439, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨439, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨443, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨443, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨389, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨449, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨449, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨443, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨449, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨457, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨457, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨461, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨463, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨463, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨467, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨467, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨461, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨467, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨457, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨467, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨479, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨479, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨461, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨479, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨487, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨487, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨491, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨491, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨461, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨491, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨499, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨499, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨503, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨503, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨449, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨509, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨509, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨503, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨509, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨499, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨509, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨521, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨523, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨523, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨521, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨523, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨521, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨523, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨457, 41, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨503, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨521, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨541, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨541, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨523, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨547, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨547, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨541, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨547, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨521, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨557, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨557, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨503, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨563, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨563, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨557, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨569, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨571, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨571, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨569, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨577, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨577, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨571, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨577, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨563, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨587, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨587, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨569, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨593, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨593, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨587, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨599, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨601, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨601, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨599, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨607, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨607, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨601, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨613, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨613, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨617, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨619, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨619, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨617, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨619, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨617, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨619, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨631, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨631, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨617, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨631, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨617, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨641, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨643, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨643, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨647, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨647, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨641, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨653, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨653, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨647, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨659, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨661, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨661, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨659, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨661, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨659, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨661, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨673, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨673, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨677, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨677, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨659, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨683, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨683, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨677, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨683, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨691, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨691, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨677, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨691, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨677, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨701, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨701, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨683, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨701, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨709, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨709, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨691, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨709, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨683, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨719, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨719, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨701, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨719, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨727, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨727, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨709, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨733, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨733, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨727, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨739, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨739, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨743, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨743, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨677, 37, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨743, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨751, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨751, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨733, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨757, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨757, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨761, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨761, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨743, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨761, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨769, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨769, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨773, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨773, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨743, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨773, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨751, 17, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨773, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨751, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨787, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨787, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨773, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨787, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨773, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨797, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨797, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨743, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨797, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨787, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨797, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨809, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨811, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨811, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨809, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨811, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨809, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨821, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨823, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨823, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨827, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨829, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨829, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨827, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨829, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨827, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨839, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨839, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨821, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨839, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨829, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨839, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨829, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨853, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨853, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨857, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨859, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨859, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨863, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨863, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨857, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨863, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨853, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨863, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨857, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨877, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨877, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨881, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨883, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨883, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨887, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨887, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨881, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨887, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨877, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨887, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨881, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨883, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨881, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨887, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨907, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨907, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨911, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨911, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨881, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨911, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨919, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨919, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨881, 23, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨919, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨857, 37, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨929, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨929, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨911, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨929, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨937, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨937, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨941, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨941, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨911, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨947, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨947, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨941, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨953, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨953, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨947, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨953, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨919, 23, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨953, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨947, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨967, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨967, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨971, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨971, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨953, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨977, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨977, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨971, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨983, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨983, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨977, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨983, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨991, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨991, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨977, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨997, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨997, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨991, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨997, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨983, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨997, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1009, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1009, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1013, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1013, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨983, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1019, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1021, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1021, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1019, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1021, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1019, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1031, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1033, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1033, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1031, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1039, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1039, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1033, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1039, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1013, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1049, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1051, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1051, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1049, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1051, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1049, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1061, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1063, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1063, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1061, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1069, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1069, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1063, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1069, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1019, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1069, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1063, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1061, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1063, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1087, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1087, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1091, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1093, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1093, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1097, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1097, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1091, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1103, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1103, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1097, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1109, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1109, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1103, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1109, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1117, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1117, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1103, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1123, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1123, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1117, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1129, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1129, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1123, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1129, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1103, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1129, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1123, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1109, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1123, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1129, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1091, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1151, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1153, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1153, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1151, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1153, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1151, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1163, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1163, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1109, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1163, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1171, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1171, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1153, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1171, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1109, 37, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1181, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1181, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1163, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1187, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1187, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1181, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1193, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1193, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1187, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1193, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1201, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1201, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1187, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1201, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1187, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1201, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1213, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1213, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1217, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1217, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1187, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1223, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1223, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1217, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1229, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1231, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1231, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1229, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1237, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1237, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1231, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1237, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1223, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1237, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1249, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1249, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1231, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1249, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1223, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1259, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1259, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1229, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1259, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1249, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1259, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1249, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1231, 23, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1217, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1277, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1279, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1279, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1283, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1283, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1277, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1289, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1291, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1291, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1289, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1297, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1297, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1301, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1303, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1303, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1307, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1307, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1301, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1307, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1297, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1307, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1319, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1321, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1321, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1319, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1327, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1327, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1321, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1327, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1301, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1327, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1321, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1319, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1321, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1327, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1289, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1327, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1321, 17, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1319, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1321, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1327, 17, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1301, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1361, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1361, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1307, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1367, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1367, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1361, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1373, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1373, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1367, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1373, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1381, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1381, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1367, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1381, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1367, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1381, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1303, 47, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1373, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1367, 17, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1399, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1399, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1381, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1399, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1373, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1409, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1409, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1283, 67, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1409, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1399, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1409, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1399, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1423, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1423, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1427, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1429, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1429, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1433, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1433, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1427, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1439, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1439, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1433, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1439, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1447, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1447, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1451, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1453, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1453, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1451, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1459, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1459, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1453, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1459, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1433, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1459, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1471, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1471, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1453, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1471, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1409, 37, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1481, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1483, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1483, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1487, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1489, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1489, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1493, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1493, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1487, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1499, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1499, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1493, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1499, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1489, 11, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1499, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1511, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1511, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1493, 13, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1511, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1489, 17, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1511, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1523, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1523, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1493, 19, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1523, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1531, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1531, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1493, 23, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1531, 5, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1481, 31, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1531, 7, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1543, 2, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
  · refine ⟨1543, 3, ?_, ?_, ?_⟩ <;> norm_num
  · exfalso; revert h1; decide
