"""Run existing gameplay suite with deterministic cloned cold-start state.
Only test setup is accelerated; all tested gameplay routines execute actual machine code.
"""
import copy,runpy,check_binary as m
boot=m.fresh(); other=m.fresh()
assert boot.__dict__==other.__dict__
m.fresh=lambda:copy.deepcopy(boot)
runpy.run_path('check_new_gameplay.py',run_name='__main__')
