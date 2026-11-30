export function AboutSection() {
  return (
    <section id="sobre" className="w-full bg-white py-24 md:py-32 px-6">

      {/* divide em 2 no pc e empilha no mobile */}
      <div className="max-w-6xl mx-auto grid grid-cols-1 lg:grid-cols-2 gap-14 lg:gap-24 items-center">

        <div className="space-y-6 text-gray-500 leading-relaxed">
          <span className="text-xs uppercase tracking-[0.3em] text-orange-600">Sobre</span>
          <h2 className="text-4xl md:text-5xl font-bold tracking-tight text-gray-900">
            O <span className="text-purple-700">Inova UECE</span>
          </h2>

          <p>
            O Inova UECE é um portal desenvolvido pela Agência de Inovação da Universidade Estadual do Ceará (AGIN/UECE) para facilitar o acesso às informações sobre as tecnologias e laboratórios da universidade. Aqui, qualquer pessoa pode realizar uma busca simples e encontrar soluções, competências e estruturas disponíveis para pesquisa, desenvolvimento e inovação.
          </p>
          <p>
            Inspirado na temperatura média do Ceará, o Inova UECE reflete o calor humano, a energia e a vitalidade que caracterizam o ecossistema de conhecimento e empreendedorismo da UECE.
          </p>
          <p>
            A AGIN/UECE foi oficialmente lançada em 5 de maio de 2023, absorvendo as atribuições do antigo Núcleo de Inovação Tecnológica (NIT), conforme a Resolução nº 1170/2023 – CD. Sua missão é impulsionar a cultura e as práticas inovadoras na universidade, articulando iniciativas de inovação e empreendedorismo, conectando pesquisadores, empresas e instituições parceiras, e promovendo a transferência de conhecimento e tecnologia.
          </p>
          <p>
            O Inova UECE é um espaço exclusivo para aproximar a universidade da sociedade e do setor produtivo, promovendo a visibilidade das pesquisas, estimulando novas parcerias e fomentando soluções inovadoras que gerem impacto positivo acadêmico, científico, tecnológico e econômico.
          </p>
        </div>

        <div className="w-full flex justify-center">
          <iframe
            className="w-full max-w-xl aspect-video rounded-2xl shadow-[0_30px_80px_-40px_rgba(59,7,100,0.5)]"
            src="https://www.youtube.com/embed/-PMnAA-yQjc"
            title="YouTube video player"
            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
            allowFullScreen
          />
        </div>

      </div>
    </section>
  );
}
