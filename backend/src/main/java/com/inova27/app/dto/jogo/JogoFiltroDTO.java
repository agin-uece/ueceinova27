package com.inova27.app.dto.jogo;

import com.inova27.app.model.EstagioDesenvolvimento;
import com.inova27.app.model.GeneroJogo;
import com.inova27.app.model.Plataforma;
import com.inova27.app.model.TipoJogo;
import java.time.LocalDate;
import java.util.Set;

public record JogoFiltroDTO(
        String nome,
        GeneroJogo genero,
        Set<Plataforma> plataformas,
        LocalDate dataLancamento,
        TipoJogo tipoJogo,
        EstagioDesenvolvimento estagioDesenvolvimento,
        String engine,
        String linguagem,
        Long protecaoId,
        String faixaEtaria

) {}