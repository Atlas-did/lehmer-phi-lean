from pathlib import Path

root=Path('D:/MathResearch')
fc=root/'lean/formal-conjectures/formal-conjectures-main'
core=(fc/'DefectCertificate.lean').read_text(encoding='utf-8').split('\n',1)[1]
data=(fc/'DefectCertificateData.lean').read_text(encoding='utf-8').split('\n',1)[1]
data=data.replace('set_option maxRecDepth 100000\n', '').replace('set_option maxHeartbeats 2000000\n', '')
data=data.replace('defect_check_', 'c')
data=data.replace('theorem c', 'set_option maxRecDepth 100000 in\ntheorem c')
data=data.replace('  refine ⟨?_, ?_, ?_⟩\n  · norm_num [value]\n  · norm_num [valid]\n  · decide',
                  '  exact ⟨by norm_num [value], by norm_num [valid], by decide⟩')
out=['import OMAReductions.R_mo_181683_R2', '',
     '-- Finite defect range, proved with kernel-checked factorization certificates.',
     '-- Credit: @Atlas-did', core, data,
     'set_option maxRecDepth 100000 in',
     'set_option maxHeartbeats 20000000 in',
     'theorem OMA.solution : OMA.R_mo_181683_R2.H1 := by',
     '  intro h d hh hmax hd hbound ha hb',
     '  have hh0 : 0 ≤ h := by omega',
     '  lift h to ℕ using hh0 with h heq',
     '  have hlo : 1 ≤ h := by omega',
     '  have hhi : h ≤ 2048 := by omega',
     '  interval_cases h']
for h in range(1,2049):
    if h == 2:
        out += ['  · have dup : d ≤ 21 := by norm_num at hbound; omega',
                '    interval_cases d <;> norm_num at *']
    else:
        out += [f'  · exact DefectCertificate.sound c{h} d hd hb ha']
path=root/'repos/platform-repo/open-math-agents-main/proofs/mo-181683.R2.H1.lean'
path.write_text('\n'.join(out)+'\n',encoding='utf-8')
print(path, path.stat().st_size)
