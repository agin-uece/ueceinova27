package com.inova27.app.dto.laboratorio;

import com.inova27.app.model.NaturezaLaboratorio;
import jakarta.validation.constraints.Size;

import java.time.LocalTime;
import java.util.Set;

public record LaboratorioCreateDTO(
        String nome,
        String descricao,
        String coordenacao,
        String area,
        String email,
        String site,
        @Size(max = 15, message = "O telefone deve ter no máximo 15 caracteres.")
        String telefone,
        Set<NaturezaLaboratorio> naturezas,
        String curso,
        String centro,
        LocalTime horarioAbertura,
        LocalTime horarioFechamento,
        String urlFoto,
        String localizacao,
        String parcerias,
        String infraestrutura,

        Set<String> tags,
        String instagram,
        String resolucao,
        Integer qtdPessoas,

        Integer qtdMestrando,

        Integer qtdDoutorandos,

        Integer qtdPosDoc
) {}