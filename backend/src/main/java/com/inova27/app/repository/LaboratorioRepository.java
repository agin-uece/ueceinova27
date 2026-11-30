package com.inova27.app.repository;

import com.inova27.app.model.Laboratorio;
import com.inova27.app.model.StatusValidacao;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface LaboratorioRepository extends JpaRepository<Laboratorio, Long>, JpaSpecificationExecutor<Laboratorio> {

    boolean existsByNomeIgnoreCase(String nome);

    boolean existsByNomeIgnoreCaseAndIdNot(String nome, Long id);

    List<Laboratorio> findByStatus(StatusValidacao status);

    List<Laboratorio> findByUserInclusaoId(Long userInclusaoId);

    // Laboratórios ativos e aprovados que ainda não aparecem na busca semântica (ex.: inseridos direto por SQL)
    @Query(value = """
            SELECT l.id_laboratorio FROM laboratorios l
            WHERE l.ativo AND l.status = 'APROVADO' AND NOT EXISTS (
                SELECT 1 FROM busca_semantica b WHERE b.entidade = 'laboratorios' AND b.id_origem = l.id_laboratorio)
            ORDER BY l.id_laboratorio
            """, nativeQuery = true)
    List<Long> findIdsSemIndiceSemantico();

}