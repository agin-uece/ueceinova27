package com.inova27.app.specification.jogo;

import com.inova27.app.dto.jogo.JogoFiltroDTO;
import com.inova27.app.model.Jogo;
import com.inova27.app.model.Plataforma;
import com.inova27.app.model.Protecao;
import com.inova27.app.utils.TextoBuscaUtils;
import org.springframework.data.jpa.domain.Specification;
import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.Join;
import jakarta.persistence.criteria.Predicate;
import jakarta.persistence.criteria.Root;

import java.util.ArrayList;
import java.util.List;

public class JogoSpecification {

    // Construtor privado para ocultar o construtor público implícito (Boa prática do SonarQube para classes utilitárias)
    private JogoSpecification() {
        throw new IllegalStateException("Classe utilitária não deve ser instanciada");
    }

    public static Specification<Jogo> comFiltros(JogoFiltroDTO filtro) {
        return (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            // Delegação para métodos auxiliares reduz drasticamente a complexidade cognitiva
            adicionarFiltroDeTexto(predicates, root, cb, filtro);
            adicionarFiltrosExatos(predicates, root, cb, filtro);
            adicionarFiltrosDeRelacionamento(predicates, root, cb, filtro);

            // Fundamental: Evita resultados duplicados no JSON de retorno
            // causados pelos Joins em coleções (OneToMany e ManyToMany)
            query.distinct(true);

            // Retorna todos os predicados unidos com "AND"
            return cb.and(predicates.toArray(new Predicate[0]));
        };
    }

    private static void adicionarFiltroDeTexto(List<Predicate> predicates, Root<Jogo> root, CriteriaBuilder cb, JogoFiltroDTO filtro) {
        // Filtro por Nome (Busca parcial, ignorando maiúsculas e acentos)
        if (filtro.nome() != null && !filtro.nome().isBlank()) {
            predicates.add(TextoBuscaUtils.contem(cb, root.get("nome"), filtro.nome()));
        }
        // Filtro por Engine (Busca parcial, ignorando maiúsculas e acentos)
        if (filtro.engine() != null && !filtro.engine().isBlank()) {
            predicates.add(TextoBuscaUtils.contem(cb, root.get("engine"), filtro.engine()));
        }
    }

    private static void adicionarFiltrosExatos(List<Predicate> predicates, Root<Jogo> root, CriteriaBuilder cb, JogoFiltroDTO filtro) {
        // Filtros exatos (Enums e Datas)
        if (filtro.genero() != null) {
            predicates.add(cb.equal(root.get("genero"), filtro.genero()));
        }
        if (filtro.dataLancamento() != null) {
            predicates.add(cb.equal(root.get("dataLancamento"), filtro.dataLancamento()));
        }
        if (filtro.tipoJogo() != null) {
            predicates.add(cb.equal(root.get("tipoJogo"), filtro.tipoJogo()));
        }
        if (filtro.estagioDesenvolvimento() != null) {
            predicates.add(cb.equal(root.get("estagioDesenvolvimento"), filtro.estagioDesenvolvimento()));
        }
        if (filtro.faixaEtaria() != null) {
            predicates.add(cb.equal(root.get("faixaEtaria"), filtro.faixaEtaria()));
        }
    }

    private static void adicionarFiltrosDeRelacionamento(List<Predicate> predicates, Root<Jogo> root, CriteriaBuilder cb, JogoFiltroDTO filtro) {
        // ElementCollection (Plataformas) - Busca jogos que contenham ao menos uma das plataformas informadas
        if (filtro.plataformas() != null && !filtro.plataformas().isEmpty()) {
            Join<Jogo, Plataforma> plataformaJoin = root.join("plataformas");
            predicates.add(plataformaJoin.in(filtro.plataformas()));
        }

        // ElementCollection (Linguagens) - Busca parcial dentro da coleção de linguagens
        if (filtro.linguagem() != null && !filtro.linguagem().isBlank()) {
            Join<Jogo, String> linguagemJoin = root.join("linguagens");
            predicates.add(TextoBuscaUtils.contem(cb, linguagemJoin, filtro.linguagem()));
        }

        // Relacionamento OneToMany (Protecoes)
        if (filtro.protecaoId() != null) {
            Join<Jogo, Protecao> protecaoJoin = root.join("protecoes");
            predicates.add(cb.equal(protecaoJoin.get("id"), filtro.protecaoId()));
        }
    }
}