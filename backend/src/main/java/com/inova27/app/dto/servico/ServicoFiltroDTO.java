package com.inova27.app.dto.servico;

public record ServicoFiltroDTO(
        Long laboratorioId,
        String areaAtuacao,
        String nome
) {}