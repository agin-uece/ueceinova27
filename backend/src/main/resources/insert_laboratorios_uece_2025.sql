-- =============================================================================
-- SCRIPT DE INSERÇÃO: MAPEAMENTO DE LABORATÓRIOS DA UECE (2025)
-- Banco de Dados: PostgreSQL (inova27)
-- Tabelas afetadas: public.laboratorios, public.laboratorio_natureza, public.laboratorio_tags
-- Total de laboratórios únicos: 63
--   (A Linha 11 da planilha foi omitida por ser envio duplicado anterior do LEPECBIO - Linha 63)
--
-- Observação: Caso ocorra qualquer erro durante a execução, toda a transação
-- será desfeita automaticamente (ROLLBACK implícito do bloco BEGIN..COMMIT).
-- =============================================================================

BEGIN;

-- [01/63] (Planilha Linha 01) Laboratório de Tradução Especialuzada - LETRAFIL
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Tradução Especialuzada - LETRAFIL',
        'Tradução de textos de Filosofia.

Outras competências e atividades: Realizamos revisão de traduções. Produção de artigos, capítulos de livro, livros, trabalhos acadêmicos a partir dos textos traduzidos.',
        'Prof. Dr. Emanuel Angelo da Rocha Fragoso (Lattes: https://lattes.cnpq.br/4962018454020672)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'rocha.fragoso@uece.br',
        'https://benedictusdespinoza.pro.br/index.html',
        NULL,
        'WhatsApp: (85)986411957',
        'Curso de Filosofia',
        'Centro de Humanidade',
        '15:30:00'::time,
        '17:30:00'::time,
        NULL,
        'CH-CCLin-sala do Ladofil',
        'Com o periódivo Revista Conatus.',
        'Dois computadores desktop. Utilizamos também nossos dispositivos pessoais para a execução dos trabalhos.',
        NULL,
        18, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Tradução Especialuzada - LETRAFIL')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação'), ('Humanidades'), ('Filosofia'), ('Ética e Política')) AS t(tag);

-- [02/63] (Planilha Linha 02) Laboratório de Simulação e Modelagem Computacional (LSMC)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Simulação e Modelagem Computacional (LSMC)',
        'Atualmente, investigamos as propriedades estruturais, eletrônicas e vibracionais de compostos orgânicos moleculares, com foco em ingredientes farmacêuticos ativos (IFAs), que constituem a base de medicamentos de interesse estratégico para a indústria farmacêutica. Aprofundar o entendimento dessas propriedades é essencial para otimizar a estabilidade, eficácia e desempenho dos fármacos em nível molecular. No âmbito do ensino, desenvolvemos manuais didáticos que incorporam experimentos virtuais por meio do Laboratório de Simulação e Modelagem Computacional (LSMC). Esses materiais são elaborados com base na plataforma PhET e na biblioteca gráfica VPython, buscando enriquecer o ensino de física por meio de metodologias práticas e interativas, voltadas à formação de professores e à popularização da ciência.

Outras competências e atividades: O laboratório também atua com simulações DFT, análise de propriedades físico-químicas, cristallográficas, desenvolvimento de scripts científicos e projetos interdisciplinares voltados a materiais funcionais',
        'Prof. Dr. José Gadelha da Silva Filho (Lattes: http://lattes.cnpq.br/8020548021826846)',
        'Ciências Exatas e da Terra',
        'gadelha.filho@uece.br',
        NULL,
        NULL,
        'WhatsApp: (99)99120-2536/ Fixo: (88) 3445-1039',
        NULL,
        'Faculdade de Educação, Ciências e Letras do Sertão Central - FECLESC',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Atualmente esses computadores se encontram de forma improvisada no espaço destinado ao LASCAM, gentilmente cedido pelo coordenador do laboratório (prof. Gilberto Dantas).',
        'Colaboramos com professores do Programa de Pós-Graduação em Fisica da UFPA e com professores do Programa de Pós-Graduação em Ciências dos Materiais da UFMA | O Laboratório possui parceria com o Laboratório de Espectroscopia Raman (LER) da Universdiade Federal do Maranhão - Campus Imperatriz.',
        'A infraestrutura do laboratório conta com:

04 Computadores Razor (Linha Lean): AMD® Ryzen™ 7 5700G (8 núcleos, 16 threads, 3.8GHz, turbo até 4.6GHz, cache de 16MB) 32GB DDR4 3200MHz (2x16GB) Non-ECC; SSD M.2 PCIe 3.0 X4 NVMe 500GB (Workstation Class, até 2100MB/s leitura, 1700MB/s gravação) e HDD 1TB 7200RPM SATA III

01 Computador Razor (Linha Prodigy - Alto Desempenho): Intel® Core™ i9-14900K (24 núcleos, 32 threads, 3.0GHz, turbo até 6.0GHz, cache de 32MB); Nvidia® Quadro™ RTX A4500 (20GB, 7168 CUDA cores); 128GB DDR5 4800MHz (4x32GB); SSD M.2 PCIe 4.0 X4 NVMe 2TB (Workstation Class, até 7100MB/s leitura, 5800MB/s gravação)',
        NULL,
        7, 0, 2, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Simulação e Modelagem Computacional (LSMC)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Nanotecnologia e Novos Materiais'), ('Educação')) AS t(tag);

-- [03/63] (Planilha Linha 03) LABORATÓRIO DE PESQUISAS E PRÁTICAS INTERDISCIPLINARES EM EDUCAÇÃO, SAÚDE E DESENVOLVIMENTO SUSTENTÁVEL (LAPIS)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABORATÓRIO DE PESQUISAS E PRÁTICAS INTERDISCIPLINARES EM EDUCAÇÃO, SAÚDE E DESENVOLVIMENTO SUSTENTÁVEL (LAPIS)',
        '• As atividades de pesquisa:
o Realizar reuniões de estudo e pesquisa entre os alunos da graduação, pós-graduação e demais membros do laboratório.
o Treinar e capacitar pessoas de diferentes áreas de formação e atuação, com intuito de formar novos pesquisadores e profissionais que atuem de forma interdisciplinar ou intersetorial na Saúde e Educação.
o Desenvolver tecnologias educacionais, de educação em saúde, avaliação educacional e em saúde (cartilhas, guias práticas, vídeos, entre outras) que foquem nas temáticas abordadas pelos membros do LaPIS.
o Promover, participar e realizar eventos científicos e profissionais, para interação entre pesquisadores nacionais, internacionais e os integrantes do LaPIS;
o Desenvolver e publicar estudos científicos em congressos científicos e revistas revisadas por pares.
o Apoiar os órgãos e instituições (ex. Secretaria Municipal de Educação e Saúde) nas tomadas de decisão e planejamento e avalição de políticas, programas e ações que envolvem a Educação, Saúde e Desenvolvimento Sustentável.

• As atividades de extensão:
o Realizar e apoiar ações de extensão (palestras, oficinas, cursos de curta duração, entre outros) para que gestores e profissionais dos setores de Saúde, Educação e áreas afins possam aprimorar os conhecimentos e práticas baseados nas melhores evidências científicas e experiências exitosas disponíveis.
o Cursos e atividades em eventos institucionais (por exemplo, Semana Universitária) para a comunidade interna e externa interessada em conhecer e desenvolver tecnologias voltadas ao escopo do LaPIS.
o Desenvolver estratégias de comunicação em saúde baseadas em evidências cientificas para diferentes atores da sociedade: profissionais formados e em formação, gestores, usuários, instituições e a população em geral.

• Atividades em associação com a pós-graduação.

o Assessoria aos programas de Pós-graduação na realização de disciplinas optativas e oficinas tenham ementa voltada à interdisciplinaridade na Educação, Saúde e Desenvolvimento Sustentável;

o Apoio técnico aos projetos de pesquisa dos programas de Pós-graduação do Centro de Ciências da Saúde e de outros centros e faculdades da UECEque envolvem a interdisciplinaridade na Educação, Saúde e Desenvolvimento Sustentável;

o Orientações de Mestres, Doutores e Pós-Doutores em estudos voltados à interdisciplinaridade na Educação, Saúde e Desenvolvimento Sustentável dentro do Programa de Pós-graduação em Saúde Coletiva (PPSAC/UECE), Programa de Pós-graduação em Educação (PPGE/UECE) e outros programas parceiros.

Outras competências e atividades: O LaPIStem a missão de se tornar um espaço de referência no estado do Ceará em estudos, pesquisas e práticas que fomentem a interlocução e indissociabilidade entre Educação, Saúde e Desenvolvimento Sustentável. Para tanto, o LaPIS fomenta atividades de formação de recursos humanos, realização de estudos e pesquisas científicas, produção técnica-científica e atividades extensionistas que no campo da Saúde Coletiva, Educação e áreas afins.',
        'Valter Barbosa Filho (Lattes: http://lattes.cnpq.br/1816764426628735)',
        'Ciências da Saúde',
        'valter.filho@uece.br',
        'https://www.uece.br/ppsac/home/servicos-e-informativos/laboratorios/',
        NULL,
        '085996633408',
        'Educação Física',
        'Centro de Ciências da Saúde (CCS)',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Av. Dr. Silas Munguba, 1700 - Parangaba, Fortaleza - CE, 60714-242, NUPEINSC, segundo andar.',
        'Parceiros de outras instituições para pesquisa:
Emanoel Avelar Muniz (IFCE)
Magna Leilane da Silva (IFCE)
Adriano Barros Carneiro (IFCE)
Leandro Araujo de Sousa(IFCE)
Adilson Marques (Universidade de Lisboa, Portugal)
João Martins (Universidade de Lisboa, Portugal)
Miguel Peralta (Universidade de Lisboa, Portugal)
Daniel Eduardo Ríos Muñoz (Chile)
Leandro da Silva Almeida (Portugal)
Tsitsi Roselene Bwetenga (Zimbabue)


Parceiros de Programas de Pós Graduação (programas onde os coordenadores e pesquisadores atuam e que seus discentes e docentes participam diretamente das atividades do laboratório):
o Programa de Pós-graduação em Saúde Coletiva (PPSAC/UECE)
o Programa de Pós-graduação em Educação (PPGE/UECE)
o Mestrado Profissional de Gestão em Saúde (MEPGES-UECE)
o Programa de Mestrado em Educação Física em Rede Nacional (PROEF – Polo IFCE) | Convênios em projetos de pesquisa, para cotutela com a Universidade de Coruna, Espanha, e a Universidade de Lisboa (pesquisadores colaboradores de projetos de pesquisa).',
        '- Sala para reuniões;
- Mesa para reuniões;
- Cadeiras para uso na sala;
- Quadro branco;
- Datashow;
- Computadores.
- Armário-biblioteca
- Impressoras multifuncional (copiadora e scanner)',
        NULL,
        45, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABORATÓRIO DE PESQUISAS E PRÁTICAS INTERDISCIPLINARES EM EDUCAÇÃO, SAÚDE E DESENVOLVIMENTO SUSTENTÁVEL (LAPIS)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Educação')) AS t(tag);

-- [04/63] (Planilha Linha 04) Laboratório de Eletrofisiologia (LEF)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Eletrofisiologia (LEF)',
        'O Laboratório de Eletrofisiologia desenvolve pesquisas que visam compreender as alterações na excitabilidade e condutibilidade nervosa produzidas por doenças crônicas, como o Diabetes Mellitus. Adicionalmente, investigamos o efeito de óleos essenciais extraídos de plantas da Caatinga nordestina e de seus principais constituintes sobre essas alterações.',
        'Prof. Dr. José Henrique Leal Cardoso (Emérito)/Profa. Dra. Kerly Shamyra da Silva Alves (Lattes: http://lattes.cnpq.br/3675184875556882 / http://lattes.cnpq.br/7139414606610950)',
        'Ciências Biológicas, Engenharia / Tecnologia',
        'kerly.shamyra@uece.br',
        'https://www.uece.br/iscb/lef/',
        NULL,
        'WhatsApp: (85)98832-2589/ Fixo (85) 3101-9814',
        'Programa de Pós-Graduação em Ciências Fisiológicas, RENORBIO',
        'Instituto Superior de Ciências Biomédicas (ISCB)',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus do Itaperi, Prédio do Instituto Superior de Ciências Biomédicas (ISCB), 1º andar',
        'Colaboramos com a Indústria Farmacêutica em pesquisas que visam o desenvolvimento de novos fármacos. | Sim, o LEF mantém colaboração com pesquisadores nacionais da UFRJ, UFMG e USP, além de colaboração com pesquisadores internacionais de Universidades Americanas.',
        'O LEF dispõe de uma área de 110 m2 e é equipado com dois sistemas para experimentos de patch clamp, dois para registro eletrofisiológico intracelular e três para registro extracelular (2 para registro em nervo isolado e 1 para registro de eletrocardiograma). Cada um destes sistemas está completo, dispondo de amplificadores, estimuladores, isoladores de estímulo, conversor analógico digital e microscópios. O LEF dispõe ainda de sistema para realização integrada de eletrofisiologia intracelular ou patch clamp com imunofluorescência. O LEF dispõe de estrutura e aparelhagem para RT-PCR e, ainda, de uma sala para dissociação e cultura de células com 21 m2.',
        NULL,
        27, 3, 8, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Eletrofisiologia (LEF)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Fármacos'), ('Biotecnologia')) AS t(tag);

-- [05/63] (Planilha Linha 05) Laboratório de Redes de Computadores e Segurança (Larces)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Redes de Computadores e Segurança (Larces)',
        'Privacidade de Dados, Internet das Coisas, IA Aplicada, Analise de Desempenho, Sistemas em Nuvem, Cibersegurança, Gerenciamento de Recursos e Serviços

Outras competências e atividades: Mentoria em Inovação e Prototipação',
        'Prof. Dr. Rafael Lopes Gomes (Lattes: https://lattes.cnpq.br/5212299313885086)',
        'Ciências Exatas e da Terra, Ciências Biológicas, Engenharia / Tecnologia',
        'rafa.lopes@uece.br',
        'https://larces.uece.br/',
        NULL,
        '(85) 994337643',
        NULL,
        'CCT',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus do Itaperi, Prédio do PPGCC/NC2A',
        'Colaboramos com as empresas Huawei, HP, WEC, Mobitec, RNP e Altus. | convênios com empresa, ICT e Universidades',
        'Possuímos dispositivos IoT, Computadores, Notebooks, Servidores de Borda, Servidor de Alto Desempenho e Equipamentos de Rede (Switches e Roteadores)',
        NULL,
        27, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Redes de Computadores e Segurança (Larces)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Engenharias e demais áreas tecnológicas'), ('Computação e Tecnologias da Informação')) AS t(tag);

-- [06/63] (Planilha Linha 06) Laboratório de Química Inorgânica (LQUIN)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Química Inorgânica (LQUIN)',
        'O Laboratório de Química Inorgânica (LQUIN) está focado em pesquisas que envolvem a produção de compostos orgânicos e inorgânicos, de produtos naturais e sintéticos. O objetivo principal dessas pesquisas é contribuir para o desenvolvimento de novos fármacos que possam a ser utilizados em diversas terapias. Os metalofármacos desempenham um papel crucial no tratamento de diversas doenças, oferecendo uma abordagem inovadora e eficaz em terapias médicas. Esses compostos, que contêm íons metálicos em suas estruturas, são utilizados por suas propriedades únicas que podem potencializar a eficácia de medicamentos tradicionais. A pesquisa contínua sobre metalofármacos tem levado ao desenvolvimento de novas terapias que podem superar as limitações dos tratamentos convencionais, oferecendo esperança para pacientes que buscam alternativas mais eficazes e seguras.

Outras competências e atividades: As pesquisas na produção de compostos orgânicos e inorgânicos, bem como de produtos naturais e sintéticos, são fundamentais para o avanço da medicina e o desenvolvimento de novos fármacos. Esses estudos permitem a descoberta de novas moléculas com potencial terapêutico, que podem atuar em diferentes mecanismos de ação para tratar uma variedade de doenças. A diversidade química resultante dessas pesquisas possibilita a criação de medicamentos mais eficazes e específicos, que podem melhorar a eficácia dos tratamentos e reduzir efeitos colaterais. Além disso, a exploração de produtos naturais, que muitas vezes possuem estruturas complexas e propriedades únicas, pode levar à identificação de novos princípios ativos que não são encontrados em compostos sintéticos. Em um cenário de crescente resistência a medicamentos e a necessidade de tratamentos inovadores, essas pesquisas são essenciais para garantir que a medicina continue a evoluir e a atender às necessidades de saúde da população.',
        'Profa. Dra. Solange de Oliveira Pinheiro (Lattes: http://lattes.cnpq.br/9351322395472113)',
        'Ciências Exatas e da Terra',
        'solange.pinheiro@uece.br',
        NULL,
        NULL,
        '(85) 3101-9933',
        'Curso de Química',
        'Centro de Ciências e Tecnologia (CCT)',
        '08:00:00'::time,
        '20:00:00'::time,
        NULL,
        'Campus do Itaperi, Bloco S, 1o andar.',
        'Possuem colaborações com a Universidade Federal do Ceará (UFC) em projetos de pesquisa farmacológica e com a Universidade Estadual Vale do Acaráu (UVA) no desenvolvimento de compostos orgânicos e inorgânicos como promissores fármacos. | Sim, mantemos parcerias com a Universidade Federal do Ceará (UFC) e com a Universidade Estadual Vale do Acaráu (UVA).',
        'Destaque para o Espectrofotômetro na região do ultravioleta
e visível, essencial para nossas investigações.',
        NULL,
        18, 1, 1, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Química Inorgânica (LQUIN)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Fármacos'), ('Biotecnologia')) AS t(tag);

-- [07/63] (Planilha Linha 07) LABORATÓRIO DE ESTUDOS EM GEOGRAFIA CULTURAL -LEGEC
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABORATÓRIO DE ESTUDOS EM GEOGRAFIA CULTURAL -LEGEC',
        'Desenvolver estudos e pesquisas voltados para a compreensão do fenômeno da cultura e suas manifestações sócioespaciais.

Outras competências e atividades: Identificar através das formas simbólicas espaciais, as polissemias das manifestações do patrimônio cultural cearense',
        'Prof. Dr. OTAVIO JOSE LEMOS COSTA (Lattes: http://lattes.cnpq.br/8316381118941817)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'otavio.costa@uece.br',
        NULL,
        NULL,
        '3101-9958',
        NULL,
        'Centro de Ciências e Tecnologia(CCT)',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus do Itaperi - Prédio do Programa de Pós-graduação em Geografia',
        NULL,
        'Possuímos uma máquina fotográfica digital, dois notebooks, dois computadores (desktop)',
        NULL,
        11, 3, 4, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABORATÓRIO DE ESTUDOS EM GEOGRAFIA CULTURAL -LEGEC')
    )
    RETURNING id_laboratorio
)
INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
SELECT nl.id_laboratorio, v.natureza
FROM novo_lab nl CROSS JOIN (VALUES ('EXTENSAO')) AS v(natureza);

-- [08/63] (Planilha Linha 08) LABORATÓRIO MISTO DAS CIÊNCIAS BIOLÓGICAS (LaMCiBio)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABORATÓRIO MISTO DAS CIÊNCIAS BIOLÓGICAS (LaMCiBio)',
        'Realizar pesquisas na área das CBs; atividades de IC e monitoria.

Outras competências e atividades: Atendemos as unidades básicas de ensino da região dos Inhamuns',
        'Prof. Dr. SILVIO CÉSAR GOMES DE LIMA (Lattes: https://lattes.cnpq.br/4352966989497850)',
        'Ciências Biológicas, Engenharia / Tecnologia',
        'silvio.cesar@uece.br',
        NULL,
        NULL,
        '85 996240630/88 3437-1772',
        'Curso de Licenciatura Plena em Ciências Biológicas',
        'CECITEC/TAUÁ',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'CECITEC/TAUA',
        'Em fase de implantação com o LACEN/TAUÁ',
        'M.O.; geladeira, micro-ondas.',
        NULL,
        7, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABORATÓRIO MISTO DAS CIÊNCIAS BIOLÓGICAS (LaMCiBio)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Biotecnologia'), ('Biodiversidade e Bioprospecção'), ('Educação')) AS t(tag);

-- [09/63] (Planilha Linha 09) LABORATÓRIO DE ESTUDOS E PESQUISAS EM AFROBRASILIDADE, GENRO E FAMILIA - NUAFRO
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABORATÓRIO DE ESTUDOS E PESQUISAS EM AFROBRASILIDADE, GENRO E FAMILIA - NUAFRO',
        'desenvolvemos pesquisa sobre as relações etnico raciais , politicas publicas , equidade de genero , familia e parentalidade dos grupos racializados de forma subalterna

Outras competências e atividades: realizamos eventos no tema da questão racial , racismo e antirracismo e realizamos formação sobre as bancas de heteroidentificação como tecnologia social de promoção a equidade racial , como cotas raciais',
        'Profa. Dra. Maria Zelma de Araujo Madeira (Lattes: http://lattes.cnpq.br/1832498331579131)',
        'Ciências Sociais',
        'zelma.madeira@uece.br',
        'http://uece.br/nuafro',
        NULL,
        '85988487432',
        NULL,
        'Centro de Ciencias Aplicadas - CESA',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus Itaperi , centro de Educação , sala de laboratório de Serviço Social',
        'Parceria com a Secretaria de Igualdade Racial do Ceara | Mantemos parceria com a Secretaria de Igualdade Racial do Ceará',
        'possuimos 03 computadores ,uma geladeira , o1 gelagua , 01 mesa , 05 estantes ( 03 de ferro e 02 de madeiras )',
        NULL,
        26, 6, 6, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABORATÓRIO DE ESTUDOS E PESQUISAS EM AFROBRASILIDADE, GENRO E FAMILIA - NUAFRO')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação'), ('politicas publicas')) AS t(tag);

-- [10/63] (Planilha Linha 10) LABIO
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABIO',
        'Atendimentos as aulas práticas do Curso de Ciências Biológicas e demais Cursos da FAFIDAM e demais Escolas Públicas e Particulares de Limoeiro e Cidades Vizinhas e Apoio nas Atividades de Pesquisas das diversas Áreas do Curso de Ciências Biológicas (Zoologia, Botânica, Genética, etc) e demais Cursos da FAFIDAM (Química, Física, entre outros).

Outras competências e atividades: Apenas atividades de Ensino e Pesquisa',
        'Profa. Dra. Zenaide Barbosa (Lattes: http://lattes.cnpq.br/6146740842577393)',
        'Ciências Biológicas, Engenharia / Tecnologia',
        'zenaide.barbosa@uece.br',
        NULL,
        NULL,
        '02184999252065',
        'Curso de Licenciatura em Ciências Biológicas',
        'Faculdade de Filosofia Dom Aureliano Matos -FAFIDAM',
        '07:30:00'::time,
        '21:45:00'::time,
        NULL,
        'FAFIDAM - entre a Sala dos Professores e o Laboratório de Física',
        'Colaboramos com os demais Cursos da FAFIDAM/UECE e Escolas Públicas e Particulares de Limoeiro do Norte e Cidades vizinhas - apoio a aulas práticas e atividades de pesquisas',
        'Possuímos balanças de precisão (digital e analógica), centrífuga, microscópios, estereomicroscópios, moinho tipo Wiley, aquecedores, estufa, mufla, entre outros',
        NULL,
        5, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABIO')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Educação')) AS t(tag);

-- [11/63] (Planilha Linha 12) Laboratório de Polimeros Naturais - LAPONAT
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Polimeros Naturais - LAPONAT',
        'Desenvolvemos nanoemulsões e nanoparticulas a partir de polímeros naturais carreadoras de principio ativo natural ou sintetico para liberação controlada
Desenvolvemos polissacarideos com modificações quimicas visando amplificar a adsorção de metais pesados ou como material floculante para tratamento e descontaminação de águas.
Desenvolvemos pontos quanticos de carbono a partir de polissacarídeos visando aplicação como biomateriais fluorescentes.

Outras competências e atividades: realizamos análise de condutividade, pH, turbidez e teor de calcio e magnésio em águas',
        'Profa. Dra. Flávia Monteiro Abreu (Lattes: https://lattes.cnpq.br/7921122115673207)',
        'Ciências Exatas e da Terra, Ciências Biológicas, Engenharia / Tecnologia',
        'flavia.monteiro@uece.br',
        NULL,
        NULL,
        'WhatsApp: 85 991995390/ fixo 3101-9933',
        'Curso de Licenciatura em Quimica, Programa de Pós Graduação em Ciências Naturais',
        'CCT',
        '08:00:00'::time,
        '16:00:00'::time,
        NULL,
        'Campus do Itaperi, Nucleo de Estudos Ambientais, primeiro laboratório à direita. anexo do LAPONAT: bloco S, segundo andar, penultimo laboratório.',
        'Colaboramos com o Laboratorio de Microbiologia da Universidade do Vale do Acaraú no desenvolvimento de nanoemulsões revestidas com polissacarídeos com atividade antifungica/antimicrobiana
Colaboramos com o Laboratório de doenças parasitárias (LABODOPAR) do PPGCV-UECE na formulação de emulsões estabilizadas com tensoativos naturais com potencial atividade antelmintica
Colaboramos com o LAIS-UECE na caracterização físico-quimica e na modificação de biocarvão | no momento não. Apenas uma parceria informal com a UFRGS, onde fiz meu pos-doutorado recentemente',
        'Espectrofotometro de Absorção Atômica, Espectrometro de Absorção Molecular, Agitador Mecanico Ultra stirrer, e Disruptor sonico de ponteira.',
        NULL,
        10, 2, 2, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Polimeros Naturais - LAPONAT')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Nanotecnologia e Novos Materiais')) AS t(tag);

-- [12/63] (Planilha Linha 13) Laboratório de Estudos Interculturais sobre o Oriente e Ocidente - LEIO
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Estudos Interculturais sobre o Oriente e Ocidente - LEIO',
        'Desenvolvemos estudos e pesquisas sobre Antiguidade, mais específicamente das relações imperialistas e trocas na antiguidade tardia afro e Eurasiática.

Outras competências e atividades: Realizamos eventos e propomos parcerias educativas para o desenvolvimento de laboratórios de estudos relativos ao mundo euroasiático.',
        'Profa. Dra. Sílvia Márcia Alves Siqueira (Lattes: https://lattes.cnpq.br/9811122479459590)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'silvia.siqueira@uece.br',
        NULL,
        NULL,
        '85981176185 - 31019761',
        NULL,
        'Centro de Humanidades (CH)',
        '14:30:00'::time,
        '20:30:00'::time,
        NULL,
        'Campus do Itaperi - Coordenação do curso de licenciatura em História',
        'Colaboração com Laboratórios em História e Letras : | Em andamento',
        'Possuímos dois notebooks, um projetoe para aulas e oficinas.',
        NULL,
        9, 2, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Estudos Interculturais sobre o Oriente e Ocidente - LEIO')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('HISTÓRIA')) AS t(tag);

-- [13/63] (Planilha Linha 14) Laboratório de Matemática Computacional (LAMAC)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Matemática Computacional (LAMAC)',
        'O LAMAC realiza pesquisa e desenvolvimento de produtos relacionados a Processamento de Imagens e Sinais, Biometria e Inteligência Computacional, com ênfase no Processamento de Imagens Médicas.

Outras competências e atividades: O LAMAC está apto a realizar pesquisa e desenvolvimento de produtos que utilizem Análise de Dados.',
        'Prof. Thelmo Pontes de Araujo, Ph.D. (Lattes: http://lattes.cnpq.br/3978299887398475)',
        'Ciências Exatas e da Terra',
        'thelmo.araujo@uece.br',
        'https://github.com/LAMAC-UECE',
        NULL,
        'WhatsApp: (85) 99293-9594 / Fixo (85) 3101-9776',
        'Curso de Ciência da Computação',
        'Centro de Ciências e Tecnologia (CCT)',
        '09:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus do Itaperi, Prédio da Pós-Graduação em Ciência da Computação, Sala 3',
        NULL,
        'O LAMAC possui computadores tipo PC entre outros.',
        NULL,
        11, 2, 2, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Matemática Computacional (LAMAC)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Computação e Tecnologias da Informação')) AS t(tag);

-- [14/63] (Planilha Linha 15) Laboratório de Estudos de História e(das) Artes - LEHA
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Estudos de História e(das) Artes - LEHA',
        'Desenvolvemos atividades de pesquisa e grupo de estudos sobre a relação História e Artes, bem como análise de fontes históricas.

Outras competências e atividades: Catalogação de fontes históricas sobre a relação História e Artes.',
        'Profª Drª Valéria Aparecida Alves (Lattes: http://lattes.cnpq.br/1920784975675884)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'valeria.alves@uece.br',
        NULL,
        NULL,
        '(85)981705393',
        'Curso de História',
        'CH',
        '15:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus Itaperi, Sede do PPGHCE',
        NULL,
        'Não possuímos equipamentos. Utilizamos computador e projetor do PPGHCE.',
        NULL,
        21, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Estudos de História e(das) Artes - LEHA')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('História e Artes')) AS t(tag);

-- [15/63] (Planilha Linha 16) Laboratório de Nanobiotecnologia Ambiental (LaNA)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Nanobiotecnologia Ambiental (LaNA)',
        'Desenvolvemos pesquisas em materiais políméricos, ferramentas eletroanalíticas, fármacos, biomassa (microalgas) e caracterizações físico-químicas.

Outras competências e atividades: Realizamos análises em espectroscopia (uv-vis e infravermelho), microscopia (força atômica, tunelamento), eletroquímica (polarizações potenciodinâmica e potencioestática).',
        'Prof. Dr. Carlucio Roberto Alves (Lattes: http://lattes.cnpq.br/0937331784886630)',
        'Ciências Exatas e da Terra, Ciências Biológicas, Engenharia / Tecnologia, Ciências da Saúde',
        'carlucio.alves@uece.br',
        NULL,
        NULL,
        '85991447161',
        NULL,
        'Centro de Ciências e Tecnologia (CCT)',
        '08:00:00'::time,
        '17:30:00'::time,
        NULL,
        'Campus do Itaperi, Prédio do Núcleo de estudos Ambientais, Sala 6',
        'Colaboramos com o United States Department of Agriculture, Universidad Autónoma de Madrid, Universidade de São Paulo e Embrapa. | Convênio de colaboração.',
        'Microscópiio de força atômica, Infravermelho com ATR, espectrofotômetro, potenciostato/galvanostato, liofilizador, capelas de fluxo laminar e de grau II, forno mufla, estufa, centrífuga e autoclave.',
        NULL,
        13, 2, 3, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Nanobiotecnologia Ambiental (LaNA)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Engenharias e demais áreas tecnológicas'), ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Fármacos'), ('Energias Renováveis'), ('Biotecnologia'), ('Nanotecnologia e Novos Materiais'), ('Biodiversidade e Bioprospecção')) AS t(tag);

-- [16/63] (Planilha Linha 17) Laboratório de Química da FAEC
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Química da FAEC',
        'Desenvolvemos aulas práticas para alunos dos cursos de Licenciatura Plena em Química e Biologia, além disso desenvolvemos aulas práticas para serem aplicadas nas nossas atividades diárias.

Outras competências e atividades: Realizamos o atendimentos de alunos visitantes de escolas públicas do Município e Estaduais, onde apresentamos experimentos que estamos desenvolvendo.',
        'Prof. Dr. José Carlos Vieira de Miranda (Lattes: http://lattes.cnpq.br/8178424963580175)',
        'Ciências Exatas e da Terra',
        'estar.miranda@uece.br',
        NULL,
        NULL,
        '(85) 997623617',
        NULL,
        'Faculdade de Educação de Crateús',
        '08:00:00'::time,
        '22:00:00'::time,
        NULL,
        'Campus dos Laboratórios da FAEC',
        'Parceria com o Curso de Licenciatura Plena em Biologia.',
        'Possuímos estufa, balança analítica, centrífuga, geladeira, vidrarias: pipetas graduadas e volumétricas, erlenmeyer, kitassato, balões volumétricos, entre outros.',
        NULL,
        10, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Química da FAEC')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Tecnologia Mineral'), ('Educação')) AS t(tag);

-- [17/63] (Planilha Linha 18) Laboratório de Prática de Ensino de Geografia (LAPEGEO)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Prática de Ensino de Geografia (LAPEGEO)',
        'Desenvolvemos pesquisa, ensino e extensão envoltas à Formação de Professores (as) de Geografia.',
        'Profa Dra Tereza Sandra Loiola Vasconcelos (Lattes: http://lattes.cnpq.br/6910216752801431)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'tereza.vasconcelos@uece.br',
        NULL,
        NULL,
        '(85.98825.2143)',
        'Cursos de Geografia',
        'Centro de Ciências e Tecnologia (CCT)',
        '09:00:00'::time,
        '20:00:00'::time,
        NULL,
        'Bloco E, Campus do Itaperi',
        'SEDUC, Prefeitura Municipal de Fortaleza e MST.',
        'Computadores, data-show e impressoras.',
        NULL,
        17, 2, 1, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Prática de Ensino de Geografia (LAPEGEO)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [18/63] (Planilha Linha 19) Observatório Finanças e Orçamento Publica (Obfio)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Observatório Finanças e Orçamento Publica (Obfio)',
        'Base de dados sobre transparência dos municípios cearenses
Conteúdo para mídias digitais
Visita técnica a entes da gestão pública

Outras competências e atividades: Desenvolvimento de pesquisas e elaboração de artigos científicos',
        'Manuel Salgueiro Rodrigues Junior (Lattes: http://lattes.cnpq.br/3407759783318535)',
        'Ciências Sociais',
        'manuel.salgueiro@uece.br',
        NULL,
        NULL,
        '(85)98805-1551',
        NULL,
        'Centro de Estudos Sociais Aplicados (Cesa)',
        NULL,
        NULL,
        NULL,
        'Campus do Itaperi, Bloco do Cesa, Sala do curso de ciências contábeis',
        'As parcerias estão sendo desenvolvidas',
        'São utilizados equipamentos particulares para o desenvolvimento das atividades',
        NULL,
        11, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Observatório Finanças e Orçamento Publica (Obfio)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Finanças Públicas')) AS t(tag);

-- [19/63] (Planilha Linha 20) LANIT - Laboratório de Neuroinflamação e Neurotoxicologia
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LANIT - Laboratório de Neuroinflamação e Neurotoxicologia',
        'Desenvolvemos pesquisas pré-clínicas onde há o envolvimento da neuroinflamação e neurotoxicologia, com foco no transtorno do espectro autista, epilepsia, dores e desregulação do eixo cérebro-intestino-microbiota, visando o reposicionamento de fármacos ou o uso de moléculas fitoterápicas como a cannabis medicinal para tratar estas condições.

Outras competências e atividades: Realizamos estudos observacionais, clínicos e de revisões sistemáticas para aprofundar sobre as questões principais de estudo do laboratório.',
        'Prof. Dr Gislei Frota Aragão (Lattes: http://lattes.cnpq.br/1937258923837490)',
        'Ciências Biológicas, Engenharia / Tecnologia, Ciências da Saúde',
        'gislei.frota@uece.br',
        NULL,
        NULL,
        '85988302494',
        NULL,
        'ISCB',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus do Itaperi, Predio do ISCB, 2º Piso',
        'Colaboramos com pesquisas no Nucleo de Pesquisa e Desenvolvimento de Medicamentos - UFC | Sim, mantemos parceria com a Universidade Federal do Ceará (Brasil) e com a Universidade de Lancaster (Inglaterra)',
        'Possuimos aparatos para testes comportamentais e de dor.',
        NULL,
        21, 4, 3, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LANIT - Laboratório de Neuroinflamação e Neurotoxicologia')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Fármacos'), ('Biotecnologia')) AS t(tag);

-- [20/63] (Planilha Linha 21) Laboratório Didático de Química Analítica e Físico-Química
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório Didático de Química Analítica e Físico-Química',
        'Ainda estamos sem atividades no LDQ-AFQ porque estamos aguardando a ENEL para instalação da energia elétrica para iniciar as atividades. Esse laboratório deverá ser usado para atividades de pesquisa e para aulas experimentais de Química

Outras competências e atividades: Poderá ser usado para receber visita de escolas da região como forma de divulgação cientifica',
        'Profa Dra. Luisa Célia Melo Pacheco (Lattes: http://lattes.cnpq.br/4102543257415425)',
        'Ciências Exatas e da Terra',
        'celia.melo@uece.br',
        NULL,
        NULL,
        '85996566401',
        'Curso de Licenciatura em Química',
        'FACEDI',
        '07:30:00'::time,
        '17:30:00'::time,
        NULL,
        'Campus de Itapipoca',
        'O laboratório é novo, está em processo de instalação e não temos parcerias no momento',
        'O laboratório é novo e não dispomos de equipamentos. Precisamos adquirir uma balança analítica, uma estufa, uma centrifuga, um pHmetro, chapa aquecedora, e uma capela de exaustão.',
        NULL,
        7, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório Didático de Química Analítica e Físico-Química')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Pesquisa em biodiesiel e bioadsorção')) AS t(tag);

-- [21/63] (Planilha Linha 22) Laboratório de Ensino e Estudos em Astronomia - LEEA
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Ensino e Estudos em Astronomia - LEEA',
        'Recebemos a visita de escolas públicas e privadas. O planetário itinerantes viaja a convite das escolas. São realizadas reuniões dos grupos de estudo e pesquisas do curso de física da FECLI. Além disso, é no LEEA que ocorrem as aulas do MNPEF.',
        'Profa. Dra. Raissa Maria Pimentel Neves (Lattes: http://lattes.cnpq.br/9764791468056770)',
        'Ciências Exatas e da Terra',
        'raissa.pimentel@uece.br',
        NULL,
        NULL,
        '(83)98814-7809',
        'Curso de Física',
        'Faculdade de Educação, Ciências e Letras de Iguatu (FECLI)',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus FECLI, Boco G, sala S/N',
        NULL,
        '2 ar-condicionado, 2 TVs, 1 luneta, 1 telescópio, 1 planetário itinerante, 6 computadores, 1 datashow, 1 projetor, 1 tela de projeção, 2 armários, mesas e cadeiras.',
        NULL,
        10, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Ensino e Estudos em Astronomia - LEEA')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [22/63] (Planilha Linha 23) LABORATÓRIO DE ENSINO E DE PESQUISA EM ENSINO (LABEEN)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABORATÓRIO DE ENSINO E DE PESQUISA EM ENSINO (LABEEN)',
        'As ações a serem desenvolvidas no LABEEN, focadas no aperfeiçoamento do ensino e de práticas pedagógicas, tendo a pesquisa como uma de suas estratégias, se materializam na oferta de workshops, no suporte a grupos de estudo e de pesquisas, na realização de círculos de discussão, cursos de curta duração e no intercâmbio de experiências com pesquisadores e professores da Educação Básica e Educação Superior.

Outras competências e atividades: Apoio no desenvolvimento de pesquisas e projetos realizados por alunos da graduação em Pedagogia, Mestrado, doutorado e pós-doutorado em Educação, bem como de professores da Educação básica de redes públicas cearenses.',
        'Prof. Dr. Leonardo Alves Ferreira (Lattes: http://lattes.cnpq.br/0352457419182061)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'leonardoaf.alves@uece.br',
        'https://www.uece.br/ced/',
        NULL,
        '(85)98811-3988',
        'Curso de Pedagogia',
        'Centro de Educação (CED)',
        '08:00:00'::time,
        '21:00:00'::time,
        NULL,
        'Campus Itaperi, prédio do Centro de Educação, 1º andar.',
        'São parceiros do LABEEN líderes de grupos de pesquisas com os quais os professores da Pedagogia e do Programa de Pós-Graduação em Educação (PPGE) possuem articulação,
a exemplo dos grupos de pesquisa: Docência, Narrativas e Diversidade na Educação Básica – DIVERSO (UNEB); Formação de Professores e Práticas de Ensino – FOPPE (UFSC); Estudos e Pesquisas em Didática e Formação de Professores – GEPED/LEPED (UFRJ); Núcleo de Investigação em Avaliação Educacional - NiAVe (IFCE); Grupo de Estudos e Pesquisas em Representações, Aprendizagem, Leitura e Escrita - GEPRALE (UNESP);
Educação de Mulheres nos séculos XIX a XXI e a Rede Educação Matemática Nordeste (REM-NE). Além disso, há parcerias com a SME de Fortaleza e SEDUC-CE.',
        'O LABEEN funciona em uma sala ampla, equipada com ar-condicionado, televisão, acesso à rede de wi-fi e dispondo de mobiliário modular (mesas e cadeiras) e materiais pedagógicos diversos.',
        NULL,
        11, 3, 2, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABORATÓRIO DE ENSINO E DE PESQUISA EM ENSINO (LABEEN)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [23/63] (Planilha Linha 24) LABORATÓRIO DE MATEMÁTICA PARA A FORMAÇÃO DO PROFESSOR (LABPROFMAT)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABORATÓRIO DE MATEMÁTICA PARA A FORMAÇÃO DO PROFESSOR (LABPROFMAT)',
        'Desenvolvemos trabalhos com a vertente de produção de materiais didáticos para o desenvolvimento do Pensamento Algébrico, Geométrico e Uso de tecnologias.

Outras competências e atividades: Espaço para atividades extras como palestras, oficinas, sala de estudos, orientações, etc.',
        'Prof. Me. Acácio Lima de Freitas (Lattes: http://lattes.cnpq.br/8055652273134652)',
        'Ciências Exatas e da Terra',
        'acacio.freitas@uece.br',
        NULL,
        NULL,
        '(88)9964-8844 / (88) 3423- 6963',
        NULL,
        'Faculdade de Filosofia Dom Aureliano Matos (FAFIDAM)',
        '07:30:00'::time,
        '22:00:00'::time,
        NULL,
        'FAFIDAM, Ala da direita, Após sala 13',
        NULL,
        'Mobilha: 23 mesas, 17 cadeiras, estantes e armários. Um acervo de livros do ensino básico. Além disso, objetos didáticos produzidos pelos alunos.',
        NULL,
        11, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABORATÓRIO DE MATEMÁTICA PARA A FORMAÇÃO DO PROFESSOR (LABPROFMAT)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [24/63] (Planilha Linha 25) Laboratório de Biologia 3 (LABIO3)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Biologia 3 (LABIO3)',
        'Pesquisas na área de Bioquímica, com isolamento e caracterização de proteínas vegetais, aulas práticas de bioquímica.',
        'Prof. Dr. Mayron Alves de Vasconcelos (Lattes: http://lattes.cnpq.br/0550560815492686)',
        'Ciências Biológicas, Engenharia / Tecnologia',
        'mayron.vasconcelos@gmail.com',
        NULL,
        NULL,
        '(85)997665272/(88) 3673-7051',
        NULL,
        'Faculdade de Educação de Itapipoca',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Prédio Novo da FACEDI',
        'Colaboramos com a Faculdade de Medicina do Centro Universitário UNINTA (campus Itapipoca)',
        'Microscópio óptico. O laboratório foi recentemente inaugurado e institucionalizado, necessitando a aquisição de equipamentos para melhor aproveitamento.',
        NULL,
        5, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Biologia 3 (LABIO3)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde')) AS t(tag);

-- [25/63] (Planilha Linha 26) Laboratório de Epidemiologia e Saúde Pública – (LabESP)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Epidemiologia e Saúde Pública – (LabESP)',
        'O LabESP, vinculado ao CCS/UECE, tem como objetivo desenvolver atividades de ensino e de pesquisa na área de Epidemiologia e Saúde Pública. As atividades de pesquisa são focalizadas nos estudos epidemiológicos e de estudos de saúde pública, com ênfase em política, planejamento e economia da saúde. As pesquisas desenvolvidas são apoiadas por atividades de treinamento para bolsistas de iniciação científica e pós-graduandos de mestrado e doutorado.

Outras competências e atividades: As atividades de pesquisa realizadas no LabESP incluem delineamento, planejamento e execução de diferentes projetos de pesquisa (coleta, tabulação e análise de dados), planejamento de atividades científicas (treinamentos, oficinas, encontros) e reuniões de atualização científica e elaboração de artigos científicos. As atividades de pesquisa são prioritariamente as associadas aos grupos de pesquisa “Indicadores de Saúde” e “Economia da Saúde”,cadastrados no CNPq.',
        'Prof. Dr. Marcelo Gurgel Carlos da Silva (Lattes: http://lattes.cnpq.br/4246978868948407)',
        'Ciências da Saúde',
        'marcelo.gurgel@uece.br',
        NULL,
        NULL,
        '(85) 99986-8566',
        'Curso de Medicina',
        'Centro de Ciências da Saúde',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus do Itaperi, NUPEINSC - 1º Andar',
        'Secretaria da Saúde do Estado do Ceará | Mantém acordo com a Secretaria da Saúde do Estado do Ceará.',
        'O laboratório dispõe de equipamentos e mobiliários necessários à realização de suas atividades.',
        NULL,
        15, 2, 2, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Epidemiologia e Saúde Pública – (LabESP)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde')) AS t(tag);

-- [26/63] (Planilha Linha 27) Laboratório de Bioprospecção e Monitoramento de Recursos Naturais -LBMRN
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Bioprospecção e Monitoramento de Recursos Naturais -LBMRN',
        'Realizamos estudos a nivel quantico para o estudo do potencial de recursos naturais no desenvolvimento de farmacos e biomaterias

Outras competências e atividades: realizamos o desenvolvimento de nanomaterias',
        'Prof. Dr. Emmanuel Silva Marinho (Lattes: http://lattes.cnpq.br/3617101885685308)',
        'Ciências Exatas e da Terra',
        'emmanuel.marinho@uece.br',
        'https://www.uece.br/nea/lbmrn/',
        NULL,
        'WhatsApp: 85987581972',
        NULL,
        'Centro De Ciências e Tecnologias - CCT',
        '08:00:00'::time,
        '20:00:00'::time,
        NULL,
        'Núcleo de Estudos Ambientais - NEACentro De Ciências e Tecnologias - CCTAv. Dr. Silas Munguba, 1700 - Campus Do Itaperi, Fortaleza, Ce',
        'UFC/URCA e UVA',
        'O LBMRN possui duas plataformas de processamento de dados de alto desempenho.',
        NULL,
        29, 7, 6, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Bioprospecção e Monitoramento de Recursos Naturais -LBMRN')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Fármacos'), ('Biotecnologia'), ('Nanotecnologia e Novos Materiais')) AS t(tag);

-- [27/63] (Planilha Linha 28) Laboratório de Fisiologia e Controle da Reprodução (LFCR)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Fisiologia e Controle da Reprodução (LFCR)',
        'Desenvolvemos pesquisas e atividades de ensino e extensão sobre bioécnicas aplicadas à reprodução animal, tais como sincronização do estro, inseminação artificial, transferência de embriões e clonagem.

Outras competências e atividades: Realizamos formação de estagiários que vêm cursar o Estágio Supervisionado Obrigatório (ESO) nas áreas de nossa expertise.',
        'Prof. Dr. Vicente José de Figueirêdo Freitas (Lattes: https://lattes.cnpq.br/8123478315205308)',
        'Ciências Agrárias',
        'vicente.freitas@uece.br',
        'https://www.uece.br/favet/lfcr/',
        NULL,
        '(85) 99984-8627 e (85) 3101-9861',
        'Curso de Medicina Veterinária',
        'Faculdade de Veterinária (FAVET)',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus do Itaperi, Setor de Caprino e Ovinocultura',
        'Colaboramos com as seguintes instituições: Universidade Federal do Ceará (UFC), EMBRAPA, Universidad de Buenos Aires (Argentina) e Institut National de Recherche pour l''Agriculture, l''Alimentation et l''Environnement (França) | Sim. Mantemos constante colaboração com o Institut National de Recherche pour l''Agriculture, l''Alimentation et l''Environnement (Nouzilly, França)',
        'Equipamento de vídeo-laparoscopia, microscópios, lupas, incubadoras de CO2 e 3 gases, fluxo laminar, eletroporador, microscopio light sheet, congelador de embriões, freezer -80oC.',
        NULL,
        16, 5, 4, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Fisiologia e Controle da Reprodução (LFCR)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biotecnologia'), ('Biodiversidade e Bioprospecção')) AS t(tag);

-- [28/63] (Planilha Linha 29) Laboratório de Bioquímica Humana
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Bioquímica Humana',
        'Desenvolvemos pesquisa que envolvem a nutrição oncológica, desenvolvimento de IA para assistência em saúde e pesquisas experimentais com zebra Fish.',
        'Profa. Dra. Sara Moreira (Lattes: http://lattes.cnpq.br/8945083511498139)',
        'Ciências Biológicas, Engenharia / Tecnologia, Ciências da Saúde',
        'sara.maria@uece.br',
        NULL,
        NULL,
        '85999243300',
        NULL,
        'CCS',
        NULL,
        NULL,
        NULL,
        'Bloco D Térreo',
        'Colaboramos com as pesquisas do LAMAC, vinculado ao PPGCC, e temos parcerias com a Universidade Federal do Ceará, Instituto do Câncer do Ceará, Universidade de São Paulo e universidade Federal do Rio Grande do Norte. | Sim. Temos parcerias com universidades nacionais, conforme já descrito. E estamos avançando em parcerias internacionais com a Universidade de Alberta e Universidade de Ottawa, ambas no Canadá.',
        'Ainda não temos equipamentos.',
        NULL,
        26, 0, 1, 1,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Bioquímica Humana')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Computação e Tecnologias da Informação'), ('Biotecnologia')) AS t(tag);

-- [29/63] (Planilha Linha 30) Observatório Juventude, Educação Profissional e Trabalho (JEPTRA)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Observatório Juventude, Educação Profissional e Trabalho (JEPTRA)',
        'Realizamos estudos nas seguintes áreas: educação, educação profissional, política de educação e juventudes, ensino médio e educação profissional.

Outras competências e atividades: Realizamos estudos e pesquisas no campo das ciências humanas e sociais',
        'Profa. Dra. Francisca Rejane Bezerra Andrade (Lattes: http://lattes.cnpq.br/4693010307523883)',
        'Ciências Sociais, Ciências Humanas, Lingüística, Letras e Artes',
        'rejane.bezerra@uece.br',
        NULL,
        NULL,
        '(85) 996190698',
        NULL,
        'Centro de Estudos Sociais Aplicados (CESA)',
        NULL,
        NULL,
        NULL,
        'A sala do JEPTRA fica localizada no 1o. andar do Prédio do Centro de Educação. No corredor oposto ao Programa de Pós-Graduação em Educação: segunda sala à direita após a porta de vidro.',
        'Mantemos parceria com pesquisadoras das seguintes instituições no Brasil: Universidade Federal do Ceará; Instituto Federal do Ceará - IFCE; Hospital das Clínicas da UFMG/Ebserh; Universidade da Integração Internacional da Lusofonia Afro-Brasileira e Secretaria da Educação do Estado do Ceará; Secretaria da Educação do Estado do Ceará.
Colaboradores estrangeiros: Prof. Dr. Rafael Arredondo Quijada da Universidade de Málaga. | Não temos convênio. No entanto, mantemos parcerias com os profissionais das instituições anteriormente indicadas. Estes profissionais são pesquisadores do laboratório.',
        'Duas impressoras; Três computadores; 2 notebooks; 1 tela de projeção; duas mesas office; 8 cadeiras secretária comum; 2 cadeiras secretária com rodinhas.',
        NULL,
        25, 2, 4, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Observatório Juventude, Educação Profissional e Trabalho (JEPTRA)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [30/63] (Planilha Linha 31) LAMOFOPA
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LAMOFOPA',
        'Desenvolvimento de pesquisas relacionadas a reprodução de animais (fêmeas e machos)

Outras competências e atividades: Ralizamos avaliações histológicas, microscopica e pcr',
        'JOSÉ RICARDO DE FIGUEIREDO (Lattes: http://lattes.cnpq.br/5153504967210091)',
        'Ciências Biológicas, Engenharia / Tecnologia',
        'lamofopa@gmail.com',
        NULL,
        'https://www.instagram.com/lamofopa.uece/',
        '85999984056',
        'Programa de Pós-Graduação em Ciências Veterinárias',
        NULL,
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Universidade Estadual do Ceará - Av. Dr. Silas Munguba, 1700 - Itaperi, Fortaleza - CE, 60714-903',
        'Sim. Univesidades nacionais e internacionais',
        'Possuímos microscópios de fluorescência, confocal, microscopia simples, equipamentos de pcr, histologia e cultivo celular.',
        NULL,
        18, 5, 7, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LAMOFOPA')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde')) AS t(tag);

-- [31/63] (Planilha Linha 32) Povos indígenas, territorialidades e educação (GEPE)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Povos indígenas, territorialidades e educação (GEPE)',
        'Desenvolvemos pesquisa e extensão nas pareas da antropologia da saúde e antropologia da educação

Outras competências e atividades: Formação de professores indígenas',
        'Jouberth Max Maranhão Piorsky Aires (Lattes: http://lattes.cnpq.br/0669952480594302)',
        'Ciências Sociais',
        'max.maranhao@uece.br',
        'http://dgp.cnpq.br/dgp/espelhogrupo/5420256050173255',
        NULL,
        '85997426745',
        'Curso de Ciências Sociais',
        'Centro de Humanidades',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus do Itaperi, 2º Andar do CED',
        'Parceria com organizações indígenas para a formação de professores indígenas',
        'Possuímos uma sala com 3 computadores',
        NULL,
        10, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Povos indígenas, territorialidades e educação (GEPE)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação'), ('Saúde')) AS t(tag);

-- [32/63] (Planilha Linha 33) Laboratório Observatório Cearense da Cultura Alimentar - OCCA
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório Observatório Cearense da Cultura Alimentar - OCCA',
        'Organizar formações e projetos de pesquisa com enfoque na gastronomia regional, tradicional e popular

Outras competências e atividades: Organização de eventos',
        'Professora Dra. Kadma Marques Rodrigues (Lattes: http://lattes.cnpq.br/3107963339537100)',
        'Ciências da Saúde, Ciências Agrárias, Ciências Sociais',
        'kadma.rodrigues@uece.br',
        NULL,
        NULL,
        '85 99645-4991',
        NULL,
        'Centro de Humanidades',
        '14:00:00'::time,
        '19:00:00'::time,
        NULL,
        'Campus Fátima - CCLin e Complexo Alimentar (Refeitório + Panificadora)',
        'Interna: curso de Nutrição; Externa: Escola de Gastronomia Social Ivens Dias Branco | Sim, a depender do projeto',
        'Equipamentos para panificação e doceria: Forno e fogão industrial, batedeira e refrigerador',
        NULL,
        16, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório Observatório Cearense da Cultura Alimentar - OCCA')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Produção Agrícola Sustentável'), ('Tecnologias de Prevenção e Mitigação de Desastres Naturais'), ('Biodiversidade e Bioprospecção'), ('Educação')) AS t(tag);

-- [33/63] (Planilha Linha 34) Laboratório de Bioquímica e Biotecnologia - LABBIOTEC
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Bioquímica e Biotecnologia - LABBIOTEC',
        'São desenvolvidas pesquisas com os produtos da abelhas como mel, própolis e pólen além de inspeção e qualidade dos produtos apícolas.

Outras competências e atividades: Preparação de alunos habilidade no processo de estudo dos produtos apícolas do Nordeste Brasileiro e suas aplicações. São feitas avaliações sobre alimentos disponíveis em supermercados e feiras livres.',
        'Profa. Dra. Maria da Conceição Tavares Cavalcanti Liberato (Lattes: https://lattes.cnpq.br/215341516693745)',
        'Ciências Exatas e da Terra, Ciências da Saúde, Ciências Agrárias',
        'conceicao.liberato@uece.br',
        NULL,
        NULL,
        '(85) 99918580 e (85) 32391927',
        'Curso de Química',
        'Centro de Ciências e Tecnologia (CCT)',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'UECE: Campus do Itaperi; Bloco S; Sala 11',
        'Parceria com Agrônomos da Empresa Renda Florestal e Participações nas PEC Nordeste. | Sim. Temos parcerias com produtores de mel e pesquisadores da mesma área de atuação.',
        'Rotaevaporador, Sonicador, Banho Ultratermostático, Forno Mufla, Bomba à Vácuo, Agitador Magnético, Dessecador, Mesa Agitadora, Vidrarias, Reagentes, Ar Condicionados, Estufa, Computador, Espectrofotômetro, pHmetro, Geladeira, Capela, Micropipetas, Mantas, Chapa Aquecdedora, Duas Balanças, Centrífuga, Banho-maria, Destilador, Refratômetro.',
        NULL,
        32, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Bioquímica e Biotecnologia - LABBIOTEC')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Biotecnologia'), ('Biodiversidade e Bioprospecção'), ('Educação')) AS t(tag);

-- [34/63] (Planilha Linha 35) Laboratório de Física Luís Cláudio - LABFIS
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Física Luís Cláudio - LABFIS',
        'O laboratório desenvolve atividades de ensino com aulas
práticas das disciplinas de Laboratório de Mecânica e
Termodinâmica e Laboratório de Eletricidade e Óptica;
Pesquisa no Desenvolvimento de Matrizes Vítreas pelo
Processo Sol-Gel; Visitação de Escolas com apresentação
e demonstração de atividades práticas de Física e
Oficinas; Realização de minicursos e oficinas; empréstimo
de materiais às feiras de ciências de escolas do município; Atividades pertinentes a realização de TCC´s.

Outras competências e atividades: Espaço aberto a comunidade acadêmica da FAFIDAM para alguma atividade requerida.',
        'Dr. Francisco Carlos de Oliveira (Lattes: http://lattes.cnpq.br/7973257954915065)',
        'Ciências Exatas e da Terra',
        'francarlos.oliveira@uece.br',
        NULL,
        NULL,
        '88 996275985/Fixo: 88 3423 6962',
        'Curso de Física',
        'Faculdade de Filosofia Dom Aureliano Matos-FAFIDAM',
        '08:00:00'::time,
        '21:00:00'::time,
        NULL,
        'FAFIDAM, Laboratório de Física.',
        'Atualmente, não há existência parcerias , mas o
Laboratório de Física Luís Cláudio (LABFIS) está aberto a
colaborações que alinhem com seus objetivos educacionais.',
        'Kit´s de práticas de Mecânica, Termodinâmica, Eletricidade
e Ótica. Gerador de Van de Graaff; Vasos comunicantes;
Dilatômetro; Circuitos elétricos; Banco ótico; Circuito
fotovoltaico energia solar; Looping - conservação da energia
mecânica; Paquímetro; Micrômetro; Calorímetros; Equipamento Lei de Boyle-Mariote; Bomba de vácuo; Balança de Torção; Gerador de Ondas Transversais; Equipamento de Estudo de Radiação Térmica; Dinamômetros; Pêndulo Simples; Estufa; Cronômetros; Multímetros; Termômetros; Aquecedores.',
        NULL,
        13, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Física Luís Cláudio - LABFIS')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Laboratório Didático - Física Experimental')) AS t(tag);

-- [35/63] (Planilha Linha 36) ParaVet Lab
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'ParaVet Lab',
        'Realizamos exames para pesquisa de parasitos sanguíneos, em fezes, urina e demais amostras, das diferentes espécies animais.

Outras competências e atividades: Desenvolvemos ainda atividades de extensão e pesquisa.',
        'Profa. Dra. Aline Maia Silva (Lattes: http://lattes.cnpq.br/1304524070155243)',
        'Ciências Agrárias',
        'alinemaia.silva@uece.br',
        NULL,
        NULL,
        '(85) 99731-8952',
        'Curso de Medicina Veterinária',
        'Centro de Educação, Ciência e Tecnologia da Região dos Inhamuns',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Lab. 05',
        'Colaboramos com o laboratório de Microbiologia Veterinária do CECITEC e com profissionais da região.',
        'Balanças portáteis (2), microscópios (3), algumas vidrarias e laminário.',
        NULL,
        5, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('ParaVet Lab')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde')) AS t(tag);

-- [36/63] (Planilha Linha 37) Laboratório de Humanização e Atenção à Saúde-LHUAS
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Humanização e Atenção à Saúde-LHUAS',
        'Desenvolvemos pesquisa relacionadas com à interface: saúde mental, trabalho, precarização do trabalho, rede de atenção à saúde.

Outras competências e atividades: Realizamos outros tipos de pesquisas envolvendo a Atenção Primária à Saúde, projetos de extensão ArtisticaMente, projeto Redis, ambos conectados a Liga Acadêmica de Psiquiatria e Saúde mental do curso de medicina.',
        'Prof. Dr. Antônio Rodrigues Ferreira Junior (Lattes: http://lattes.cnpq.br/0183840557232248)',
        'Ciências da Saúde',
        'israel.sampaio@uece.br',
        NULL,
        NULL,
        '88 9955-4727',
        'Curso de Medicina',
        'Centro de Ciências da Saúde',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus do Itaperi, Núcleo de Pesquisa e Inovação em Saúde Coletiva.',
        'Colaboramos com a RIFAPT- Rede de investigadores sobre Fatores psicossociais no trabalho. | Possui parcerias com professores vinculados a universidades nacionais e internacional.
Nacional: UFMG, UFSCAR, UPE.
Internacional: Universidade Nacional de Rosário, Universidade Nacional de Mendoza (Argentina); Universidade Nacional Autônoma do México, Universidade Autônoma Metropolitana (México); e, Universidade do Rosario (Espanha).',
        'Possuímos mesas, cadeiras, um computador, gelàgua, uma tv, biblioteca pessoal e impressora.',
        NULL,
        27, 5, 7, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Humanização e Atenção à Saúde-LHUAS')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde')) AS t(tag);

-- [37/63] (Planilha Linha 38) LABOECO
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABOECO',
        'Desenvolvemos pesquisas de Bioprospecção de plantas da caatinga e desenvolvimento sustentável, Permacultura e recuperação de ambienetes degradados..

Outras competências e atividades: Não fazemos por en quanto nenhum tipo de diagnóstico.',
        'Prof. Dr. Oriel Herrera Bonilla (Lattes: https://lattes.cnpq.br/1987220130978704)',
        'Ciências Biológicas, Engenharia / Tecnologia, Ciências Agrárias',
        'oriel.herrera@uece.br',
        'http://uece.br/laboeco',
        NULL,
        '(85) 98807-4928/(85) 3101-9920',
        NULL,
        'CCS',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus do Itaperi, prédio do ISCB - Andar superior',
        'Colaboramos em parceira com projetos sobre Bioinvasão, Problemas de Salinidade e Fito-rremediação com recuperação de solos salinizados e aproveitamento de efluentes com fins econômicos sustentáveis, Recuperaçâo de áreas degradadas para evitar desertificação.',
        '01 Armário de ferro (FUNECE) 01 9674 Sim
02 CPU – Computador (SCTES) 01 71192 Sim
03 CPU – Computador (DEMAP) 01 48172 Sim
04 Monitor Lenovo (SCTES) 01 70874 Sim
05 Monitor LG (DEMAP) 01 48175 Sim
06 Impresora Epson Serie L110 (IEPRO) 01 3847 Sim
07 Estabilizador Microsol (SCTES) 01 68004 Sim
08 Estabilizador (DEMAP) 01 48178 Sim
09 Lupa estereoscópica MOTIC (DEMAP) 01 0026407 Sim
10 Lupa estereoscópica MOTIC (DEMAP) 01 0026408 Sim
11 Espectrofotômetro HACH (DEMAP) 01 58897F Sim
12 Estabilizador (FUNECE) 01 34876 Sim
13 Balança de Precisão (DEMAP) 01 58898F Sim
14 Balança analítica (DEMAP) 01 58899F Sim',
        NULL,
        14, 3, 2, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABOECO')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Produção Agrícola Sustentável'), ('Biodiversidade e Bioprospecção'), ('Educação')) AS t(tag);

-- [38/63] (Planilha Linha 39) Laboratório de Métodos Quantitativos em Ciências Sociais Aplicadas (LMQ)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Métodos Quantitativos em Ciências Sociais Aplicadas (LMQ)',
        'São realizadas aulas para repassar o conteúdo. A partir delas, desenvolvemos pesquisas e conteúdo nas redes sociais para divulgar e aplicar as técnicas estudadas.

Outras competências e atividades: Auxiliamos pesquisa de alunos e professores usando os métodos estudados no LMQ',
        'Prof. Dr. George Alberto de Freitas (Lattes: http://lattes.cnpq.br/7498636633439636)',
        'Ciências Sociais',
        'george.alberto@uece.br',
        NULL,
        NULL,
        '85997324444',
        NULL,
        'CESA',
        NULL,
        NULL,
        NULL,
        'Não há local físico',
        NULL,
        NULL,
        NULL,
        2, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Métodos Quantitativos em Ciências Sociais Aplicadas (LMQ)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Computação e Tecnologias da Informação'), ('Gestão')) AS t(tag);

-- [39/63] (Planilha Linha 40) Laboratório de Energias Renováveis - LER
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Energias Renováveis - LER',
        'Desenvolvemos pesquisas sobre hidrogênio verde, energias solar e eólica

Outras competências e atividades: Desenvolvemos pesquisas com especialistas do governo e municípios do Ceará em energias renováveis',
        'Prof. Dr. Lutero Carmo de Lima (Lattes: http://lattes.cnpq.br/9519603363578016)',
        'Ciências Exatas e da Terra',
        'lutero.lima@uece.br',
        'http://uece.br/ler',
        NULL,
        '(85)98933-1733 (85)3101-9904',
        NULL,
        'Centro de Ciências e Tecnologia (CCT)',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus do Itaperi, Predio 3, junto a Torre da Funceme',
        'Engenharia Elétrica da UFC, Engenharia do IFCE e Unifor | Sim. Com o IFCE',
        '2 sistemas fotovoltáicos, 1 árvore solar, computadores e instrumentos eletrônicos para aquisição e tratamentos de dados',
        NULL,
        10, 7, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Energias Renováveis - LER')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Energias Renováveis')) AS t(tag);

-- [40/63] (Planilha Linha 41) LABINFOR
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABINFOR',
        '●Fomentar aquisição de conhecimento em informática educativa e a realização de pesquisas científicas na graduação relacionadas às questões e problemáticas do campo da formação e atuação profissional.
●Promover o desenvolvimento de pesquisas acadêmicas e científicas aplicadas ao contexto educacional;
● Integrar alunos e professores em projetos interdisciplinares que envolvam pesquisa e inovação em ensino, aprendizagem, prática e formação de professores;
● Estimular a produção de artigos, relatórios e materiais com foco em soluções educacionais inovadoras;
● Apoiar parcerias institucionais entre universidade, escolas e redes de pesquisa;
● Disponibilizar software educativo e plataformas interativas que permitam o intercâmbio entre pesquisadores iniciantes e sêniores;

Outras competências e atividades: ● Incentivar a inclusão digital dos usuários do laboratório por meio das tecnologias assistivas.',
        'Prof. Dr. José Pedro Guimarães da Silva (Lattes: http://lattes.cnpq.br/5311347869868081)',
        'Ciências Biológicas, Engenharia / Tecnologia, Ciências Sociais, Ciências Humanas, Lingüística, Letras e Artes',
        'pedro.guimaraes@uece.br',
        NULL,
        NULL,
        '(81)98478-0352',
        'Curso de Pedagogia',
        'Centro de Educação (CED)',
        '07:30:00'::time,
        '21:00:00'::time,
        NULL,
        'Campus do Itaperi, Centro de Educação, primeiro andar',
        'São parceiros do Laboratório pesquisadores com os quais os professores da Pedagogia possuem articulação e que se encontram aglutinados em torno da Rede Inter-regional Norte, Nordeste e Centro-Oeste sobre Docência na Educação Básica e Superior (RIDES), da Rede de Estudos sobre Desenvolvimento Profissional de Professores (REDEP) e da Rede Educação Matemática Nordeste (REM-NE). Nesse sentido, são parceiros também os líderes das seguintes equipes: do Laboratório de Estudos e Pesquisas em Didática e Formação de Professores (LEPED/UFRJ); do grupo de estudo e de pesquisa sobre profissão docente (PRODOC/UFMG/FaE); do grupo Trabalho, Formação e Educação Superior (TRAFOR/UFPB); do grupo Ensino, Aprendizagem e Processos Educativos (GPENAPE/UFPE); do grupo Formação de Professores e Prática de Ensino (FOPPE/UFSC); do grupo Formação e Profissão Docente (FOPROFI/UFOP-MG); do grupo Docência, Narrativas e Diversidade na Educação (DIVERSO/UNEB).',
        'Possuímos Computadores e móveis para os mesmos.',
        NULL,
        1, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABINFOR')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [41/63] (Planilha Linha 42) Laboratório de Pesquisas Sociolinguísticas do Ceará - LAPESCE
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Pesquisas Sociolinguísticas do Ceará - LAPESCE',
        'Desenvolvemos pesquisa sobre o falar culto e popular de Fortaleza na perspectiva variacionista.

Outras competências e atividades: Consultoria para grupos de pesquisa recém criados que desejam trabalhar com montagem de bancos de dados de língua falada.',
        'profa. Dra. Aluiza Alves de Araújo (Lattes: http://lattes.cnpq.br/4488551503886186)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'aluiza.araujo@uece.br',
        'https://www.youtube.com/@SOCIOFORLAPESCE',
        NULL,
        '(85) 999122512/(85)31012032',
        'Programa de Pós-Graduação',
        'UECE no CH',
        '14:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Localizado no bloco A do prédio do Centro de Humanidades (campus Fátima) da Universidade Estadual do Ceará.',
        'Temos parcerias com colegas da UFC e da UNILAB',
        'Notebook, gravadores, fones de ouvido.',
        NULL,
        12, 3, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Pesquisas Sociolinguísticas do Ceará - LAPESCE')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [42/63] (Planilha Linha 43) LABPEM
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABPEM',
        'Desenvolvemos atividades de ensino e extensão que visem aprimorar o conhecimento na área de ensino em microbiologia, contribuindo para a formação inicial dos licenciados no curso de Ciências Biológicas da FECLESC

Outras competências e atividades: Realizamos atividades de formação continuada destinada a professores da educação básica do município de Quixadá.',
        'Prof(a). Dra. Maria Edite Bezerra da Rocha (Lattes: http://lattes.cnpq.br/8465805938814717)',
        'Ciências Biológicas, Engenharia / Tecnologia',
        'profa.edite@uece.br',
        NULL,
        NULL,
        '(85)987379776/(88)34451036',
        NULL,
        'Faculdade de Educação, Ciências e Letras do Sertão Central (FECLESC)',
        '08:00:00'::time,
        '19:00:00'::time,
        NULL,
        'Bloco de laboratórios',
        'Colaboração com o IFCE/Quixadá e a prefeitura de Quixadá',
        'Balança semi-analítica, microscópio óptico, pHmetro, destilador, estufa de secagem, microondas, computador, impressora.',
        NULL,
        7, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABPEM')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Educação')) AS t(tag);

-- [43/63] (Planilha Linha 44) Laboratório de Tradução Audiovisual (LATAV)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Tradução Audiovisual (LATAV)',
        'Pesquisas sobre tradução audiovisual acessível, principalmente em Legendagem para surdos e ensurdecidos, audiodescrição para pessoas cegas e tradução e interpretação da Língua de Sinais.

Outras competências e atividades: Realizamos traduções audiovisuais, no momento focando em acessibilidade de exposições de arte em museus.',
        'Profª. Drª. Alexandra Frazão Seoane (Lattes: http://lattes.cnpq.br/4084210096212472)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'alexandra.frazao@uece.br',
        'https://www.uece.br/ch/laboratorios/latav/',
        NULL,
        '85 9 9242-0950',
        'Curso de Pós-graduação em Linguística Aplicada',
        'Centro de Humanidades',
        '14:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Centro de Humanidade, Sala A-107',
        'Colaboração principalmente com o curso de Letras Libras e o curso de Arquitetura e Urbanismo e Design, ambos da UFC, e museus da cidade de Fortaleza, como MAUC e MFF. | Sim, colaboramos com pesquisadores da UFC e do Instituto Politécnico de Bragança em Portugal.',
        'Atualmente o laboratório conta com uma TV, uma cabine de isolamento acústico, dois notebooks e aparelhos de tradução simultânea.',
        NULL,
        20, 3, 7, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Tradução Audiovisual (LATAV)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Letras'), ('Linguística'), ('Tradução e Educação')) AS t(tag);

-- [44/63] (Planilha Linha 45) Laboratório de Conservação de Cervídeos Neotropicais (LACCERNE)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Conservação de Cervídeos Neotropicais (LACCERNE)',
        'O LACCERNE realiza atividades de pesquisa em cervidologia, com ênfase em estudos genéticos e moleculares voltados para a conservação de cervídeos neotropicais do Nordeste, especialmente do Ceará. Pesquisas do laboratório incluem: filogenia decifrada por abordagens moleculares e citogenéticas, validação de amostras minimamente invasivas como fontes de células para biobancos, estudo de diversidade genética populacional através de marcadores mitocondriais e microssatélites, além de diagnóstico molecular de zoonoses.

Outras competências e atividades: O LACCERNE acolhe cervídeos neotropicais oriundos do tráfico de animais no Estado do Ceará, fornecendo condições de sobrevivência e disponibilizando a identificação genética dos mesmos, bem como a conservação de seu material genético em criobanco.',
        'Profa. Dra. Luciana Magalhães Melo (Lattes: http://lattes.cnpq.br/9411700765548735)',
        'Ciências Biológicas, Engenharia / Tecnologia, Ciências Agrárias',
        'lab.cervideos@uece.br',
        NULL,
        'https://www.instagram.com/labcervideos_uece/',
        'WhatsApp: 85 999440352 / Fixo: 85 31019861',
        'Curso de Medicina Veterinária',
        'Faculdade de Veterinária (FAVET)',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus do Itaperi, Programa de Pós-Graduação em Ciências Veterinárias (PPGCV)',
        'O LACCERNE trabalha em parceria com o Núcleo de Pesquisa e Conservação de Cervídeos (NUPECCE) da Universidade Estadual Paulista (UNESP), campus de Jaboticabal-SP e o Muséum National d''Histoire Naturelle (França). | Sim, temos parceria com a ONG Instituto Pró-Silvestre (IPS), Núcleo de Pesquisa e Conservação de Cervídeos (NUPECCE) da Universidade Estadual Paulista (UNESP) de Jaboticabal e o Muséum National d''Histoire Naturelle (França).',
        'O laboratório conta com infraestrutura para realização de técnicas moleculares (como PCR convencional e em tempo real), cultivo de células (como incubadora de CO2 e fluxo laminar), além de microscopia de light-sheet (MLS). Adicionalmente, conta com instalações adaptadas para cervídeos.',
        NULL,
        11, 3, 2, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Conservação de Cervídeos Neotropicais (LACCERNE)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biotecnologia'), ('Biodiversidade e Bioprospecção'), ('Genética animal'), ('Biologia molecular e Conservação de espécies animais')) AS t(tag);

-- [45/63] (Planilha Linha 46) Laboratório de Ensino e Pesquisa em Língua Portuguesa
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Ensino e Pesquisa em Língua Portuguesa',
        'Desenvolvemos atividades de pesquisa e ensino que envolvam a Língua Portuguesa, a Linguística e as Literaturas em Língua Portuguesa.

Outras competências e atividades: Auxiliar nas atividades do curso de Letras Língua Inglesa quando solicitado pelo Coordenação e/ou professores.',
        'Profa. Dra. Ariane Silva da Costa Sampaio (Lattes: http://lattes.cnpq.br/2515053016119939)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'ariane.sampaio@uece.br',
        NULL,
        NULL,
        '(83)981419592',
        'Curso de Letras',
        'Faculdade de Educação Ciências e Letras de Iguatu - FECLI',
        '07:00:00'::time,
        '22:00:00'::time,
        NULL,
        'Campus Multi-institucional Humberto Teixeira, Bloco G',
        NULL,
        'Possuímos uma televisão, um aparelho de som e móveis como carteiras, mesas e um armário.',
        NULL,
        NULL, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Ensino e Pesquisa em Língua Portuguesa')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [46/63] (Planilha Linha 47) LAQAM
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LAQAM',
        'Desenvolvimento de Metodologias Analíticas
Abertura de amostras
Monitoramento Ambiental de Águas e Efluentes
Estudos de remoção de metais pesados através de biossorção
Recondicionamento de reagentes para uso permanente em laboratórios de ensino em química.

Outras competências e atividades: Damos suporte técnico e subsídios a projetos de pesquisa dos professores do LAQAM ou em colaboração com outros laboratórios; Abrigamos pesquisas objetivando a geração de trabalho acadêmico, de conclusão de curso, dissertação de mestrado, tese de doutorado e publicação científica.',
        'Prof. Dr. Carlos Emanel de Carvalho Magalhães (Lattes: http://lattes.cnpq.br/9154043780436433)',
        'Ciências Exatas e da Terra',
        'prof.emanuel@uece.br',
        NULL,
        NULL,
        '85994083171',
        NULL,
        'Centro de Ciências e Tecnologia (CCT)',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus do Itaperi, Prédio S, Sala 4',
        'Colaboramos com o Laboratório de Análise de Traços da UFC em pesquisas sobre quantificação de elementos químicos nas mais diversas amostras..',
        'No laboratório, tem-se para a execução dos experimentos inerentes aos estudos propostos nas linhas de pesquisa desenvolvidas a disposição de alguns equipamentos, além de contar com o suporte de equipamentos de outros laboratórios. Segue a lista dos equipamentos/instrumentos encontrados no LAQAM.

• Espectrômetro da absorção atômica
• Estufa de secagem
• Forno Mufla
• Autoclave
• Balança analítica de precisão 0,1 mg
• Destilador
• Agitador Magnético com aquecimento
• Condutivímetro de bancada
• pHmetro de bancada
• Eletrodos íon-seletivo
• Compressor de ar comprimido
• Cilindro de acetileno para absorção atômica
• Espectrofotômetro UV/VIS
• Centrífuga
• Vidrarias para análise volumétrica',
        NULL,
        4, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LAQAM')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Química analítica e análises')) AS t(tag);

-- [47/63] (Planilha Linha 48) LIRPh - Laboratório Integrado de Residência Pedagógica da História
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LIRPh - Laboratório Integrado de Residência Pedagógica da História',
        'Pesquisa ˜Ele(a) é cheio(a) de História: trajetórias de professores coformadores, "O luar do sertão me conta uma História de você": cultura junina e educação histórico.

Outras competências e atividades: Apoio ao PIBID e as disciplinas de estágio.',
        'Profa. Dra. Lidia Noemia Silva dos Santos (Lattes: http://lattes.cnpq.br/3380009049467052)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'lirp.historia@uece.br',
        NULL,
        NULL,
        '85981915235',
        NULL,
        'Faculdade de Educação, Ciências e Letras do Sertão Central',
        '09:00:00'::time,
        '20:00:00'::time,
        NULL,
        'FECLESC - Sala vizinha ao Auditório Cego Aderaldo',
        'GT de Ensino de História do Ceará - Anpuh/CE
Associação Brasileira de Ensino de História (ABEH)
LEAH - Laboratório de Ensino de Aprendizagem Histórica da UFC',
        'computadores, multifuncionais, microfone de lapela, tripé, projetor de multimidia',
        NULL,
        8, 1, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LIRPh - Laboratório Integrado de Residência Pedagógica da História')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação'), ('Ensino de História')) AS t(tag);

-- [48/63] (Planilha Linha 49) Laboratório de Ecofisiologia Vegetal (ECOFISIO)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Ecofisiologia Vegetal (ECOFISIO)',
        'O Laboratório de Ecofisiologia Vegetal (ECOFISIO) é um centro de pesquisa da UECE
dedicado ao estudo da fisiologia das plantas, com especial atenção às espécies nativas.
Nosso foco principal está na compreensão dos processos fisiológicos que regem o
crescimento, desenvolvimento e adaptação das plantas em seus ambientes naturais.
Nossas atividades abrangem uma variedade de áreas, incluindo estudos detalhados sobre
fenologia, fisiologia de sementes e o comportamento pós-colheita de frutos nativos. Além
disso, estamos engajados na pesquisa de Plantas Alimentícias Não Convencionais (PANCs)
e plantas bioativas, explorando seu potencial nutricional e medicinal.

Outras competências e atividades: O ECOFISIO desempenha um papel crucial no ensino de botânica, fornecendo aos estudantes uma base sólida em fisiologia vegetal e promovendo a compreensão da importância das plantas em nosso ambiente.',
        'Prof. Dr. Eliseu Marlônio Pereira de Lucena (Lattes: http://lattes.cnpq.br/2639402429072222)',
        'Ciências Biológicas, Engenharia / Tecnologia, Ciências da Saúde, Ciências Agrárias',
        'eliseu.lucena@uece.br',
        NULL,
        NULL,
        '(85) 98899-3765/ Fixo (85) 3101-9737',
        'Curso de Ciências Biológicas',
        'Centro de Ciências da Saúde (CCS)',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus do Itaperi, vizinho a Fábrica de Ração',
        'Laboratório de Ecologia da UECE (LABOECO)
Embrapa Agroindústria Tropical
Universidade Federal do Ceará (UFC)
Universidade Federal de Campina Grande (UFCG) | Sim, fizemos um Acordo de Transferência de Material - ATM entre a Empresa Brasileira de Pesquisa Agropecuária - EMBRAPA/Embrapa Recursos Genéticos e Biotecnologia - CENARGEM e a Universidade Estadual do Ceará - UECE/Laboratório de Ecofisiologia Vegetal - ECOFISIO, no qual recebemos 17 genótipos de fava oriundos de vários municípios do estado do Ceará, a fim de realizamos uma pesquisa para recomendarmos os genótipos tolerantes à seca para o estado.',
        'O laboratório está equipado com uma ampla variedade de instrumentos e dispositivos,
incluindo espectrofotômetros, balanças analíticas, blocos digestores, medidores de pH,
paquímetros digitais, agitadores, estufas, centrífugas, capela, e muito mais. Esses
equipamentos são essenciais para conduzir uma variedade de experimentos e análises,
garantindo assim que as pesquisas sejam realizadas de forma eficiente e precisa.',
        NULL,
        14, 1, 2, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Ecofisiologia Vegetal (ECOFISIO)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Produção Agrícola Sustentável'), ('Biodiversidade e Bioprospecção'), ('Educação')) AS t(tag);

-- [49/63] (Planilha Linha 50) Laboratório de Polissacarídeos Bioativos (LAPOBIO)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Polissacarídeos Bioativos (LAPOBIO)',
        'O LAPOBIO realiza pesquisas na área de Bioquímica, com ênfase em Bioquímica vegetal, atuando principalmente nos seguintes temas: purificação e caracterização química de polissacarídeos de algas marinhas e plantas superiores, visando a avaliação dos seus efeitos biológicos in vitro, ex vivo e in vivo. O laboratório realiza a extração, purificação por processos cromatográficos e análise química de polissacarídeos obtidos de plantas, além de realizar estudos destas moléculas em eventos da hemostasia (coagulação sanguínea, agregação plaquetária e em modelos de trombose) no laboratório anexo ao LAFFIN (situado no ISCB-UECE).

Outras competências e atividades: Extração e isolamento de polissacarídeos de algas marinhas; avaliação de atividade antioxidante in vitro.',
        'Prof. Dra. Maria Gonçalves Pereira (Lattes: http://lattes.cnpq.br/4714803028499566)',
        'Ciências Biológicas, Engenharia / Tecnologia',
        'mariag.pereira@uece.br',
        NULL,
        'https://www.instagram.com/lapobiouece/',
        '85 986092112',
        NULL,
        'Faculdade de Educação, Ciências e Letras do Sertão Central (FECLESC)',
        '07:00:00'::time,
        '19:00:00'::time,
        NULL,
        'Campus da FECLESC, 3º pavilhão.',
        'Laboratório de Fisio-Farmacologia da Inflamação – LAFFIN-ISCB/UECE
Laboratório de Estudos da Fisio-Farmacologia Gastrintestinal - LEFFAG/UFC
Laboratório de Patologia Bucal - UFC
Laboratório de tecido conjuntivo - UFRJ | Sim. UFRJ (participante do INCT 2025 em Glicobiologia).',
        'O laboratório dispõe de bomba peristáltica, coletor de frações, sistema de eletroforese, pHametro de bancada, rota-evaporador com bomba de vácuo, destilador de água, liofilizador de bancada, centrífuga de bancada, espectrofotômetro visível, agitadores magnéticos com e sem aquecimento, vortex, estufa, banho-maria, geladeiras e banho ultrassônico.',
        NULL,
        8, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Polissacarídeos Bioativos (LAPOBIO)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Fármacos'), ('Biotecnologia'), ('Biodiversidade e Bioprospecção')) AS t(tag);

-- [50/63] (Planilha Linha 51) Herbário do Museu de História Natural do Ceará (MHNCE-HER) Prof. Dias da Rocha
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Herbário do Museu de História Natural do Ceará (MHNCE-HER) Prof. Dias da Rocha',
        'O MHNCE-HER é um espaço de pesquisa e preservação da diversidade vegetal.
Realizamos estudos abrangentes, incluindo taxonomia vegetal, florística, fitossociologia,
fitogeografia, morfologia e anatomia vegetal. Além disso, nossas atividades se estendem
para a ecofisiologia vegetal, ecologia vegetal e etnobotânica.

Outras competências e atividades: Também desempenhamos um papel essencial no ensino em botânica. Nosso herbário abriga uma extensa coleção de espécimes botânicos, que servem como uma importante fonte de dados para pesquisas científicas e contribuem para a conservação da flora regional.',
        'Prof. Dr. Eliseu Marlônio Pereira de Lucena (Lattes: http://lattes.cnpq.br/2639402429072222)',
        'Ciências Biológicas, Engenharia / Tecnologia, Ciências da Saúde, Ciências Agrárias',
        'eliseu.lucena@uece.br',
        NULL,
        NULL,
        '(85) 98899-3765/ Fixo (85) 3101-9737',
        'Curso de Ciências Biológicas',
        'Centro de Ciências da Saúde (CCS)',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus do Itaperi, vizinho a Fábrica de Ração',
        'Laboratório de Ecologia(LABOECO)
Embrapa Agroindústria Tropical
Universidade Federal do Ceará(UFC)
Universidade Federal de Campina Grande(UFCG)
Secretaria Estadual do Meio Ambiente e Mudança do Clima (SEMA) | Sim, fizemos um Termo de Cooperação Técnica entre a Secretaria Estadual do Meio Ambiente e Mudança do Clima (SEMA) e a Universidade Estadual do Ceará (UECE)/ Herbário do Museu de História Natural do Ceará (MHNCE-HER), objetivando implementar o Programa de Valorização de Espécies Vegetais Nativas do Ceará e o Projeto de Florestamento, Reflorestamento e Educação Ambiental do Ceará, no âmbito do Programa Ceará Mais Verde, no tocante ao desenvolvimento de estudos relativos à flora cearense.',
        'O laboratório possui uma ampla gama de equipamentos e suprimentos, como um programa
Brahms, um computador, uma impressora e um refrigerador frost free de 358 L. Também
estão disponíveis um estereoscópio binocular, duas mesas, seis cadeiras e três armários de
aço para herbário. Além disso, há cinco lupas de bolso, ferramentas de jardinagem, prensas
de campo, cordas, perneiras e capas de chuva. Para atividades de escritório, há uma
variedade de materiais, incluindo papel, carimbos, tesouras, estiletes, tubos de cola, álcool,
pulverizadores, linha, cera de abelha, agulhas e cânfora.',
        NULL,
        14, 1, 2, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Herbário do Museu de História Natural do Ceará (MHNCE-HER) Prof. Dias da Rocha')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Produção Agrícola Sustentável'), ('Biodiversidade e Bioprospecção'), ('Educação')) AS t(tag);

-- [51/63] (Planilha Linha 52) LABORATÓRIO DE PRÁTICAS EM QUÍMICA (LAPQ)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABORATÓRIO DE PRÁTICAS EM QUÍMICA (LAPQ)',
        'Práticas Experimentais das diferentes disciplinas em química que auxiliam a parte teórica de cada disciplina

Outras competências e atividades: Recebemos visitas de diferentes escolas públicas e privadas',
        'Prof. Dr Dilton Gonçalves Teixeira (Lattes: http://lattes.cnpq.br/4170354879031761)',
        'Ciências Exatas e da Terra',
        'dilton.teixeira@uece.br',
        NULL,
        NULL,
        '(85)986368113',
        'Curso de Química Licenciatura',
        'Centro de Ciências e Tecnologia (CCT)',
        '08:00:00'::time,
        '22:00:00'::time,
        NULL,
        'Campus Itaperi Bloco E',
        'Não temos colaboração, recebemos doações de equipamentos e reagentes usados e todos sem validade | Não. Recebemos doações de reagente e equipamentos usados e obsoletos',
        'Destilador de água, reagentes sem validade para as práticas experimentais em química e equipamentos como estufa e outros equipamentos obsoletos.',
        NULL,
        326, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABORATÓRIO DE PRÁTICAS EM QUÍMICA (LAPQ)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação'), ('Práticas das Disciplinas Específicas de Química (Ex: Quimica Geral I)')) AS t(tag);

-- [52/63] (Planilha Linha 53) Laboratório de Formação em Cultura Popular Nordestina e Ibérica (LABSUL)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Formação em Cultura Popular Nordestina e Ibérica (LABSUL)',
        'O Laboratório de Formação em Cultura Popular Nordestina e Ibérica (LABSUL), vinculado à Faculdade de Educação, Ciências e Letras do Sertão Central (FECLESC/UECE), tem se consolidado como um importante espaço de preservação e inovação cultural no Ceará. Com sede em Quixadá, o LABSUL tem realizado iniciativas pioneiras que unem a valorização da literatura de cordel e a promoção da economia criativa na região.Uma das principais frentes de trabalho do LABSUL é a integração entre cultura popular e economia criativa. O laboratório tem incentivado a conexão entre os produtores culturais da região e iniciativas de sustentabilidade econômica, como feiras de cordel e de gravura, que se tornaram parte da programação cultural do Sertão Central. Essa abordagem não apenas fortalece a tradição cultural, mas também contribui para o desenvolvimento territorial e econômico das comunidades envolvidas.

Outras competências e atividades: Tradução da poesia popular chilena e cubana.',
        'Prof. Dr. Rodrigo de Albuquerque Marques (Lattes: http://lattes.cnpq.br/0989290960066347)',
        NULL,
        'rodrigo.marques@uece.br',
        'https://mapacultural.secult.ce.gov.br/espaco/7321/',
        NULL,
        '(88) 999561200',
        NULL,
        'FECLESC',
        '08:00:00'::time,
        '21:30:00'::time,
        NULL,
        'Espaço físico no campus da FECLESC',
        'Casa de Saberes Cego Aderaldo; Casa Antonio Conselheiro (ambos equipamentos da SECULT); Fundação Cultural Rachel de Queiroz (Secretaria de Cultura de Quixadá); GETETE-UNICAMP (Grupo de Estudo das Transformações Econômicas e Territoriais) | Sim, com a Casa de Saberes Cego Aderaldo; Casa Antonio Conselheiro (ambos equipamentos da SECULT); Fundação Cultural Rachel de Queiroz (Secretaria de Cultura de Quixadá); GETETE-UNICAMP (Grupo de Estudo das Transformações Econômicas e Territoriais)',
        'Bancada para gravura; Goivas, prensa para gravura, guilhotina, impressora computador e insulmos para xilogravura e linoleogravura',
        NULL,
        7, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Formação em Cultura Popular Nordestina e Ibérica (LABSUL)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação'), ('Cultura Popular Nordestina')) AS t(tag);

-- [53/63] (Planilha Linha 54) Laboratório de Educação Matemática da FECLESC (LaboMática)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Educação Matemática da FECLESC (LaboMática)',
        'O Laboratório de Educação Matemática da FECLESC – LaboMática tem por competência proporcionar aos usuários melhor compreensão da Matemática, promovendo o encontro entre teoria e prática, onde os fenômenos educativos que usam recursos didáticos poderão ser estudados, planejados e utilizados. O LaboMática é essencialmente um lugar de estudo e aprendizagem, onde se encontram variados tipos de materiais, devidamente organizados e facilmente acessíveis para serem utilizados por professores, alunos e pessoas da comunidade externa. Pretende-se ainda que contribua para incentivar a realização de atividades práticas com auxílio de recursos didáticos. Sendo assim, o Laboratório tem como principais funções fornecer aos seus usuários materiais que possam auxiliar nas atividades de ensino, pesquisa e extensão em Educação Matemática.

Outras competências e atividades: Para atender ao que lhe compete, o LaboMática tem como objetivo geral desenvolver atividades de ensino, pesquisa e extensão em Educação Matemática, visando a ampliação das ideias e ações nos campos teórico e prático dessa área do saber científico e profissional e como objetivos específicos: 1) promover ações que possibilitem a aprendizagem/compreensão dos conteúdos matemáticos e dos pressupostos teórico-metodológicos da Educação Matemática, na formação inicial de licenciandos, nos cursos de Pedagogia e Matemática; 2) proporcionar atividades de extensão para a formação continuada de professores da Educação Infantil, Ensino Fundamental e Ensino Médio, de modo a contribuir para a melhoria do ensino de Matemática na Educação Básica; e 3) refletir sobre as experiências de ensino e extensão realizadas pelo LaboMática e na Educação Básica, sistematizá-las e utilizá-las como meio de construção do conhecimento, na produção de trabalhos científicos, bem como na socialização/divulgação dos resultados, de modo a contribuir com a ampliação das pesquisas e produções nesse campo do saber científico e profissional.',
        'Prof. Dr. Francisco Edisom Eugenio de Sousa (Lattes: https://lattes.cnpq.br/1626910802465251)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'feclesc@uece.br',
        NULL,
        NULL,
        '(88) 9 9286-5333',
        'Curso de Pedagogia',
        'Faculdade de Educação, Ciências e Letras do Sertão Central (FECLESC)',
        '08:00:00'::time,
        '21:30:00'::time,
        NULL,
        'Campus da FECLESC (Quixadá).',
        'Temos participação na formação inicial de professores nos cursos de Pedagogia e Matemática, com o uso de recursos didáticos, e na formação continuada de professores que ensinam Matemática em escolas públicas de Quixadá e Regiões do Sertão Central e Maciço do Baturité, em atividades como seminários, palestras e oficinas, e em eventos escolares (Semana da Matemática, oficinas etc.) promovidos por docentes e discentes. | O LaboMática já fez parcerias com escolas, para a formação continuada de professores. Atualmente, não conta com parcerias.',
        'Armários, estantes, mesas, cadeiras, 1 computador e recursos didáticos para o ensino de Matemática.',
        NULL,
        8, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Educação Matemática da FECLESC (LaboMática)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [54/63] (Planilha Linha 55) Laboratório de Dietética e Análise Sensorial (LADAS)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Dietética e Análise Sensorial (LADAS)',
        'Realização das aulas práticas das disciplinas acima citadas.

Outras competências e atividades: Alunos da pós-graduação - mestrado em nutrição e saúde podem utilizar o laboratório para preparações com alimentos',
        'Profa. Dra. Maria Cecilia Oliveira da Costa (Lattes: http://lattes.cnpq.br/8931287092064357)',
        'Ciências da Saúde',
        'maria.costa@uece.br',
        NULL,
        NULL,
        '(85)999289927/(85) 31019817',
        'Curso de Nutrição',
        'Centro de Ciências da Saúde',
        '07:30:00'::time,
        '17:30:00'::time,
        NULL,
        'Campus do Itaperi, vizinho a PRAE',
        'O LADAS ainda atende as solicitações de aulas práticas de professores da Tecnologia de Alimentos e Nutrição Materno-Infantil, bem como alunos do Mestrado em Nutrição e Saúde no desenvolvimento de pesquisa com alimentos.',
        'O LADAS possui apenas utensílios e equipamentos que são utilizados em preparações com alimentos in natura e minimamente processados.',
        NULL,
        NULL, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Dietética e Análise Sensorial (LADAS)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [55/63] (Planilha Linha 56) Laboratório Experimental de Rastreamento Ocular (LERO)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório Experimental de Rastreamento Ocular (LERO)',
        'Desenvolvemos pesquisas experimentais cognitivas sobre o processamento das informações em textos verbo-imagéticos com leitores experientes e em desenvolvimento com o uso do rastreador ocular. Desenvolvemos também estudos sobre desenvolvimento e aquisição de linguagem, tradução audiovisual acessível e legendagem. Realizamos pesquisas qualitativas focadas na avaliação da leitura de textos e materiais didáticos, assim como na formação docente, buscando estabelecer um acervo de dados para documentar investigações em andamento e/ou concluídas.

Outras competências e atividades: Promovemos seminários, encontros, workshops e oficinas para discutir temas pertinentes e difundir os estudos realizados no LERO.',
        'Prof. Dr. Antonia Dilamar Araújo (Lattes: http://lattes.cnpq.br/0138358532764603)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'dilamar.araujo@uece.br',
        NULL,
        NULL,
        '(85) 99993-9912',
        'Curso de Letras e Programa de Pós-graduação em Linguística Aplicada',
        'Centro de Humanidades (CH)',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus de Fátima, Prédio CCLIN, Sala 104',
        'Programa de Pós-graduação em Linguística aplicada (PosLA), Universidade Federal do Ceará (UFC) e Instituto Politécnico de Bragança - Portugal | Sim. mantemos parcerias com o Laboratório de Pesquisas Cognitivas da Universidade Federal do Ceará e com o Instituto Politécnico de Bragança- Portugal',
        'Possuímos um rastreador ocular sem funcionamento, um rastreador portátil em funcionamento, 1 computador, mesas e armários.',
        NULL,
        30, 10, 7, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório Experimental de Rastreamento Ocular (LERO)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [56/63] (Planilha Linha 57) LAPHEM
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LAPHEM',
        'Desenvolvimento de pesquisas nas áreas de História, Ensino e Memória; produção de documentos históricos obtidos por de entrevistas. Arquivamento de documentos obtidos por meio da História oral.',
        'Prof. Dr. Manoel Carlos Fonseca de Alencar (Lattes: http://lattes.cnpq.br/0820314571739273)',
        'Ciências Sociais',
        'manoel.alencar@uece.br',
        NULL,
        NULL,
        '(88) 3445-1036 - (85)996427488',
        'Curso de História',
        'FECLESC',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'CAMPUS DA FECLESC',
        NULL,
        'mesas, cadeiras, estantes, quadro branco',
        NULL,
        10, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LAPHEM')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [57/63] (Planilha Linha 58) Cátedra Paulo Freire FECLESC/UECE
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Cátedra Paulo Freire FECLESC/UECE',
        'O Laboratório Cátedra Paulo Freire da FECLESC/UECE desenvolve um conjunto de ações voltadas para o fortalecimento da formação inicial e continuada de professores, a promoção da alfabetização científica crítica, o estímulo à práxis pedagógica reflexiva e o diálogo permanente entre universidade e sociedade. Inspiradas nos princípios da pedagogia freireana, essas ações são organizadas em três eixos principais — ensino, pesquisa e extensão — assegurando a articulação entre teoria e prática, cultura e política, ciência e transformação social.

Outras competências e atividades: Relizamos: Integração com os cursos de licenciatura da FECLESC; Criação e oferta de oficinas, grupos de estudo e disciplinas optativas; Promoção da monitoria acadêmica e tutoria solidária; Produção de materiais didáticos freireanos; Desenvolvimento de pesquisas sobre formação docente e pedagogia freireana; Articulação com grupos de pesquisa e programas institucionais; Formação continuada de professores da rede pública; Atuação em comunidades escolares e espaços educativos não formais.',
        'Prof. Dr. Manuel Bandeira dos Santos Neto (Lattes: http://lattes.cnpq.br/8295893655828257)',
        'Ciências Exatas e da Terra, Ciências Sociais, Ciências Humanas, Lingüística, Letras e Artes',
        'manuel.bandeira@uece.br',
        NULL,
        NULL,
        '85981514805',
        'Curso de Licenciatura em Química',
        'Faculdade de Educação, Ciências e Letras do Sertão Central (FECLESC)',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus Quixadá, antiga sala da coordenação do cursinho',
        'Colaboração com o Programa de Pós-Graduação em Ensino –POSENSINO/UERN/UFERSA/IFRN; com a Cátedra Paulo Freire na UFRPE; com Programa de Pós-graduação em Ensino de Ciências e Matemática (PGECM) do IFCE; com o Grupo de Estudos e Pesquisas em Formação Docente - GEFOR/UFERSA; com o Grupo de Pesquisa Formação e Prática Pedagógica de Professores de Ciências e Biologia - FORBIO/UFRPE; Faculdade Dom Adelio Tomasin - FADAT.',
        'uma Mesa e 4 cadeiras.',
        NULL,
        25, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Cátedra Paulo Freire FECLESC/UECE')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [58/63] (Planilha Linha 59) Laboratório de Estudos Urbanos e da Cidade - LEURC
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório de Estudos Urbanos e da Cidade - LEURC',
        'Nossas pesquisas concentram-se na subárea da Geografia Urbana, cujos temas envolvem: Cidades médias e rede urbana: reestruturação urbana e reestruturação das cidades; Fragmentação socioespacial e segregação socioespacial; Comércio e consumo urbano; Tendências recentes da rede urbana cearense; A cidade e o urbano na perspectiva do ensino da Geografia escolar; Estudo de mercados imobiliários locais e dinâmica imobiliária nacional

Outras competências e atividades: Desenvolvemos projetos de extensão em espaços escolares voltados ao tema das cidades educadoras',
        'Wagner Vincicus Amorin (Lattes: http://lattes.cnpq.br/2836208805454597)',
        'Ciências Humanas, Lingüística, Letras e Artes',
        'wagner.amorin@uece.br',
        'https://leurcuece.wixsite.com/my-site-3',
        NULL,
        '85-999309886 ou 31019964',
        NULL,
        'CCT',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Prédio do ProPGeo',
        'Colaboramos com a Rede de Pesquisadores de Cidades Médias (ReCiMe), com o Observatório Nacional de Monitoramento e Avaliação de Dinâmicas Imobiliárias e Fundiárias (ONDI, CNPq - Edital Pró-humanidades), com o Laboratório de Estudos Urbanos e Regionais, da UVA e com o Grupo de Pesquisa Produção do Espaço e Redefinições Regionais (GAsPERR - FCT-UNESP, Presidente Prudente/SP) | através de um projeto de extensão temos uma parceria firmada com o Colégio Estadual Liceu do Ceará - EEMTI',
        'Equipamentos:
* Dois notebooks Dell Inspiron 14 - 5440: i7 14 geração, 16GB RAM DDR5, Placa de Video NVidia de 2GB DDR6, SSD 512GB;
* Três Notebooks Asus Vivobook 16, Intel Core i7 1255U, 16GB, 512GB SSD, Tela 16",Windows 11
* Um miniPC optiplex Dell - i7 com monitor (convênio SME)
* Dois notebooks Dell 14” processador Inter Core i7 (convênios SME e SEDUC)
* Dois projetores de multimídia Epson, modelo Powerlite E20

Estrutura:
* uma mesa de reuniões de oito lugares;
* 5 escrivaninhas individuais;
* uma bancada de trabalho de dois lugares;
* 4 estantes metálicas de livros;
* 1 armário em MDF de três portas multiuso;
* 1 armário em MDP com duas portas;
* 1 balcão em MDP;
* 1 gelágua de coluna Esmaltec;
* 16 cadeiras almofadadas;',
        NULL,
        36, 10, 6, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório de Estudos Urbanos e da Cidade - LEURC')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação'), ('Geografia Urbana')) AS t(tag);

-- [59/63] (Planilha Linha 60) LAPEF
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LAPEF',
        'A principal competência do LAPEF é atender as necessidades de atividades experimentais dos cursos oferecidos na UECE-FECLI que necessitem de práticas laboratoriais de Física.

Outras competências e atividades: Historicamente o LAPEF vem atendendo também escolas de Iguatu em visitas técnicas guiadas, como atividades de extensão universitária. Além disso, vem contando com suporte de bolsistas e monitores contribuindo com a parte administrativa do laboratório e no desenvolvimento de atividades de pesquisa voltadas ao Ensino de Física. Assim, o LAPEF atende os três eixos universitários na UECE, o ensino, a pesquisa e a extensão.',
        'Prof. Dr. Benjamim Zucolotto (Lattes: http://lattes.cnpq.br/7789763858296559)',
        'Ciências Exatas e da Terra',
        'benjamim.zucolotto@uece.br',
        NULL,
        NULL,
        '(55) 99933-1218',
        NULL,
        'Faculdade de Educação, Ciências e Letras de Iguatu (FECLI)',
        NULL,
        NULL,
        NULL,
        'Campus FECLI, Sala LAPEF',
        NULL,
        'Laboratório de Pesquisa e Ensino de Física (LAPEF) possui uma aparelhagem e instrumentação adequadas ao ensino das principais áreas da física, a saber: Mecânica, Termodinâmica, Eletromagnetismo, Óptica, Fluidos e Física Moderna.',
        NULL,
        1, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LAPEF')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Educação')) AS t(tag);

-- [60/63] (Planilha Linha 61) LADIAR
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LADIAR',
        'Pesquisas ligadas a transplantes ovarianos de animais domésticos e ultrassonografia veterinária

Outras competências e atividades: Diagnóstico por Imagem Veterinária',
        'Prof. Dr. Dárcio Ítalo Alves Teixeira (Lattes: http://lattes.cnpq.br/8917410221680146)',
        'Ciências Agrárias',
        'darcio.teixeira@uece.br',
        NULL,
        NULL,
        '(85)31019850',
        NULL,
        'Faculdade de Veterinária',
        '08:00:00'::time,
        '17:00:00'::time,
        NULL,
        'Campus do Itaperi, Hospital Veterinário',
        'Fiocruz, SIU (Southern Illinois University) - EUA | Sim, participamos do Projeto Cientista Chefe junto a Secretaria de Desenvolvimento Econômico do Estado (SDE) e FUNCAP',
        'Ultrassom, banho maria, microscópio, placa aquecedora.',
        NULL,
        7, 3, 1, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LADIAR')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('PESQUISA')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Biotecnologia')) AS t(tag);

-- [61/63] (Planilha Linha 62) Laboratório Serviço de Psicologia Aplicada (SPA)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratório Serviço de Psicologia Aplicada (SPA)',
        'O SPA oferece estágio supervisionado aos alunos de 8º, 9º e 10º semestre do Curso de Psicologia; dá suporte aos docentes, cujas disciplinas estejam relacionadas às atividades do SPA; serve de espaço de pesquisa para docentes e discentes do curso de Psicologia; e prestar, à comunidade, serviço de natureza da clínica psicológica.

Outras competências e atividades: Para o paciente ser atendido no serviço, precisa inicialmente passar por uma triagem para verificar a demanda trazido e se é atendida pelo serviço.',
        'Profa. Dra. Thicianne Malheiros da Costa (Lattes: http://lattes.cnpq.br/3037080320824888)',
        'Ciências da Saúde, Ciências Humanas, Lingüística, Letras e Artes',
        'spa.uece@uece.br',
        NULL,
        NULL,
        'WhatsApp: (85) 99927-0871 / Fixo (85) 3101-9981',
        'Curso de Psicologia',
        'Centro de Humanidades (CH)',
        '08:00:00'::time,
        '18:00:00'::time,
        NULL,
        'Campus do Itaperi, Anexo ao bloco P',
        'O SPA recebe pacientes, tanto por demanda espontânea, como encaminhados de outros serviços, tais como instituições de saúde, de educação e de assistência social. Essas instituições têm sido, prioritariamente, hospitais da rede pública, rede de atenção psicossocial, conselhos tutelares, Centros de Referência em Assistência Social, rede de atenção primária à saúde, escolas públicas de ensino infantil, fundamental e médio, ONGs, entre outras.',
        'Possuímos um computador, um notebook, testes psicológicos, armários para armazenar prontuários e testes psicológicos, mesas, cadeiras, brinquedos.',
        NULL,
        105, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratório Serviço de Psicologia Aplicada (SPA)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biologia'), ('Ciências Biomédicas e da Saúde'), ('Educação')) AS t(tag);

-- [62/63] (Planilha Linha 63) LABORATÓRIO DE ENSINO, PESQUISA E EXTENSÃO EM BIOLÓGICAS – LEPECBIO
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'LABORATÓRIO DE ENSINO, PESQUISA E EXTENSÃO EM BIOLÓGICAS – LEPECBIO',
        'O LEPECIBIO atende:
• Atividades de ensino relacionadas à
o Aulas (teóricas/práticas) das disciplinas de Microbiologia, Biologia Celular, Biologia Molecular, Biotecnologia, Bioquímica, Imunologia, Técnicas de Transmissão do Conhecimento Biológico e Estágios Supervisionados;
o Elaboração e testagem de materiais didáticos para aulas práticas, tais como manuais e jogos didáticos.
• Atividades de pesquisa relacionadas à:
o Isolamento de leveduras com potencial biotecnológico;
o Prospecção de agentes microbianos com ação potencial de controle biológico de patógenos de frutos tropicais;
o Analises microbiológicas de aguas e alimentos;
o Prospecção de produtos químicos naturais com atividade antimicrobiana
• Atividades de Extensão
o Oferta de cursos/minicursos de microscopia e microbiologia a docentes e discentes da Educação Básica;
o Desenvolvimento de parceria com Escolas/Institutos de Educação e pesquisas com vista ao desenvolvimento de atividades formativas.',
        'Profa. Jaqueline Rabelo de Lima (Lattes: http://lattes.cnpq.br/7135858088547030)',
        'Ciências Biológicas, Engenharia / Tecnologia, Ciências Humanas, Lingüística, Letras e Artes',
        'jaqueline.lima@uece.br',
        NULL,
        NULL,
        '85 999987162',
        'Curso de Ciências Biológicas',
        'Faculdade de Educação e Ciências Integradas de Crateús- FAEC',
        '07:30:00'::time,
        '20:00:00'::time,
        NULL,
        'Campus do Itaperi - prédio Altamira',
        NULL,
        'Estufa para esterilizar e secagem
Estufa para incubação
Estufa para incubação
Autoclave
Balança
Chapa aquecedora
Microondas
Banho maria
Geladeira
Televisão
Lupa
12 Microscópios
Capela de Fluxo Laminar
Microscópio
Phmetro
Contador manual de volume
Destilador
Autoclave',
        NULL,
        6, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('LABORATÓRIO DE ENSINO, PESQUISA E EXTENSÃO EM BIOLÓGICAS – LEPECBIO')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Biotecnologia'), ('Educação'), ('Microbiologia')) AS t(tag);

-- [63/63] (Planilha Linha 64) Laboratorio de Cartografia Digital e Geotecnologia (LCDG)
WITH novo_lab AS (
    INSERT INTO public.laboratorios (
        ativo, status, nome, descricao, coordenacao, area, email, site, instagram,
        telefone, curso, centro, horario_abertura, horario_fechamento, url_foto,
        localizacao, parcerias, infraestrutura, resolucao,
        qtd_pessoas, qtd_mestrando, qtd_doutorandos, qtd_pos_doc, user_inclusao_id
    )
    SELECT
        true,
        'APROVADO',
        'Laboratorio de Cartografia Digital e Geotecnologia (LCDG)',
        'Desenvolver atividades através do uso da Cartografia Digital e das Geotecnologias, ligadas à levantamentos Topográficos, Geodésicos, Sistemas de Posicionamento Global por Satélite, Fotogrametria com Drones, e representação gráfica de fenômenos geográficos;

Outras competências e atividades: • Apoiar as atividades desenvolvidas de pesquisa em diversos cursos de graduação e pós-graduação da UECE que necessitem de informações referenciadas espacialmente como os de Geografia, Historia, Ciências Sociais, Enfermagem, Medicina... no que se refere ao suporte para mapeamentos, em áreas que se utilizam das disciplinas: Cartografias Temática e Sistemática, Topografia, Aerofotogrametria, Geologia, Climatologia, Geomorfologia e outras que necessitem de apoio para desenvolver atividades didáticas, pedagógicas e de pesquisas com o uso da Cartografia digital, Topografia Aerofotogrametria e Sensoriamento remoto; • Dar suporte técnico na área de cartografia aos cursos de graduação e pós-graduação; • Constituir um banco de dados que possa subsidiar as atividades de ensino, pesquisa e extensão que se utiliza de levantamentos de campo, oferecendo cursos nas temáticas de sua competência, de forma a contribuir com a formação científico-acadêmica e capacitação profissional de graduação e professores por meio de cursos de extensão, de aprimoramento, mini – cursos e oficinas, entre outros; • Estabelecer relações com professores de diversos cursos da UECE e outras instituições de ensino superior, no Brasil e em outros países • Promover eventos que divulguem à sociedade os resultados obtidos com o trabalhos realizados no laboratório.',
        'Prof Dr. Silvio Morais (Lattes: https://lattes.cnpq.br/0333810893285607)',
        'Ciências Exatas e da Terra',
        'silvio.morais@uece.br',
        NULL,
        NULL,
        '85999218099',
        NULL,
        'CCT',
        '08:00:00'::time,
        '14:00:00'::time,
        NULL,
        'Sala G2 e anexo',
        '• Analise espacial de dados epidemiológicos de Fortaleza, em parceria com o Mestrado em Saúde Pública da UECE.
• Mapeamento de áreas de risco de Fortaleza e referemciamento das Políticas Pública, parceria com o Mestrado em planejamento e políticas publica da UECE.
• Observatório de politicas públicas de segurança. | COGERH e UFC',
        'O laboratório funciona no Bloco “G” e compreende dois espaços o de instrumentalização em informática na sala 02 e o de instrumentalização de campo na sala anexo, os dois ambientes possuem acesso a UECENET via fibra ótica na rede “GIGAFOR” e possui 12 computadores atualizados em MAIO de 2024, Impressora a laser, faltando equipamento de projeção multimídia, Drone com RTK e Gps Geodesico.

EQUIPAMENTOS

Para levantamentos de campo possui:
• 1 Estacão Total
• 4 Teodolitos,
• 4 Níveis,
• 2 Estereocópios de espelho,
• 4 Estereoscópios de bolso,
• 4 Curvimetros,
• 2 Tripes,
• 2 Miras falantes,
• 2 Barometros de precisão,
• 4 Altímetros,
• 10 Escalimetros,
• 2 Trenas de fibra de vidro de 50 metros,
• 2 Bussolas de rumo e azimute de precisão,
• 10 Óculos especiais para visualização de estereopares em 3D.',
        NULL,
        6, 0, 0, 0,
        (SELECT id FROM public.usuarios WHERE role = 'ADMIN' ORDER BY id LIMIT 1)
    WHERE NOT EXISTS (
        SELECT 1 FROM public.laboratorios l
        WHERE LOWER(l.nome) = LOWER('Laboratorio de Cartografia Digital e Geotecnologia (LCDG)')
    )
    RETURNING id_laboratorio
),
ins_natureza AS (
    INSERT INTO public.laboratorio_natureza (laboratorio_id, natureza)
    SELECT nl.id_laboratorio, v.natureza
    FROM novo_lab nl CROSS JOIN (VALUES ('ENSINO'), ('PESQUISA'), ('EXTENSAO')) AS v(natureza)
)
INSERT INTO public.laboratorio_tags (laboratorio_id, tag)
SELECT nl.id_laboratorio, t.tag
FROM novo_lab nl CROSS JOIN (VALUES ('Engenharias e demais áreas tecnológicas'), ('Computação e Tecnologias da Informação'), ('Tecnologias de Prevenção e Mitigação de Desastres Naturais'), ('Educação')) AS t(tag);

COMMIT;
