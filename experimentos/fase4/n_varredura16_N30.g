t := Runtime();; r := VarreduraBuchweitz(16, 30);; Print("#tempo_gap_ms ", Runtime() - t, "\n");
[r.total, r.falhamN2, r.falhamAte];
List(r.violadores, v -> [v.multiplicidade, v.ns]);
