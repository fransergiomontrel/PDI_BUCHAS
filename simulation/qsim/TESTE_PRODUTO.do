onerror {quit -code 1}

# =========================
# LIBS / DESIGN
# =========================

vmap work work

vlog -work work /home/montrel/altera_lite/24.1std/quartus/eda/sim_lib/altera_primitives.v
vlog -work work /home/montrel/altera_lite/24.1std/quartus/eda/sim_lib/220model.v
vlog -work work /home/montrel/altera_lite/24.1std/quartus/eda/sim_lib/sgate.v
vlog -work work /home/montrel/altera_lite/24.1std/quartus/eda/sim_lib/altera_mf.v
vlog -work work /home/montrel/altera_lite/24.1std/quartus/eda/sim_lib/fiftyfivenm_atoms.v

vlog -work work TESTE_PRODUTO.vo
vlog -work work /home/montrel/TESTE_PRODUTO/simulation/qsim/Waveform.vwf.vt

# =========================
# SIMULATION
# =========================

vsim -voptargs="+acc" -t 1ps \
    -L fiftyfivenm_ver \
    -L altera_ver \
    -L altera_mf_ver \
    -L 220model_ver \
    -L sgate_ver \
    work.execucao_produto_vlg_vec_tst

# =========================
# WAVEFORM SETUP (IMPORTANTE)
# =========================

view wave

# limpa qualquer wave antiga
delete wave *

# adiciona sinais automaticamente (baseado no testbench gerado do VWF)
add wave -r sim:/execucao_produto_vlg_vec_tst/i1/*

# também adiciona top-level
add wave -r sim:/execucao_produto_vlg_vec_tst/*

# =========================
# RUN (NÃO FECHA AUTOMATICAMENTE)
# =========================

run -all

# mantém simulação aberta
echo "Simulação finalizada. Use 'quit -f' manualmente se quiser sair."
