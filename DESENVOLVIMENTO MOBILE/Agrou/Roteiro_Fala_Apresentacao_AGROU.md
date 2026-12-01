# Roteiro de Fala — Apresentação Final AGROU (Grupo 3)
**Duração sugerida:** 10 a 12 minutos (aprox. 45 segundos por slide) + Perguntas da Banca  
**Integrantes:** Gustavo Alencar · Mateus Eler Galvão de França · Arthur Grandesi Dovigo · Gabriel Souza de Oliveira

---

## Sugestão de Divisão entre os 4 Integrantes
- **Integrante 1 (Slides 1 a 4 — ~3 min):** Abertura, Diagnóstico de Mercado, Personas/Benchmark e Modelo de Negócio (Economia Digital).
- **Integrante 2 (Slides 5 a 7 — ~2,5 min):** Marketing Digital (Aquisição, Orçamento Unificado, Funil, Teste A/B e Conteúdo/IA Human-in-the-Loop).
- **Integrante 3 (Slides 8 a 10 — ~3 min):** Engenharia Web, App Mobile Flutter (4 telas + 26/26 testes) e Validação Integrada com Usuários.
- **Integrante 4 (Slides 11 a 15 — ~3 min):** Contabilidade (CAPEX/OPEX/Margens), Viabilidade (DRE/Cenários/Break-Even), Dados/BI, Extensão e Encerramento.

---

## Guia de Fala Slide a Slide

### Slide 1 — Capa (20s)
> "Bom dia/boa noite, professores e colegas. Somos o Grupo 3 e apresentamos o projeto **AGROU**, um marketplace e ecossistema figital desenvolvido ao longo do Projeto Integrador IV para modernizar a compra e venda de ativos no agronegócio brasileiro com zero comissão sobre a venda."

### Slide 2 — Diagnóstico e Oportunidade (45s)
> "O agronegócio representa entre 24% e 27% do PIB brasileiro (CEPEA/CNA) e reúne 5,07 milhões de propriedades (IBGE). Segundo Embrapa, Sebrae e INPE, 84,3% dos produtores estão conectados e 96% usam o WhatsApp para negócios. Porém, na hora de comprar ou vender tratores, gado e terras, o produtor ainda sofre com grupos desorganizados de WhatsApp, golpes em classificados generalistas, ausência de ficha técnica e comissões de 6% a 10% em leiloeiras e atravessadores. O AGROU nasce exatamente para fechar essa lacuna nos 6 setores do campo."

### Slide 3 — Personas, Jornada Figital e Benchmark (45s)
> "Trabalhamos com duas proto-personas — o produtor C2C João do Vale e o gestor de revenda B2B Marcos Silveira — validadas numa rodada exploratória com 6 participantes. Todos confirmaram o ciclo figital do Marketing 6.0: descoberta no celular, negociação rápida no WhatsApp e vistoria física. No benchmark, diferentemente do MF Rural (antigo no mobile), da Agrofy (corporativa) e do PopAgro (só máquinas), o AGROU une experiência mobile moderna, 6 setores, verificação por CPF/CAR e zero comissão."

### Slide 4 — Economia Digital e Modelo de Negócio (45s)
> "Sob a ótica da Teoria dos Custos de Transação de Coase, reduzimos custos de busca, negociação e fraude. Monetizamos exclusivamente visibilidade e recorrência: Anúncio Básico gratuito (Freemium), Destaque Ouro avulso via Pix (R\$ 29,90 por 15 dias), Plano Fazenda Pro (R\$ 89/mês) e Plano Concessionária (R\$ 249/mês). O crescimento é impulsionado por PLG: cada anúncio compartilhado pelo vendedor em grupos de WhatsApp traz novos compradores com CAC zero."

### Slide 5 — Marketing Digital: Aquisição e Orçamento Unificado (45s)
> "Nossa atração combina SEO técnico e conversacional, mídia paga geolocalizada nos principais polos agro (Meta Ads e Google Search) e agrofluencers contratados por performance. Um avanço importante do relatório final foi reconciliar 100% o orçamento de mídia com o OPEX financeiro: partimos de R\$ 4.500 no Mês 1 até R\$ 9.000 no Mês 6, totalizando R\$ 43.500 no semestre, sem dupla contagem com ferramentas de CRM."

### Slide 6 — Conversão, Retenção e Teste A/B (45s)
> "O funil figital elimina atrito mantendo navegação aberta para compradores, apoiada por calculadoras agrícolas gratuitas, régua de e-mails de D0 a D30 e remarketing. Para resolver o desafio de medir negócios fechados fora da plataforma no WhatsApp, combinamos o rastreio de cliques com um modal obrigatório de 1 clique ao pausar ou encerrar anúncios no Dashboard. Também formalizamos o protocolo estatístico do Teste A/B de CTA exigindo no mínimo 800 sessões em 14 dias com 95% de confiança."

### Slide 7 — Conteúdo e IA Generativa (40s)
> "Nosso calendário editorial educa e gera recorrência toda semana. A IA generativa atua como copiloto na descrição de anúncios e síntese de boletins, custando menos de R\$ 120/mês. Mas adotamos governança estrita Human-in-the-Loop em 6 etapas: nenhum dado de cotação, manejo sanitário ou especificação técnica é publicado sem checagem da fonte oficial e aprovação humana explícita."

### Slide 8 — Engenharia Web e Consolidação Técnica (45s)
> "No Web App, construímos o MVP em Next.js 16, React 19, PostgreSQL com Prisma e Cloudinary. Unificamos o fluxo de autenticação em todo o projeto usando NextAuth com bcrypt e JWT (eliminando a divergência anterior de SMS), evoluímos o gateway de pagamentos do Sandbox Mercado Pago para Stripe Checkout, entregamos chat interno próprio e detalhamos o processo operacional do Selo Verificado em 3 etapas, cujo custo unitário de R\$ 9 é absorvido no OPEX."

### Slide 9 — Desenvolvimento Mobile Flutter (50s)
> "Na disciplina de Desenvolvimento Mobile, construímos o fluxo completo em Flutter com 4 telas conectadas guiadas por especificação — Início, Detalhes do Lote, Anunciar e Painel Meus Anúncios, incluindo o bloco de Segurança da Propriedade com CPF/CNPJ e CAR. Alcançamos zero issues no `flutter analyze` e 26 de 26 testes automatizados passando, incluindo os 7 testes ponta a ponta que inclusive identificaram e permitiram corrigir um erro de layout de 14 pixels em telas estreitas de 320 px."

### Slide 10 — Usabilidade e Validação Integrada (45s)
> "O ciclo de validação foi decisivo: na Rodada 1, embora os 4 avaliadores tenham elogiado o visual no Figma, 0 de 4 conseguiram concluir as tarefas por links desconectados. Transformamos cada achado em 8 decisões de correção baseadas nas Heurísticas de Nielsen e aplicamos no código. Na Rodada 2 com 6 participantes no MVP funcional, atingimos 100% de conclusão nas 6 tarefas — busca em 38 segundos, publicação em menos de 3 minutos e confiança percebida de 4,5 em 5."

### Slide 11 — Contabilidade: CAPEX, OPEX e Margens (45s)
> "Na frente contábil, o investimento inicial (CAPEX) é de R\$ 19.530. O OPEX reconciliado varia de R\$ 7.354 no Mês 1 a R\$ 13.400 no Mês 6. Com rigor contábil, substituímos a expressão 'custo marginal zero' por escala tecnológica em degraus e demonstramos as três margens do Mês 6: 99,01% de contribuição pós-Pix, 95,8% de margem tecnológica pós-Cloud/APIs e 59,8% de margem operacional líquida (EBITDA) após deduzir suporte e toda a mídia paga."

### Slide 12 — Viabilidade Econômica II: DRE, 3 Cenários e Break-Even (50s)
> "No DRE semestral, atingimos o Break-Even já no Mês 3 com receita mínima de R\$ 10.534 e superávit de R\$ 1.064. No Mês 6 do Cenário Base, projetamos R\$ 33.315 de receita, R\$ 22.150 de MRR e EBITDA de R\$ 19.915 — e mesmo no cenário conservador com queda de 30% na demanda, o negócio fecha positivo já no Mês 4. Os unit economics são saudáveis nos dois lados (LTV/CAC de 20,9x no C2C e 14,3x no B2B) e a necessidade total de capital até o ponto de equilíbrio é de R\$ 27.431, plenamente coberta por um aporte de R\$ 35 mil."

### Slide 13 — Dados, Mineração, LGPD e BI (45s)
> "Para gestão orientada a dados, materializamos a Versão 1 do Dashboard Executivo de BI em 5 perspectivas — Executivo, Aquisição, Marketplace, Receita/Custos e Produto/Mobile — respeitando rigorosamente a LGPD, inclusive ocultando coordenadas exatas da sede rural para prevenir furtos. Também desenhamos os modelos futuros de mineração de dados para previsão de demanda, clustering e detecção de anomalias antifraude."

### Slide 14 — Extensão (PIE IV), Impacto e Aprendizados (40s)
> "Pela Curricularização da Extensão no PIE IV (40 horas), levamos tecnologia acessível para reduzir a assimetria de informação e proteger a margem do pequeno e médio produtor. O maior aprendizado do grupo foi vivenciar o ciclo completo hipótese → implementação → medição → correção, unificando decisões de produto, marketing, engenharia e finanças."

### Slide 15 — Próximos Passos e Encerramento (30s)
> "Como próximos passos pós-banca, temos a virada de pagamentos para produção, ativação de GA4 e auditoria Lighthouse 4G no domínio real, piloto nos polos de Ribeirão Preto e Rio Verde com o Teste A/B e recalibração do DRE com churn real no Mês 3. Muito obrigado a todos — ficamos à disposição para perguntas da banca!"
