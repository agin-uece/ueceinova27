package com.inova27.app.dto.servico;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import java.util.Set;

public record ServicoCreateDTO(
        @NotBlank(message = "O nome do serviço é obrigatório")
        @Size(max = 150)
        String nome,
        Set<Long> prestadoresIds,
        String areaAtuacao,
        String descricao,
        String contato,
        String email,
        String telefone
) {}