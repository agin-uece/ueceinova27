import type { Metadata } from "next";
import Link from "next/link";
import { ArrowLeft, ShieldCheck } from "lucide-react";

export const metadata: Metadata = {
  title: "Política de Privacidade | Inova UECE",
  description:
    "Como o Inova UECE coleta, utiliza, armazena e protege os dados pessoais de seus usuários, em conformidade com a LGPD.",
};

type Item = { rotulo?: string; texto: string };
type Secao = {
  titulo: string;
  antes?: string[];
  itens?: Item[];
  depois?: string[];
};

const secoes: Secao[] = [
  {
    titulo: "1. Objetivo e Escopo",
    antes: [
      "O Inova UECE é uma plataforma institucional da Universidade Estadual do Ceará (UECE), sob responsabilidade da Agência de Inovação (AGIN), destinada ao armazenamento, à organização e à divulgação de informações relacionadas aos artefatos registrados pela instituição, incluindo softwares, jogos, serviços e proteções de propriedade intelectual.",
      "A plataforma tem como objetivo centralizar essas informações, facilitar sua consulta e ampliar a visibilidade da produção tecnológica e inovadora da universidade perante a comunidade acadêmica e a sociedade.",
      "O tratamento de dados pessoais é limitado às informações necessárias para a operacionalização, a administração e a segurança da plataforma.",
    ],
  },
  {
    titulo: "2. Coleta de Dados Pessoais",
    antes: [
      "A coleta de dados pessoais é limitada ao necessário para a prestação dos serviços da plataforma e varia conforme o perfil de acesso:",
    ],
    itens: [
      {
        rotulo: "Comunidade interna (acesso institucional restrito):",
        texto:
          "os dados são obtidos por meio da integração com o sistema institucional de autenticação Single Sign-On (SSO) da UECE, compreendendo o endereço de e-mail institucional dos funcionários autorizados a acessar as funcionalidades administrativas da plataforma.",
      },
      {
        rotulo: "Comunidade externa (acesso público):",
        texto:
          "a consulta às informações disponibilizadas publicamente sobre os artefatos não exige cadastro ou autenticação por parte dos visitantes.",
      },
      {
        rotulo: "Dados relacionados aos artefatos:",
        texto:
          "a plataforma armazena informações referentes aos softwares, jogos, serviços e proteções registrados pela UECE. Quando esses registros contiverem dados pessoais, seu tratamento deverá observar as finalidades institucionais e a legislação aplicável.",
      },
    ],
  },
  {
    titulo: "3. Finalidade do Tratamento dos Dados",
    antes: ["As informações coletadas são utilizadas para as seguintes finalidades:"],
    itens: [
      { texto: "Autenticação e identificação dos usuários institucionais." },
      { texto: "Controle de acesso às funcionalidades administrativas da plataforma." },
      { texto: "Registro, gerenciamento, organização e consulta das informações relacionadas aos artefatos registrados pela UECE." },
      { texto: "Centralização das informações referentes à produção tecnológica e inovadora da instituição." },
      { texto: "Apoio às atividades de gestão e acompanhamento realizadas pela Agência de Inovação (AGIN)." },
      { texto: "Promoção da transparência e da visibilidade dos softwares, jogos, serviços e proteções de propriedade intelectual da UECE." },
      { texto: "Preservação da segurança e da integridade das informações armazenadas na plataforma." },
    ],
  },
  {
    titulo: "4. Compartilhamento de Dados",
    antes: [
      "Os dados pessoais tratados pelo Inova UECE não se destinam à comercialização. O compartilhamento de informações deverá observar as seguintes condições:",
    ],
    itens: [
      {
        rotulo: "Compartilhamento interno:",
        texto:
          "com a Agência de Inovação (AGIN) e os setores institucionais competentes da UECE, exclusivamente para fins de administração, manutenção, segurança e suporte técnico da plataforma.",
      },
      {
        rotulo: "Compartilhamento externo:",
        texto:
          "com órgãos ou entidades legalmente autorizados, quando necessário para o cumprimento de obrigações legais, regulatórias ou institucionais.",
      },
      {
        rotulo: "Divulgação pública:",
        texto:
          "as informações referentes aos artefatos poderão ser disponibilizadas à sociedade, conforme sua classificação e autorização de divulgação, respeitando as restrições de confidencialidade, proteção de dados pessoais e propriedade intelectual.",
      },
    ],
    depois: [
      "O endereço de e-mail institucional utilizado para autenticação destina-se ao controle de acesso, não devendo ser divulgado publicamente para essa finalidade.",
    ],
  },
  {
    titulo: "5. Segurança da Informação e Retenção",
    antes: [
      "A proteção das informações armazenadas no Inova UECE deverá observar medidas técnicas e administrativas destinadas a prevenir acessos não autorizados, perdas, alterações indevidas, divulgações não autorizadas e demais incidentes de segurança.",
      "O acesso às funcionalidades administrativas é restrito aos usuários institucionais devidamente autenticados e autorizados, por meio do sistema de autenticação institucional da UECE.",
      "Os dados pessoais serão mantidos pelo período necessário ao cumprimento das finalidades para as quais foram coletados, observando as diretrizes institucionais de segurança da informação, as obrigações legais e as necessidades administrativas da universidade.",
      "As informações relacionadas aos artefatos poderão ser preservadas conforme as necessidades de manutenção do acervo institucional e as normas aplicáveis à propriedade intelectual.",
    ],
  },
  {
    titulo: "6. Direitos dos Usuários (Titulares dos Dados)",
    antes: [
      "Em conformidade com a Lei Geral de Proteção de Dados Pessoais (LGPD), os titulares dos dados poderão solicitar, quando aplicável:",
    ],
    itens: [
      { texto: "Confirmação da existência de tratamento de seus dados pessoais." },
      { texto: "Acesso aos dados pessoais armazenados." },
      { texto: "Correção de informações incompletas, inexatas ou desatualizadas." },
      { texto: "Informações sobre o compartilhamento de seus dados pessoais." },
      { texto: "Anonimização, bloqueio ou eliminação de dados desnecessários, excessivos ou tratados em desconformidade com a legislação." },
      { texto: "Revogação do consentimento, quando este constituir a base legal do tratamento." },
    ],
    depois: [
      "Para os usuários institucionais, a atualização do endereço de e-mail utilizado na autenticação deverá ser realizada junto ao setor responsável pela gestão das credenciais institucionais da UECE.",
      "As solicitações relacionadas ao tratamento de dados pessoais poderão ser encaminhadas pelos canais institucionais competentes, respeitando as obrigações legais e administrativas de manutenção das informações.",
    ],
  },
  {
    titulo: "7. Bases Legais para o Tratamento dos Dados",
    antes: [
      "O tratamento de dados pessoais no Inova UECE deverá estar fundamentado nas hipóteses legais previstas na LGPD, considerando as atribuições institucionais da UECE, o atendimento ao interesse público e as finalidades administrativas relacionadas à gestão e à divulgação da produção tecnológica da universidade.",
    ],
  },
  {
    titulo: "8. Alterações na Política de Privacidade",
    antes: [
      "Esta Política de Privacidade poderá ser atualizada para refletir alterações nas funcionalidades da plataforma, nos procedimentos institucionais de tratamento de dados pessoais ou na legislação vigente.",
    ],
  },
];

export default function PrivacidadePage() {
  return (
    <div className="min-h-screen bg-[#F8FAFC] pb-20">
      <div className="w-full bg-white border-b-2 border-gray-200">
        <div className="max-w-4xl mx-auto px-6 md:px-10 py-8 md:py-12">
          <Link
            href="/"
            className="inline-flex p-2 mb-8 bg-gray-100 rounded-full text-gray-500 hover:bg-gray-200 transition-all"
            aria-label="Voltar para a página inicial"
          >
            <ArrowLeft size={20} />
          </Link>
          <div className="flex items-center gap-4">
            <div className="p-3 rounded-2xl bg-purple-50 text-purple-700 shrink-0">
              <ShieldCheck size={28} />
            </div>
            <h1 className="text-3xl md:text-4xl font-black text-gray-900 tracking-tight">
              Política de Privacidade – Inova UECE
            </h1>
          </div>
          <p className="mt-6 text-gray-600 leading-relaxed">
            Esta Política de Privacidade descreve como o Inova UECE coleta, utiliza, armazena e protege os
            dados pessoais de seus usuários, em conformidade com a Lei Geral de Proteção de Dados Pessoais
            (LGPD – Lei nº 13.709/2018) e demais legislações aplicáveis.
          </p>
        </div>
      </div>

      <div className="max-w-4xl mx-auto px-6 md:px-10 mt-10 space-y-6">
        {secoes.map((secao) => (
          <section
            key={secao.titulo}
            className="bg-white p-6 md:p-8 rounded-[32px] shadow-sm border-2 border-gray-200 space-y-4"
          >
            <h2 className="text-xl font-bold text-gray-900">{secao.titulo}</h2>

            {secao.antes?.map((p) => (
              <p key={p} className="text-gray-600 leading-relaxed">{p}</p>
            ))}

            {secao.itens && (
              <ul className="list-disc pl-6 space-y-2 text-gray-600 leading-relaxed marker:text-purple-700">
                {secao.itens.map((item) => (
                  <li key={item.texto}>
                    {item.rotulo && <strong className="text-gray-800">{item.rotulo} </strong>}
                    {item.texto}
                  </li>
                ))}
              </ul>
            )}

            {secao.depois?.map((p) => (
              <p key={p} className="text-gray-600 leading-relaxed">{p}</p>
            ))}
          </section>
        ))}
      </div>
    </div>
  );
}
