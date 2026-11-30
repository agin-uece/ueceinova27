package com.inova27.app.model;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.SQLDelete;
import org.hibernate.annotations.SQLRestriction;

import java.time.LocalTime;
import java.util.HashSet;
import java.util.Set;

@Entity
@Table(name = "laboratorios")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@SQLDelete(sql = "UPDATE laboratorios SET ativo = false WHERE id_laboratorio = ?")
@SQLRestriction("ativo = true")
public class Laboratorio {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_laboratorio")
    private Long id;

    @Column(nullable = false)
    private boolean ativo = true;

    @Column(nullable = false, length = 255)
    private String nome;//CRIAR//OK//EDITAR//

    @Column(columnDefinition = "TEXT")
    private String descricao;//CRIAR//OK//EDITAR//

    @Column(length = 255)
    private String coordenacao;//CRIAR//OK//EDITAR//

    @Column(length = 255)
    private String area;//CRIAR//OK//EDITAR//

    @Column(length = 150)
    private String email;//CRIAR//OK//EDITAR//

    @Column(length = 255)
    private String site;//CRIAR//OK//EDITAR//

    @Column(length = 100)
    private String telefone;//CRIAR//OK//EDITAR//

    @ElementCollection(targetClass = NaturezaLaboratorio.class)
    @CollectionTable(name = "laboratorio_natureza", joinColumns = @JoinColumn(name = "laboratorio_id"))
    @Enumerated(EnumType.STRING)
    @Column(name = "natureza")
    private Set<NaturezaLaboratorio> naturezas = new HashSet<>();//CRIAR//OK//EDITAR//

    // Antes era um único campo "vinculado" (curso/centro); o valor antigo foi migrado para "centro"
    @Column(length = 255)
    private String curso;

    @Column(length = 255)
    private String centro;

    private LocalTime horarioAbertura;//CRIAR//OK//EDITAR//

    private LocalTime horarioFechamento;//CRIAR//OK//EDITAR//

    private String urlFoto;//CRIAR//OK//EDITAR//

    @Column(columnDefinition = "TEXT")
    private String localizacao;//CRIAR//OK//EDITAR//

    @Column(columnDefinition = "TEXT")
    private String parcerias;//CRIAR//OK//EDITAR//

    @Column(columnDefinition = "TEXT")
    private String infraestrutura;//CRIAR//OK//EDITAR//

    private Long userInclusaoId;//CRIAR//OK//EDITAR//

    @Enumerated(EnumType.STRING)
    private StatusValidacao status;//CRIAR//OK//EDITAR//

    // 🔹 Tags (coleção simples)
    @ElementCollection
    @CollectionTable(name = "laboratorio_tags", joinColumns = @JoinColumn(name = "laboratorio_id"))
    @Column(name = "tag")
    private Set<String> tags = new HashSet<>();//CRIAR//OK//EDITAR//

    // Sem cascade: excluir um laboratório não pode apagar as pessoas vinculadas a ele
    @OneToMany(mappedBy = "laboratorio")
    private Set<Pessoa> pessoas = new HashSet<>();//CRIAR//NAOO!!

    @ManyToMany(mappedBy = "prestadores")
    private Set<Servico> servicos = new HashSet<>();

    private String instagram;

    private String resolucao;

    private Integer qtdPessoas;

    private Integer qtdMestrando;

    private Integer qtdDoutorandos;

    private Integer qtdPosDoc;

}