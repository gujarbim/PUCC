import 'package:flutter/material.dart';

void main() {
  runApp(const AgrouApp());
}

// =============================================================================
// PALETA OFICIAL EXTRAÍDA DO FIGMA (figma.svg)
// =============================================================================
class AgrouColors {
  static const Color bg = Color(0xFFFAF8FF);
  static const Color surfaceSoft = Color(0xFFF2F3FF);
  static const Color surfaceLilac = Color(0xFFEAEDFF);
  static const Color surfaceBorder = Color(0xFFDAE2FD);
  static const Color primary = Color(0xFF006B2C);
  static const Color primaryDark = Color(0xFF005221);
  static const Color primaryLight = Color(0xFF00873A);
  static const Color mint = Color(0xFF7FFC97);
  static const Color mintSoft = Color(0xFFF7FFF2);
  static const Color navy = Color(0xFF131B2E);
  static const Color navyMid = Color(0xFF283044);
  static const Color textDark = Color(0xFF131B2E);
  static const Color textBody = Color(0xFF3E4A3D);
  static const Color textMuted = Color(0xFF6E7B6C);
  static const Color gold = Color(0xFF7D5400);
  static const Color goldBright = Color(0xFF9D6A00);
  static const Color goldSoft = Color(0xFFFFDDB0);
  static const Color whatsapp = Color(0xFF25D366);
  static const Color danger = Color(0xFFBA1A1A);
  static const Color dangerSoft = Color(0xFFFFDAD6);
}

// =============================================================================
// MODELO DE DADOS DO ANÚNCIO (COMPARTILHADO ENTRE AS 4 TELAS)
// =============================================================================
enum AnuncioStatus { ativo, pausado, vendido }

class AnuncioItem {
  final String id;
  final String categoria; // Máquinas | Animais / Gado | Insumos | Veículos
  final String marca;
  final String modelo;
  final String titulo;
  final String ano;
  final String horimetroOuPeso;
  final String potenciaOuRaca;
  final String tracaoOuFinalidade;
  final String conservacao;
  final double valor;
  final String localizacao;
  final String modalidade; // Compra Direta | Leilões Ativos | Barter & Permuta
  final bool aceitaContraproposta;
  final bool aceitaBarter;
  final bool aptoFinanciamento;
  final bool destaque;
  String diasBadge;
  final String descricao;
  final List<String> fotos;
  int visualizacoes;
  int cliquesWhatsapp;
  AnuncioStatus status;
  String? motivoEncerramento;

  AnuncioItem({
    required this.id,
    required this.categoria,
    required this.marca,
    required this.modelo,
    required this.titulo,
    required this.ano,
    required this.horimetroOuPeso,
    required this.potenciaOuRaca,
    required this.tracaoOuFinalidade,
    required this.conservacao,
    required this.valor,
    required this.localizacao,
    required this.modalidade,
    this.aceitaContraproposta = true,
    this.aceitaBarter = true,
    this.aptoFinanciamento = true,
    this.destaque = false,
    this.diasBadge = 'Ativo · há 1 dia',
    required this.descricao,
    required this.fotos,
    this.visualizacoes = 0,
    this.cliquesWhatsapp = 0,
    this.status = AnuncioStatus.ativo,
    this.motivoEncerramento,
  });

  AnuncioItem copyWith({
    String? categoria,
    String? marca,
    String? modelo,
    String? titulo,
    String? ano,
    String? horimetroOuPeso,
    String? potenciaOuRaca,
    String? tracaoOuFinalidade,
    String? conservacao,
    double? valor,
    String? localizacao,
    String? modalidade,
    bool? aceitaContraproposta,
    bool? aceitaBarter,
    bool? aptoFinanciamento,
    bool? destaque,
    String? diasBadge,
    String? descricao,
    List<String>? fotos,
    int? visualizacoes,
    int? cliquesWhatsapp,
    AnuncioStatus? status,
    String? motivoEncerramento,
  }) {
    return AnuncioItem(
      id: id,
      categoria: categoria ?? this.categoria,
      marca: marca ?? this.marca,
      modelo: modelo ?? this.modelo,
      titulo: titulo ?? this.titulo,
      ano: ano ?? this.ano,
      horimetroOuPeso: horimetroOuPeso ?? this.horimetroOuPeso,
      potenciaOuRaca: potenciaOuRaca ?? this.potenciaOuRaca,
      tracaoOuFinalidade: tracaoOuFinalidade ?? this.tracaoOuFinalidade,
      conservacao: conservacao ?? this.conservacao,
      valor: valor ?? this.valor,
      localizacao: localizacao ?? this.localizacao,
      modalidade: modalidade ?? this.modalidade,
      aceitaContraproposta: aceitaContraproposta ?? this.aceitaContraproposta,
      aceitaBarter: aceitaBarter ?? this.aceitaBarter,
      aptoFinanciamento: aptoFinanciamento ?? this.aptoFinanciamento,
      destaque: destaque ?? this.destaque,
      diasBadge: diasBadge ?? this.diasBadge,
      descricao: descricao ?? this.descricao,
      fotos: fotos ?? this.fotos,
      visualizacoes: visualizacoes ?? this.visualizacoes,
      cliquesWhatsapp: cliquesWhatsapp ?? this.cliquesWhatsapp,
      status: status ?? this.status,
      motivoEncerramento: motivoEncerramento ?? this.motivoEncerramento,
    );
  }
}

String formatarMoeda(double valor) {
  final int inteiro = valor.round();
  final String digits = inteiro.toString();
  final StringBuffer buf = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    final int posFromEnd = digits.length - i;
    buf.write(digits[i]);
    if (posFromEnd > 1 && posFromEnd % 3 == 1) {
      buf.write('.');
    }
  }
  return 'R\$ ${buf.toString()}';
}

// =============================================================================
// APP PRINCIPAL COM CONTAINER MOBILE FIEL AO FIGMA (390–430 px)
// =============================================================================
class AgrouApp extends StatelessWidget {
  const AgrouApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agrou — Marketplace do Agronegócio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AgrouColors.bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AgrouColors.primary,
          primary: AgrouColors.primary,
          surface: AgrouColors.bg,
        ),
      ),
      builder: (context, child) {
        return Container(
          color: const Color(0xFFE6EAF2),
          alignment: Alignment.center,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Container(
              decoration: const BoxDecoration(
                color: AgrouColors.bg,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x22000000),
                    blurRadius: 28,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: child,
            ),
          ),
        );
      },
      home: const AgrouShell(),
    );
  }
}

// =============================================================================
// SHELL PRINCIPAL COM ESTADO REATIVO E NAVEGAÇÃO ENTRE TODAS AS 4 TELAS
// =============================================================================
class AgrouShell extends StatefulWidget {
  const AgrouShell({super.key});

  @override
  State<AgrouShell> createState() => _AgrouShellState();
}

class _AgrouShellState extends State<AgrouShell> {
  int _abaAtual = 0; // 0: Início | 1: Explorar | 3: Anúncios (Painel) | 4: Perfil
  int _painelTabInicial = 0; // 0: Ativos | 1: Pausados | 2: Vendidos
  String? _categoriaFiltro;
  String _modalidadeSelecionada = 'Compra Direta';
  final TextEditingController _buscaController = TextEditingController();
  final FocusNode _buscaFocus = FocusNode();

  late List<AnuncioItem> _anuncios;

  @override
  void initState() {
    super.initState();
    _anuncios = [
      AnuncioItem(
        id: 'jd-8335r',
        categoria: 'Máquinas',
        marca: 'John Deere',
        modelo: '8335R',
        titulo: 'Trator John Deere 8335R',
        ano: '2021',
        horimetroOuPeso: '3.200 hrs',
        potenciaOuRaca: '335 CV',
        tracaoOuFinalidade: '4x4 Integral',
        conservacao: 'Usado - Excelente estado (Revisado em concessionária)',
        valor: 430000,
        localizacao: 'Mirassol, SP',
        modalidade: 'Compra Direta',
        destaque: true,
        diasBadge: 'Ativo · há 5 dias',
        descricao:
            'Trator John Deere 8335R com Piloto Automático AutoTrac completo, cabine original climatizada, revisões em dia na concessionária e documentação pronta para transferência ou financiamento Moderfrota.',
        fotos: [
          'https://upload.wikimedia.org/wikipedia/commons/2/2c/John_Deere_8345_R.jpg',
          'https://upload.wikimedia.org/wikipedia/commons/7/78/John_Deere_8R_370.jpg',
          'https://upload.wikimedia.org/wikipedia/commons/c/c1/John_Deere_8R_410_tractor_(Belagro-2021)_2.jpg',
        ],
        visualizacoes: 840,
        cliquesWhatsapp: 26,
        status: AnuncioStatus.ativo,
      ),
      AnuncioItem(
        id: 'nelore-60',
        categoria: 'Animais / Gado',
        marca: 'Nelore PO',
        modelo: 'Lote 60 Bezerras Desmama',
        titulo: 'Lote 60 Bezerras Nelore Desmama',
        ano: '2025',
        horimetroOuPeso: 'Média 210 kg / cab.',
        potenciaOuRaca: 'Nelore PO',
        tracaoOuFinalidade: 'Cria / Recria',
        conservacao: 'Vacinação em dia · Rastreabilidade SISBOV',
        valor: 162000,
        localizacao: 'Mirassol, SP',
        modalidade: 'Compra Direta',
        destaque: false,
        diasBadge: 'Ativo · há 12 dias',
        descricao:
            'Lote fechado com 60 bezerras Nelore de desmama selecionadas, média de 210 kg/cabeça, vacinação sanitária rigorosamente em dia, GTA pronta para emissão e rastreabilidade SISBOV.',
        fotos: [
          'https://upload.wikimedia.org/wikipedia/commons/1/11/NeloreCattle.jpg',
          'https://upload.wikimedia.org/wikipedia/commons/1/11/NeloreCattle.jpg',
        ],
        visualizacoes: 410,
        cliquesWhatsapp: 18,
        status: AnuncioStatus.ativo,
      ),
      AnuncioItem(
        id: 'jacto-3030',
        categoria: 'Máquinas',
        marca: 'Jacto',
        modelo: 'Uniport 3030 Plus',
        titulo: 'Pulverizador Jacto Uniport 3030 Plus',
        ano: '2022',
        horimetroOuPeso: '1.850 hrs',
        potenciaOuRaca: '243 CV',
        tracaoOuFinalidade: '4x4 Hidrostático',
        conservacao: 'Seminovo · Barras 32 m + GPS',
        valor: 620000,
        localizacao: 'Sorriso, MT',
        modalidade: 'Barter & Permuta',
        destaque: false,
        diasBadge: 'Ativo · há 20 dias',
        descricao:
            'Pulverizador autopropelido Jacto Uniport 3030 Plus com tanque de 3.000 litros, barras de 32 metros, corte bico a bico e piloto GPS integrado. Aceita permuta em sacas de soja (barter safra).',
        fotos: [
          'https://upload.wikimedia.org/wikipedia/commons/0/04/Self_Propelled_Sprayer_made_by_Equipment_Technologies.jpg',
          'https://upload.wikimedia.org/wikipedia/commons/c/c1/John_Deere_8R_410_tractor_(Belagro-2021)_2.jpg',
        ],
        visualizacoes: 170,
        cliquesWhatsapp: 4,
        status: AnuncioStatus.ativo,
      ),
      AnuncioItem(
        id: 'baldan-28',
        categoria: 'Máquinas',
        marca: 'Baldan',
        modelo: 'Grade Aradora 28 Discos',
        titulo: 'Grade Aradora Baldan 28 Discos',
        ano: '2019',
        horimetroOuPeso: '28 discos 28"',
        potenciaOuRaca: 'Implemento',
        tracaoOuFinalidade: 'Arrasto',
        conservacao: 'Mancais a óleo reforçados · Ótimo estado',
        valor: 65000,
        localizacao: 'Barretos, SP',
        modalidade: 'Compra Direta',
        destaque: false,
        diasBadge: 'Pausado · Negociação em Barretos',
        descricao:
            'Grade aradora Baldan 28 discos de 28 polegadas com mancais a óleo reforçados, pneus novos e cilindro hidráulico revisado. Comprador reservou via WhatsApp aguardando sinal de frete.',
        fotos: [
          'https://upload.wikimedia.org/wikipedia/commons/2/2a/Disc_harrow_by_Case_IH.JPG',
        ],
        visualizacoes: 295,
        cliquesWhatsapp: 11,
        status: AnuncioStatus.pausado,
      ),
      AnuncioItem(
        id: 'ram-1500',
        categoria: 'Veículos',
        marca: 'RAM',
        modelo: '1500 Rebel 4x4',
        titulo: 'RAM 1500 Rebel 5.7 V8 4x4',
        ano: '2023',
        horimetroOuPeso: '18.400 km',
        potenciaOuRaca: '400 CV',
        tracaoOuFinalidade: '4x4 Automática',
        conservacao: 'Único dono · Revisada na concessionária',
        valor: 467000,
        localizacao: 'Ribeirão Preto, SP',
        modalidade: 'Compra Direta',
        destaque: false,
        diasBadge: 'Vendido pela Agrou',
        descricao:
            'Caminhonete RAM 1500 Rebel pronta para lida na fazenda e estrada, laudo cautelar 100% aprovado.',
        fotos: [
          'https://upload.wikimedia.org/wikipedia/commons/1/1e/Ram_1500_Rebel_DT.jpg',
        ],
        visualizacoes: 1120,
        cliquesWhatsapp: 34,
        status: AnuncioStatus.vendido,
        motivoEncerramento: 'Vendido pela Agrou',
      ),
    ];
  }

  @override
  void dispose() {
    _buscaController.dispose();
    _buscaFocus.dispose();
    super.dispose();
  }

  int get _ativosCount =>
      _anuncios.where((a) => a.status == AnuncioStatus.ativo).length;
  int get _totalViews =>
      _anuncios.fold<int>(0, (sum, a) => sum + a.visualizacoes);
  int get _totalWhatsapp =>
      _anuncios.fold<int>(0, (sum, a) => sum + a.cliquesWhatsapp);

  void _snack(String msg, {Color bg = AgrouColors.primary}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: bg,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _abrirDetalhes(AnuncioItem item) {
    setState(() {
      item.visualizacoes += 1;
    });
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetalhesLoteScreen(
          anuncio: item,
          onContatoWhatsapp: () {
            setState(() {
              item.cliquesWhatsapp += 1;
            });
          },
          onVerPainel: () {
            Navigator.of(context).pop();
            setState(() {
              _abaAtual = 3;
              _painelTabInicial = 0;
            });
          },
        ),
      ),
    );
  }

  Future<void> _abrirAnunciar({AnuncioItem? editar}) async {
    final AnuncioItem? resultado = await Navigator.of(context).push<AnuncioItem>(
      MaterialPageRoute(
        builder: (_) => AnunciarScreen(anuncioEdicao: editar),
      ),
    );
    if (resultado == null) return;

    setState(() {
      if (editar != null) {
        final int idx = _anuncios.indexWhere((a) => a.id == editar.id);
        if (idx != -1) {
          _anuncios[idx] = resultado;
        }
      } else {
        _anuncios.insert(0, resultado);
      }
      _abaAtual = 3; // Abre Painel - Meus Anúncios
      _painelTabInicial = resultado.status == AnuncioStatus.pausado ? 1 : 0;
    });

    if (editar != null) {
      _snack('Alterações salvas em "${resultado.titulo}"!');
    } else if (resultado.status == AnuncioStatus.pausado) {
      _snack('Rascunho "${resultado.titulo}" salvo em Pausados no Galpão.');
    } else {
      _snack('Anúncio "${resultado.titulo}" publicado no Agrou!');
    }
  }

  void _alternarStatus(AnuncioItem item, AnuncioStatus novoStatus,
      {String? motivo}) {
    setState(() {
      item.status = novoStatus;
      if (novoStatus == AnuncioStatus.ativo) {
        item.diasBadge = 'Ativo · reativado agora';
      } else if (novoStatus == AnuncioStatus.pausado) {
        item.diasBadge = 'Pausado pelo produtor';
      } else {
        item.diasBadge = motivo ?? 'Vendido pela Agrou';
        item.motivoEncerramento = motivo;
      }
    });
  }

  void _excluirAnuncio(AnuncioItem item) {
    setState(() {
      _anuncios.removeWhere((a) => a.id == item.id);
    });
    _snack('Anúncio "${item.titulo}" excluído.', bg: AgrouColors.navy);
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_abaAtual == 0 || _abaAtual == 1) {
      body = InicioScreen(
        anunciosAtivos:
            _anuncios.where((a) => a.status == AnuncioStatus.ativo).toList(),
        buscaController: _buscaController,
        buscaFocus: _buscaFocus,
        categoriaFiltro: _categoriaFiltro,
        modalidadeSelecionada: _modalidadeSelecionada,
        onCategoriaChange: (cat) => setState(() => _categoriaFiltro = cat),
        onModalidadeChange: (mod) =>
            setState(() => _modalidadeSelecionada = mod),
        onAbrirDetalhes: _abrirDetalhes,
        onAbrirPerfil: () => setState(() => _abaAtual = 4),
        onFeedback: _snack,
      );
    } else if (_abaAtual == 3) {
      body = PainelAnunciosScreen(
        anuncios: _anuncios,
        tabInicial: _painelTabInicial,
        totalAtivos: _ativosCount,
        totalViews: _totalViews,
        totalWhatsapp: _totalWhatsapp,
        onNovoAnuncio: () => _abrirAnunciar(),
        onEditar: (item) => _abrirAnunciar(editar: item),
        onAbrirDetalhes: _abrirDetalhes,
        onAlterarStatus: _alternarStatus,
        onExcluir: _excluirAnuncio,
        onFeedback: _snack,
      );
    } else {
      body = PerfilSegurancaScreen(
        ativosCount: _ativosCount,
        totalViews: _totalViews,
        totalWhatsapp: _totalWhatsapp,
        onIrParaPainel: () => setState(() => _abaAtual = 3),
        onIrParaAnunciar: () => _abrirAnunciar(),
        onFeedback: _snack,
      );
    }

    return Scaffold(
      backgroundColor: AgrouColors.bg,
      body: SafeArea(child: body),
      bottomNavigationBar: _AgrouBottomBar(
        abaAtual: _abaAtual,
        ativosCount: _ativosCount,
        onSelect: (index) {
          if (index == 2) {
            _abrirAnunciar();
          } else if (index == 1) {
            setState(() => _abaAtual = 1);
            Future.delayed(const Duration(milliseconds: 120), () {
              if (mounted) _buscaFocus.requestFocus();
            });
          } else {
            setState(() {
              _abaAtual = index;
              if (index == 3) _painelTabInicial = 0;
            });
          }
        },
      ),
    );
  }
}

// =============================================================================
// BARRA INFERIOR FIEL AO FIGMA (Início | Explorar | + Anunciar | Anúncios | Perfil)
// =============================================================================
class _AgrouBottomBar extends StatelessWidget {
  final int abaAtual;
  final int ativosCount;
  final ValueChanged<int> onSelect;

  const _AgrouBottomBar({
    required this.abaAtual,
    required this.ativosCount,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AgrouColors.surfaceBorder)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(0, Icons.home_rounded, 'Início'),
          _navItem(1, Icons.search_rounded, 'Explorar'),
          // Botão central "+ Anunciar" verde escuro igual ao Figma
          InkWell(
            onTap: () => onSelect(2),
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 34,
                    height: 30,
                    decoration: BoxDecoration(
                      color: AgrouColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Anunciar',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AgrouColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          _navItem(3, Icons.grid_view_rounded, 'Anúncios', badge: ativosCount),
          _navItem(4, Icons.person_outline_rounded, 'Perfil'),
        ],
      ),
    );
  }

  Widget _navItem(int idx, IconData icon, String label, {int? badge}) {
    final bool active = abaAtual == idx;
    final Color col = active ? AgrouColors.primary : AgrouColors.textMuted;
    return InkWell(
      onTap: () => onSelect(idx),
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, color: col, size: 22),
                if (badge != null && badge > 0)
                  Positioned(
                    right: -8,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 1),
                      decoration: BoxDecoration(
                        color: AgrouColors.primary,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Text(
                        '$badge',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                color: col,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// TELA 1 — AGROU INÍCIO (M1) — FIEL AO FIGMA
// =============================================================================
class InicioScreen extends StatefulWidget {
  final List<AnuncioItem> anunciosAtivos;
  final TextEditingController buscaController;
  final FocusNode buscaFocus;
  final String? categoriaFiltro;
  final String modalidadeSelecionada;
  final ValueChanged<String?> onCategoriaChange;
  final ValueChanged<String> onModalidadeChange;
  final ValueChanged<AnuncioItem> onAbrirDetalhes;
  final VoidCallback onAbrirPerfil;
  final void Function(String msg, {Color bg}) onFeedback;

  const InicioScreen({
    super.key,
    required this.anunciosAtivos,
    required this.buscaController,
    required this.buscaFocus,
    required this.categoriaFiltro,
    required this.modalidadeSelecionada,
    required this.onCategoriaChange,
    required this.onModalidadeChange,
    required this.onAbrirDetalhes,
    required this.onAbrirPerfil,
    required this.onFeedback,
  });

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  String _termoBusca = '';
  String _localizacao = 'Mato Grosso & SP';
  final List<String> _regioes = [
    'Mato Grosso & SP',
    'Todo o Brasil',
    'São Paulo (Interior)',
    'Goiás & Triângulo MG',
    'Paraná & MS',
  ];

  void _executarBusca() {
    final String q = widget.buscaController.text.trim();
    if (q.isEmpty) {
      setState(() => _termoBusca = '');
      widget.onFeedback('Digite um termo (ex.: John Deere, Nelore, Jacto).',
          bg: AgrouColors.navyMid);
      return;
    }
    setState(() => _termoBusca = q);
    widget.onFeedback('Filtrando oportunidades por "$q"...');
  }

  List<AnuncioItem> get _filtrados {
    return widget.anunciosAtivos.where((a) {
      if (widget.categoriaFiltro != null &&
          a.categoria != widget.categoriaFiltro) {
        return false;
      }
      if (_termoBusca.isNotEmpty) {
        final q = _termoBusca.toLowerCase();
        final match = a.titulo.toLowerCase().contains(q) ||
            a.marca.toLowerCase().contains(q) ||
            a.modelo.toLowerCase().contains(q) ||
            a.localizacao.toLowerCase().contains(q) ||
            a.categoria.toLowerCase().contains(q);
        if (!match) return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final lista = _filtrados;
    return Column(
      children: [
        // 1. AppBar fiel ao Figma
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AgrouColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.agriculture_rounded,
                    color: Colors.white, size: 18),
              ),
              const SizedBox(width: 8),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Agrou',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      color: AgrouColors.primary,
                      height: 1.0,
                    ),
                  ),
                  Text(
                    'Início',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AgrouColors.textMuted,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              InkWell(
                onTap: () => widget.onFeedback(
                    '3 notificações: novo clique no WhatsApp no Trator 8335R!'),
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Stack(
                    children: [
                      const Icon(Icons.notifications_none_rounded,
                          color: AgrouColors.navy, size: 24),
                      Positioned(
                        right: 2,
                        top: 2,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AgrouColors.danger,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: widget.onAbrirPerfil,
                child: const CircleAvatar(
                  radius: 16,
                  backgroundColor: AgrouColors.surfaceLilac,
                  child: Text(
                    'AC',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: AgrouColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // 2. Barra "MERCADO AGORA" (#131B2E)
        Container(
          width: double.infinity,
          color: AgrouColors.navy,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Row(
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: AgrouColors.mint,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                'MERCADO AGORA',
                style: TextStyle(
                  color: AgrouColors.mint,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Boi Gordo SP: R\$ 315,50/@  ▲ +0.8%',
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Conteúdo rolável
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 3. Área Hero Verde (#006B2C)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AgrouColors.primary, AgrouColors.primaryLight],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(34),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.verified_rounded,
                                color: AgrouColors.mint, size: 13),
                            SizedBox(width: 5),
                            Text(
                              'Plataforma Oficial do Agronegócio',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Negocie direto no\ncampo sem\nintermediários',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.w900,
                          height: 1.12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'A maior rede de pecuaristas, cerealistas e produtores rurais do Brasil. Conecte tratores, gado e insumos em tempo recorde.',
                        style: TextStyle(
                          color: Colors.white.withAlpha(225),
                          fontSize: 11.5,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 14),
                      // Campo de Pesquisa
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          children: [
                            const Icon(Icons.search_rounded,
                                color: AgrouColors.textMuted, size: 19),
                            const SizedBox(width: 6),
                            Expanded(
                              child: TextField(
                                controller: widget.buscaController,
                                focusNode: widget.buscaFocus,
                                onSubmitted: (_) => _executarBusca(),
                                style: const TextStyle(fontSize: 12.5),
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText:
                                      'Buscar tratores, nelore, soja, colhe...',
                                  hintStyle: TextStyle(
                                    color: AgrouColors.textMuted,
                                    fontSize: 12,
                                  ),
                                  isDense: true,
                                  contentPadding:
                                      EdgeInsets.symmetric(vertical: 11),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                widget.onCategoriaChange(null);
                                widget.buscaController.clear();
                                setState(() => _termoBusca = '');
                                widget.onFeedback('Filtros limpos.');
                              },
                              child: const Icon(Icons.tune_rounded,
                                  color: AgrouColors.primary, size: 19),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Seletor de Localização + Botão Buscar
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                final int next =
                                    (_regioes.indexOf(_localizacao) + 1) %
                                        _regioes.length;
                                setState(() => _localizacao = _regioes[next]);
                                widget.onFeedback(
                                    'Região alterada para $_localizacao');
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.location_on_outlined,
                                        color: AgrouColors.primary, size: 16),
                                    const SizedBox(width: 5),
                                    Expanded(
                                      child: Text(
                                        _localizacao,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                          color: AgrouColors.textDark,
                                        ),
                                      ),
                                    ),
                                    const Icon(Icons.keyboard_arrow_down,
                                        size: 16, color: AgrouColors.textMuted),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: _executarBusca,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AgrouColors.primaryDark,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 11),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Buscar',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12)),
                                SizedBox(width: 4),
                                Icon(Icons.arrow_forward_rounded, size: 15),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // 4. Banner de Confiança (#EAEDFF)
                InkWell(
                  onTap: () => _mostrarModalVerificados(context),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 11),
                    decoration: BoxDecoration(
                      color: AgrouColors.surfaceLilac,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AgrouColors.surfaceBorder),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.verified_user_rounded,
                            color: AgrouColors.primary, size: 22),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '100% Produtores Verificados',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                  color: AgrouColors.textDark,
                                ),
                              ),
                              Text(
                                'Zero Golpes · Checagem de CAR, GTA e Nota Fiscal',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: AgrouColors.textBody,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded,
                            color: AgrouColors.textMuted),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // 5. Setores Principais (Grade 2x2)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Setores Principais',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            color: AgrouColors.textDark,
                          ),
                        ),
                        Text(
                          'Explore por cadeia produtiva',
                          style: TextStyle(
                            fontSize: 11,
                            color: AgrouColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        widget.onCategoriaChange(null);
                        setState(() => _termoBusca = '');
                        widget.buscaController.clear();
                        widget.onFeedback('Exibindo todos os setores ativos.');
                      },
                      child: const Text(
                        'Ver todos >',
                        style: TextStyle(
                          color: AgrouColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.48,
                  children: [
                    _setorCard(
                      titulo: 'Tratores &\nMáquinas',
                      sub: 'John Deere, Case, Valtra',
                      icon: Icons.agriculture_rounded,
                      categoriaKey: 'Máquinas',
                      imgUrl:
                          'https://upload.wikimedia.org/wikipedia/commons/2/2c/John_Deere_8345_R.jpg',
                    ),
                    _setorCard(
                      titulo: 'Gado &\nAnimais',
                      sub: 'Nelore PO, Cruzamento',
                      icon: Icons.pets_rounded,
                      categoriaKey: 'Animais / Gado',
                      imgUrl:
                          'https://upload.wikimedia.org/wikipedia/commons/1/11/NeloreCattle.jpg',
                    ),
                    _setorCard(
                      titulo: 'Insumos &\nSementes',
                      sub: 'Adubos, Soja/Milho',
                      icon: Icons.eco_rounded,
                      categoriaKey: 'Insumos',
                      imgUrl:
                          'https://upload.wikimedia.org/wikipedia/commons/f/fc/Soybeanvarieties.jpg',
                    ),
                    _setorCard(
                      titulo: 'Veículos &\nCarga',
                      sub: 'Caminhonetes, Bitrens',
                      icon: Icons.local_shipping_rounded,
                      categoriaKey: 'Veículos',
                      imgUrl:
                          'https://upload.wikimedia.org/wikipedia/commons/1/1e/Ram_1500_Rebel_DT.jpg',
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // 6. Modalidades de Negócio
                const Text(
                  'Modalidades de Negócio',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: AgrouColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _modalidadeBtn('Compra Direta', Icons.shopping_cart_outlined),
                    const SizedBox(width: 8),
                    _modalidadeBtn('Leilões Ativos', Icons.gavel_rounded),
                    const SizedBox(width: 8),
                    _modalidadeBtn('Barter & Permuta', Icons.swap_horiz_rounded),
                  ],
                ),

                const SizedBox(height: 20),

                // 7. Oportunidades do Dia
                Row(
                  children: [
                    const Icon(Icons.trending_up_rounded,
                        color: AgrouColors.primary, size: 19),
                    const SizedBox(width: 6),
                    const Text(
                      'Oportunidades do Dia',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        color: AgrouColors.textDark,
                      ),
                    ),
                    const Spacer(),
                    if (widget.categoriaFiltro != null ||
                        _termoBusca.isNotEmpty)
                      InkWell(
                        onTap: () {
                          widget.onCategoriaChange(null);
                          widget.buscaController.clear();
                          setState(() => _termoBusca = '');
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AgrouColors.surfaceLilac,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Limpar filtro ×',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: AgrouColors.primary,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                if (lista.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AgrouColors.surfaceSoft,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AgrouColors.surfaceBorder),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.search_off_rounded,
                            color: AgrouColors.textMuted, size: 32),
                        SizedBox(height: 6),
                        Text(
                          'Nenhum lote encontrado neste filtro.',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AgrouColors.textDark,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Toque em "Ver todos >" para listar todas as oportunidades.',
                          style: TextStyle(
                              fontSize: 11.5, color: AgrouColors.textMuted),
                        ),
                      ],
                    ),
                  )
                else
                  ...lista.map((a) => _oportunidadeCard(a)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _setorCard({
    required String titulo,
    required String sub,
    required IconData icon,
    required String categoriaKey,
    required String imgUrl,
  }) {
    final bool selecionado = widget.categoriaFiltro == categoriaKey;
    return InkWell(
      onTap: () {
        widget.onCategoriaChange(selecionado ? null : categoriaKey);
        widget.onFeedback(selecionado
            ? 'Filtro de setor removido.'
            : 'Filtrando setor: $categoriaKey');
      },
      borderRadius: BorderRadius.circular(14),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Container(
          decoration: BoxDecoration(
            color: AgrouColors.navyMid, // Cor escura de segurança (fallback)
            border: selecionado
                ? Border.all(color: AgrouColors.mint, width: 2.5)
                : null,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                imgUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(color: AgrouColors.navyMid),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withAlpha(70),
                      Colors.black.withAlpha(205),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(icon, color: AgrouColors.mint, size: 18),
                    const SizedBox(height: 4),
                    Text(
                      titulo,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      sub,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withAlpha(200),
                        fontSize: 9.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _modalidadeBtn(String label, IconData icon) {
    final bool ativo = widget.modalidadeSelecionada == label;
    return Expanded(
      child: InkWell(
        onTap: () {
          widget.onModalidadeChange(label);
          widget.onFeedback('Modalidade selecionada: $label');
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(
            color: ativo ? AgrouColors.primary : AgrouColors.surfaceSoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: ativo ? AgrouColors.primary : AgrouColors.surfaceBorder,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 19,
                color: ativo ? Colors.white : AgrouColors.navy,
              ),
              const SizedBox(height: 5),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  color: ativo ? Colors.white : AgrouColors.textDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _oportunidadeCard(AnuncioItem a) {
    return GestureDetector(
      onTap: () => widget.onAbrirDetalhes(a),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AgrouColors.surfaceBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 155,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    a.fotos.first,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AgrouColors.navyMid,
                      child: const Icon(Icons.agriculture_rounded,
                          color: Colors.white54, size: 42),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: a.destaque
                            ? AgrouColors.gold
                            : AgrouColors.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        a.destaque ? '⚡ Destaque Topo Agro' : a.categoria,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withAlpha(165),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'FOB ${a.localizacao}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          a.titulo,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w900,
                            color: AgrouColors.textDark,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Valor à vista',
                            style: TextStyle(
                                fontSize: 9.5, color: AgrouColors.textMuted),
                          ),
                          Text(
                            formatarMoeda(a.valor),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: AgrouColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Ano ${a.ano} · ${a.horimetroOuPeso} · ${a.potenciaOuRaca}',
                    style: const TextStyle(
                        fontSize: 11.5, color: AgrouColors.textBody),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.verified_rounded,
                          size: 14, color: AgrouColors.primary),
                      const SizedBox(width: 4),
                      const Text(
                        'Produtor Verificado',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AgrouColors.primary,
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        'Ver detalhes →',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: AgrouColors.navy,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _mostrarModalVerificados(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.verified_user_rounded, color: AgrouColors.primary),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Selo Produtor Verificado',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
        content: const Text(
          'Todos os anunciantes passam por auditoria em 3 etapas:\n\n'
          '1. Validação cadastral de CPF/CNPJ e CAR (Cadastro Ambiental Rural);\n'
          '2. Confirmação de titularidade do WhatsApp comercial;\n'
          '3. Checagem visual do 1º anúncio contra clonagem de fotos e preços irreais.',
          style: TextStyle(fontSize: 13, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Entendi'),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// TELA 2 — DETALHES DO LOTE (M2) — GALERIA, FICHA TÉCNICA E WHATSAPP
// =============================================================================
class DetalhesLoteScreen extends StatefulWidget {
  final AnuncioItem anuncio;
  final VoidCallback onContatoWhatsapp;
  final VoidCallback onVerPainel;

  const DetalhesLoteScreen({
    super.key,
    required this.anuncio,
    required this.onContatoWhatsapp,
    required this.onVerPainel,
  });

  @override
  State<DetalhesLoteScreen> createState() => _DetalhesLoteScreenState();
}

class _DetalhesLoteScreenState extends State<DetalhesLoteScreen> {
  int _fotoIdx = 0;
  bool _favorito = false;

  void _abrirDialogWhatsapp() {
    widget.onContatoWhatsapp();
    final a = widget.anuncio;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.chat_rounded, color: AgrouColors.whatsapp),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Contato Direto via WhatsApp',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
        content: Text(
          'Deep-link gerado para (17) 99821-XXXX:\n\n'
          '“Olá, Antônio! Vi seu anúncio "${a.titulo}" (${formatarMoeda(a.valor)}) no Agrou e tenho interesse em negociar direto.”\n\n'
          '✓ Clique contabilizado no Painel do Anunciante!',
          style: const TextStyle(fontSize: 13, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.anuncio;
    return Scaffold(
      backgroundColor: AgrouColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AgrouColors.navy),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Detalhes do Lote',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AgrouColors.navy,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _favorito ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: _favorito ? AgrouColors.danger : AgrouColors.navy,
            ),
            onPressed: () => setState(() => _favorito = !_favorito),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 96),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Galeria principal
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 225,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      a.fotos[_fotoIdx.clamp(0, a.fotos.length - 1)],
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AgrouColors.navyMid,
                        child: const Icon(Icons.agriculture_rounded,
                            color: Colors.white54, size: 54),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: AgrouColors.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          a.categoria,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withAlpha(175),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${_fotoIdx + 1}/${a.fotos.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (a.fotos.length > 1) ...[
              const SizedBox(height: 8),
              SizedBox(
                height: 54,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: a.fotos.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, idx) {
                    final bool sel = idx == _fotoIdx;
                    return GestureDetector(
                      onTap: () => setState(() => _fotoIdx = idx),
                      child: Container(
                        width: 72,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: sel
                                ? AgrouColors.primary
                                : AgrouColors.surfaceBorder,
                            width: sel ? 2.5 : 1,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.network(a.fotos[idx], fit: BoxFit.cover),
                      ),
                    );
                  },
                ),
              ),
            ],
            const SizedBox(height: 14),
            // Título e Preço
            Text(
              a.titulo,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AgrouColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on_outlined,
                    size: 15, color: AgrouColors.textMuted),
                const SizedBox(width: 3),
                Text(
                  '${a.localizacao} · ${a.modalidade}',
                  style: const TextStyle(
                      fontSize: 12, color: AgrouColors.textMuted),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AgrouColors.surfaceSoft,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AgrouColors.surfaceBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Valor à vista / Liquidação (0% de comissão Agrou)',
                    style:
                        TextStyle(fontSize: 11, color: AgrouColors.textMuted),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formatarMoeda(a.valor),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: AgrouColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      if (a.aceitaContraproposta) _chip('Aceita Contraproposta'),
                      if (a.aceitaBarter) _chip('Permuta / Barter Safra'),
                      if (a.aptoFinanciamento) _chip('Plano Safra / Moderfrota'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Ficha Técnica em 2 colunas com barrinha verde
            Row(
              children: [
                Container(
                  width: 4,
                  height: 18,
                  decoration: BoxDecoration(
                    color: AgrouColors.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Ficha Técnica Auditada',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: AgrouColors.textDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AgrouColors.surfaceBorder),
              ),
              child: Column(
                children: [
                  _fichaRow('Marca / Raça', a.marca, 'Modelo', a.modelo),
                  const Divider(height: 16, color: AgrouColors.surfaceLilac),
                  _fichaRow(
                      'Ano', a.ano, 'Horímetro / Peso', a.horimetroOuPeso),
                  const Divider(height: 16, color: AgrouColors.surfaceLilac),
                  _fichaRow('Potência / Genética', a.potenciaOuRaca,
                      'Tração / Finalidade', a.tracaoOuFinalidade),
                  const Divider(height: 16, color: AgrouColors.surfaceLilac),
                  _fichaRow('Localização', a.localizacao, 'Conservação',
                      a.conservacao),
                ],
              ),
            ),

            const SizedBox(height: 14),
            const Text(
              'Descrição do Lote',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: AgrouColors.textDark,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              a.descricao,
              style: const TextStyle(
                fontSize: 12.5,
                color: AgrouColors.textBody,
                height: 1.45,
              ),
            ),

            const SizedBox(height: 16),

            // Card do Produtor Verificado
            InkWell(
              onTap: widget.onVerPainel,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AgrouColors.surfaceLilac,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AgrouColors.surfaceBorder),
                ),
                child: const Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: AgrouColors.primary,
                      child: Text('AC',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800)),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Antônio Carlos Novaes',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                  color: AgrouColors.textDark,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(Icons.verified_rounded,
                                  size: 15, color: AgrouColors.primary),
                            ],
                          ),
                          Text(
                            'Fazenda Boa Esperança · CPF/CNPJ e CAR validados',
                            style: TextStyle(
                                fontSize: 11, color: AgrouColors.textBody),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        color: AgrouColors.textMuted),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _abrirDialogWhatsapp,
                icon: const Icon(Icons.chat_rounded, size: 19),
                label: const Text(
                  'Falar pelo WhatsApp',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AgrouColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AgrouColors.mintSoft,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AgrouColors.primary.withAlpha(70)),
      ),
      child: Text(
        '✓ $label',
        style: const TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: AgrouColors.primary,
        ),
      ),
    );
  }

  Widget _fichaRow(String l1, String v1, String l2, String v2) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l1,
                  style: const TextStyle(
                      fontSize: 10, color: AgrouColors.textMuted)),
              const SizedBox(height: 2),
              Text(v1,
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AgrouColors.textDark)),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l2,
                  style: const TextStyle(
                      fontSize: 10, color: AgrouColors.textMuted)),
              const SizedBox(height: 2),
              Text(v2,
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AgrouColors.textDark)),
            ],
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// TELA 3 — ANUNCIAR (M3 — CRIAR / EDITAR) — FIEL AO FIGMA (435 px)
// =============================================================================
class AnunciarScreen extends StatefulWidget {
  final AnuncioItem? anuncioEdicao;
  const AnunciarScreen({super.key, this.anuncioEdicao});

  @override
  State<AnunciarScreen> createState() => _AnunciarScreenState();
}

class _AnunciarScreenState extends State<AnunciarScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _categoria;
  late String _marca;
  late TextEditingController _modeloCtrl;
  late TextEditingController _anoCtrl;
  late TextEditingController _horimetroCtrl;
  late TextEditingController _potenciaCtrl;
  late TextEditingController _tracaoCtrl;
  late TextEditingController _conservacaoCtrl;
  late TextEditingController _valorCtrl;
  late TextEditingController _localCtrl;
  bool _aceitaContra = true;
  bool _aceitaBarter = true;
  bool _aptoFinanc = true;
  bool _destaqueTopo = true;
  bool _enviando = false; // Trava anti-duplo-toque (T6)

  final List<String> _marcas = [
    'John Deere',
    'Case IH',
    'New Holland',
    'Jacto',
    'Massey Ferguson',
    'Valtra',
    'Baldan',
    'Nelore PO',
  ];

  @override
  void initState() {
    super.initState();
    final e = widget.anuncioEdicao;
    _categoria = e?.categoria ?? 'Máquinas';
    _marca = (e != null && _marcas.contains(e.marca)) ? e.marca : 'John Deere';
    _modeloCtrl = TextEditingController(text: e?.modelo ?? '8335R');
    _anoCtrl = TextEditingController(text: e?.ano ?? '2013');
    _horimetroCtrl = TextEditingController(
        text: e?.horimetroOuPeso.replaceAll(' hrs', '') ?? '1.150');
    _potenciaCtrl = TextEditingController(
        text: e?.potenciaOuRaca.replaceAll(' CV', '') ?? '335');
    _tracaoCtrl = TextEditingController(
        text: e?.tracaoOuFinalidade ?? '4x4 Integral');
    _conservacaoCtrl = TextEditingController(
        text: e?.conservacao ??
            'Usado - Excelente estado (Revisado em concessionária)');
    _valorCtrl = TextEditingController(
        text: e != null ? e.valor.toStringAsFixed(2).replaceAll('.', ',') : '430.000,00');
    _localCtrl = TextEditingController(text: e?.localizacao ?? 'Mirassol, SP');
    _aceitaContra = e?.aceitaContraproposta ?? true;
    _aceitaBarter = e?.aceitaBarter ?? true;
    _aptoFinanc = e?.aptoFinanciamento ?? true;
    _destaqueTopo = e?.destaque ?? true;
  }

  @override
  void dispose() {
    _modeloCtrl.dispose();
    _anoCtrl.dispose();
    _horimetroCtrl.dispose();
    _potenciaCtrl.dispose();
    _tracaoCtrl.dispose();
    _conservacaoCtrl.dispose();
    _valorCtrl.dispose();
    _localCtrl.dispose();
    super.dispose();
  }

  double? _parseValor(String raw) {
    final clean = raw
        .replaceAll('R\$', '')
        .replaceAll(' ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');
    return double.tryParse(clean);
  }

  void _submeter({required bool salvarRascunho}) {
    if (_enviando) return;
    if (!salvarRascunho && !(_formKey.currentState?.validate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha os campos obrigatórios antes de publicar.'),
          backgroundColor: AgrouColors.danger,
        ),
      );
      return;
    }

    setState(() => _enviando = true);
    final double valorParsed = _parseValor(_valorCtrl.text) ?? 0;
    final String modelo = _modeloCtrl.text.trim().isEmpty
        ? 'Lote Rural'
        : _modeloCtrl.text.trim();
    final String prefixo = _categoria == 'Máquinas' ? 'Trator ' : '';
    final String titulo = widget.anuncioEdicao != null &&
            widget.anuncioEdicao!.modelo == modelo
        ? widget.anuncioEdicao!.titulo
        : '$prefixo$_marca $modelo';

    final AnuncioItem novo = (widget.anuncioEdicao != null)
        ? widget.anuncioEdicao!.copyWith(
            categoria: _categoria,
            marca: _marca,
            modelo: modelo,
            titulo: titulo,
            ano: _anoCtrl.text.trim(),
            horimetroOuPeso: '${_horimetroCtrl.text.trim()} hrs',
            potenciaOuRaca: '${_potenciaCtrl.text.trim()} CV',
            tracaoOuFinalidade: _tracaoCtrl.text.trim(),
            conservacao: _conservacaoCtrl.text.trim(),
            valor: valorParsed,
            localizacao: _localCtrl.text.trim(),
            aceitaContraproposta: _aceitaContra,
            aceitaBarter: _aceitaBarter,
            aptoFinanciamento: _aptoFinanc,
            destaque: _destaqueTopo,
          )
        : AnuncioItem(
            id: 'ad-${DateTime.now().millisecondsSinceEpoch}',
            categoria: _categoria,
            marca: _marca,
            modelo: modelo,
            titulo: titulo,
            ano: _anoCtrl.text.trim(),
            horimetroOuPeso: '${_horimetroCtrl.text.trim()} hrs',
            potenciaOuRaca: '${_potenciaCtrl.text.trim()} CV',
            tracaoOuFinalidade: _tracaoCtrl.text.trim(),
            conservacao: _conservacaoCtrl.text.trim(),
            valor: valorParsed > 0 ? valorParsed : 430000,
            localizacao: _localCtrl.text.trim(),
            modalidade: _aceitaBarter ? 'Barter & Permuta' : 'Compra Direta',
            aceitaContraproposta: _aceitaContra,
            aceitaBarter: _aceitaBarter,
            aptoFinanciamento: _aptoFinanc,
            destaque: _destaqueTopo,
            diasBadge: salvarRascunho ? 'Rascunho no Galpão' : 'Ativo · agora',
            descricao:
                '$titulo (${_anoCtrl.text.trim()}), ${_conservacaoCtrl.text.trim()}. Contato direto com o proprietário verificado em ${_localCtrl.text.trim()}.',
            fotos: _categoria == 'Animais / Gado'
                ? [
                    'https://upload.wikimedia.org/wikipedia/commons/1/11/NeloreCattle.jpg',
                  ]
                : [
                    'https://upload.wikimedia.org/wikipedia/commons/2/2c/John_Deere_8345_R.jpg',
                    'https://upload.wikimedia.org/wikipedia/commons/7/78/John_Deere_8R_370.jpg',
                  ],
            status:
                salvarRascunho ? AnuncioStatus.pausado : AnuncioStatus.ativo,
          );

    Navigator.of(context).pop(novo);
  }

  @override
  Widget build(BuildContext context) {
    final bool editando = widget.anuncioEdicao != null;
    return Scaffold(
      backgroundColor: AgrouColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AgrouColors.navy),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            const Text('Agrou  ',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: AgrouColors.primary)),
            Text(
              editando ? 'Editar Anúncio' : 'Anunciar',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AgrouColors.navy,
              ),
            ),
          ],
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Passo 2 de 3
              Row(
                children: [
                  const Icon(Icons.looks_two_rounded,
                      color: AgrouColors.primary, size: 18),
                  const SizedBox(width: 6),
                  const Text(
                    'Dados Técnicos & Fotos',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: AgrouColors.textDark,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Passo 2 de 3',
                    style:
                        TextStyle(fontSize: 11, color: AgrouColors.textMuted),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: const LinearProgressIndicator(
                  value: 0.66,
                  minHeight: 5,
                  backgroundColor: AgrouColors.surfaceLilac,
                  color: AgrouColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('1. Dados Básicos',
                      style: TextStyle(
                          fontSize: 10, color: AgrouColors.primary)),
                  Text('2. Especificações',
                      style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: AgrouColors.primary)),
                  Text('3. Revisão & Contrato',
                      style: TextStyle(
                          fontSize: 10, color: AgrouColors.textMuted)),
                ],
              ),

              const SizedBox(height: 14),

              // Fotos & Registro Obrigatório
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Fotos & Registro Obrigatório',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w900,
                        color: AgrouColors.textDark,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AgrouColors.goldSoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'AUDITORIA AGROU',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        color: AgrouColors.gold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Grade 2x2 com mainAxisExtent: 122 + FittedBox (correção T7 320px!)
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                mainAxisExtent: 112,
                children: [
                  _fotoThumb('✓ Horímetro OK',
                      'https://upload.wikimedia.org/wikipedia/commons/2/2c/John_Deere_8345_R.jpg'),
                  _fotoThumb('Vista Frontal',
                      'https://upload.wikimedia.org/wikipedia/commons/7/78/John_Deere_8R_370.jpg'),
                  _fotoThumb('Pneus & Rodado',
                      'https://upload.wikimedia.org/wikipedia/commons/c/c1/John_Deere_8R_410_tractor_(Belagro-2021)_2.jpg'),
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Câmera/Galeria aberta para adicionar foto (Cloudinary CDN).'),
                          backgroundColor: AgrouColors.primary,
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AgrouColors.surfaceSoft,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: AgrouColors.surfaceBorder, width: 1.5),
                      ),
                      child: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_a_photo_rounded,
                                color: AgrouColors.primary, size: 24),
                            SizedBox(height: 4),
                            Text('Adicionar Foto',
                                style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                    color: AgrouColors.primary)),
                            Text('Implemento / Motor',
                                style: TextStyle(
                                    fontSize: 9.5,
                                    color: AgrouColors.textMuted)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Classificação do Maquinário
              const Text(
                'Classificação do Maquinário',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: AgrouColors.textDark),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _catToggle('Máquinas', Icons.agriculture_rounded),
                  const SizedBox(width: 8),
                  _catToggle('Animais / Gado', Icons.pets_rounded),
                ],
              ),
              const SizedBox(height: 10),
              _label('MARCA FABRICANTE'),
              DropdownButtonFormField<String>(
                value: _marca,
                decoration: _inputDeco('Selecione a marca'),
                items: _marcas
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (v) => setState(() => _marca = v ?? _marca),
              ),
              const SizedBox(height: 10),
              _label('MODELO COMERCIAL *'),
              TextFormField(
                controller: _modeloCtrl,
                decoration: _inputDeco('Ex.: 8335R'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Informe o modelo comercial'
                    : null,
              ),

              const SizedBox(height: 16),

              // Ficha Técnica Obrigatória
              const Text(
                'Ficha Técnica Obrigatória',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: AgrouColors.textDark),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('ANO FABRICAÇÃO'),
                        TextFormField(
                          controller: _anoCtrl,
                          keyboardType: TextInputType.number,
                          decoration: _inputDeco('2021'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('HORÍMETRO (HORAS)'),
                        TextFormField(
                          controller: _horimetroCtrl,
                          decoration: _inputDeco('1.150'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('POTÊNCIA NOMINAL (CV)'),
                        TextFormField(
                          controller: _potenciaCtrl,
                          decoration: _inputDeco('335'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('TIPO DE TRAÇÃO'),
                        TextFormField(
                          controller: _tracaoCtrl,
                          decoration: _inputDeco('4x4 Integral'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _label('ESTADO DE CONSERVAÇÃO'),
              TextFormField(
                controller: _conservacaoCtrl,
                decoration: _inputDeco('Usado - Excelente estado'),
              ),

              const SizedBox(height: 16),

              // Condições Comerciais
              const Text(
                'Condições Comerciais',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: AgrouColors.textDark),
              ),
              const SizedBox(height: 8),
              _label('VALOR À VISTA / LIQUIDAÇÃO (R\$) *'),
              TextFormField(
                controller: _valorCtrl,
                keyboardType: TextInputType.number,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  color: AgrouColors.primary,
                ),
                decoration: _inputDeco('430.000,00', prefix: 'R\$ '),
                validator: (v) {
                  final parsed = _parseValor(v ?? '');
                  if (parsed == null || parsed <= 0) {
                    return 'Informe um valor válido maior que zero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              _checkTile('Aceita Contraproposta',
                  'Aberto a margem de desconto para pagamento imediato',
                  _aceitaContra, (v) => setState(() => _aceitaContra = v)),
              _checkTile('Permuta por Grãos (Barter Safra)',
                  'Equivalência em sacas de Soja / Milho na colheita',
                  _aceitaBarter, (v) => setState(() => _aceitaBarter = v)),
              _checkTile('Apto para Financiamento Bancário',
                  'Documentação desimpedida para Plano Safra / Moderfrota',
                  _aptoFinanc, (v) => setState(() => _aptoFinanc = v)),

              const SizedBox(height: 14),
              const Text(
                'Origem e Contato Certificado',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: AgrouColors.textDark),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AgrouColors.surfaceBorder),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.phone_android_rounded,
                        color: AgrouColors.primary, size: 18),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text('(17) 99821-XXXX',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 13)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AgrouColors.mintSoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text('✓ WhatsApp Validado',
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: AgrouColors.primary)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              _label('PONTO DE COLETA / INSPEÇÃO'),
              TextFormField(
                controller: _localCtrl,
                decoration: _inputDeco('Mirassol, SP'),
              ),

              const SizedBox(height: 14),

              // Card Destaque Topo Agro
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AgrouColors.surfaceLilac,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AgrouColors.surfaceBorder),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AgrouColors.gold,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.workspace_premium_rounded,
                          color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text('Destaque Topo Agro',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13)),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AgrouColors.goldSoft,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text('5x Mais Vistas',
                                    style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        color: AgrouColors.gold)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Fixe no topo da busca com selo verificado · R\$ 49,90 (30d)',
                            style: TextStyle(
                                fontSize: 10.5, color: AgrouColors.textBody),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _destaqueTopo,
                      activeColor: AgrouColors.primary,
                      onChanged: (v) => setState(() => _destaqueTopo = v),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Botões finais
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _enviando
                      ? null
                      : () => _submeter(salvarRascunho: false),
                  icon: const Icon(Icons.rocket_launch_rounded, size: 18),
                  label: Text(
                    editando ? 'Salvar Alterações' : 'Publicar Anúncio Agora',
                    style: const TextStyle(
                        fontWeight: FontWeight.w900, fontSize: 14),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AgrouColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              if (!editando) ...[
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _enviando
                        ? null
                        : () => _submeter(salvarRascunho: true),
                    icon: const Icon(Icons.bookmark_border_rounded, size: 17),
                    label: const Text(
                      'Salvar Rascunho & Continuar no Galpão',
                      style: TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 12.5),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AgrouColors.navy,
                      side: const BorderSide(color: AgrouColors.surfaceBorder),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _fotoThumb(String badge, String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(url,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(color: AgrouColors.navyMid)),
          Positioned(
            bottom: 6,
            left: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black.withAlpha(175),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(badge,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _catToggle(String cat, IconData icon) {
    final bool sel = _categoria == cat;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _categoria = cat),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: sel ? AgrouColors.primary : AgrouColors.surfaceSoft,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: sel ? AgrouColors.primary : AgrouColors.surfaceBorder),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 17, color: sel ? Colors.white : AgrouColors.navy),
              const SizedBox(width: 6),
              Text(
                cat,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: sel ? Colors.white : AgrouColors.navy,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String txt) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        txt,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: AgrouColors.textMuted,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  InputDecoration _inputDeco(String hint, {String? prefix}) {
    return InputDecoration(
      hintText: hint,
      prefixText: prefix,
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AgrouColors.surfaceBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AgrouColors.surfaceBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AgrouColors.primary, width: 1.5),
      ),
    );
  }

  Widget _checkTile(
      String title, String sub, bool val, ValueChanged<bool> onChanged) {
    return CheckboxListTile(
      value: val,
      onChanged: (v) => onChanged(v ?? false),
      activeColor: AgrouColors.primary,
      contentPadding: EdgeInsets.zero,
      dense: true,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(title,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
      subtitle: Text(sub,
          style: const TextStyle(fontSize: 10.5, color: AgrouColors.textMuted)),
    );
  }
}

// =============================================================================
// TELA 4 — PAINEL: MEUS ANÚNCIOS (M4) — FIEL AO FIGMA (390 px)
// =============================================================================
class PainelAnunciosScreen extends StatefulWidget {
  final List<AnuncioItem> anuncios;
  final int tabInicial;
  final int totalAtivos;
  final int totalViews;
  final int totalWhatsapp;
  final VoidCallback onNovoAnuncio;
  final ValueChanged<AnuncioItem> onEditar;
  final ValueChanged<AnuncioItem> onAbrirDetalhes;
  final void Function(AnuncioItem item, AnuncioStatus status, {String? motivo})
      onAlterarStatus;
  final ValueChanged<AnuncioItem> onExcluir;
  final void Function(String msg, {Color bg}) onFeedback;

  const PainelAnunciosScreen({
    super.key,
    required this.anuncios,
    required this.tabInicial,
    required this.totalAtivos,
    required this.totalViews,
    required this.totalWhatsapp,
    required this.onNovoAnuncio,
    required this.onEditar,
    required this.onAbrirDetalhes,
    required this.onAlterarStatus,
    required this.onExcluir,
    required this.onFeedback,
  });

  @override
  State<PainelAnunciosScreen> createState() => _PainelAnunciosScreenState();
}

class _PainelAnunciosScreenState extends State<PainelAnunciosScreen> {
  late int _abaStatus; // 0: Ativos | 1: Pausados | 2: Vendidos

  @override
  void initState() {
    super.initState();
    _abaStatus = widget.tabInicial;
  }

  @override
  void didUpdateWidget(covariant PainelAnunciosScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tabInicial != widget.tabInicial) {
      _abaStatus = widget.tabInicial;
    }
  }

  void _abrirModalEncerramento(AnuncioItem item) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          'Você vendeu este lote pela Agrou?',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        content: const Text(
          'Sua resposta ajuda a medir a liquidez real do marketplace (1 clique):',
          style: TextStyle(fontSize: 12.5),
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AgrouColors.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(context);
              widget.onAlterarStatus(item, AnuncioStatus.vendido,
                  motivo: 'Vendido pela Agrou');
              widget.onFeedback('Parabéns pela venda registrada na Agrou!');
            },
            child: const Text('Sim, vendi pela Agrou'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              widget.onAlterarStatus(item, AnuncioStatus.vendido,
                  motivo: 'Vendido por outro canal');
            },
            child: const Text('Vendi por outro canal'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ativos =
        widget.anuncios.where((a) => a.status == AnuncioStatus.ativo).toList();
    final pausados = widget.anuncios
        .where((a) => a.status == AnuncioStatus.pausado)
        .toList();
    final vendidos = widget.anuncios
        .where((a) => a.status == AnuncioStatus.vendido)
        .toList();

    final listaAtual =
        _abaStatus == 0 ? ativos : (_abaStatus == 1 ? pausados : vendidos);

    return Column(
      children: [
        // Top header
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Agrou',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: AgrouColors.primary,
                          height: 1.0)),
                  Text('Meus Anúncios',
                      style: TextStyle(
                          fontSize: 11, color: AgrouColors.textMuted)),
                ],
              ),
              const Spacer(),
              IconButton(
                onPressed: widget.onNovoAnuncio,
                icon: const Icon(Icons.add_circle_outline_rounded,
                    color: AgrouColors.primary),
                tooltip: 'Novo anúncio',
              ),
            ],
          ),
        ),
        // Barra cotações
        Container(
          width: double.infinity,
          color: AgrouColors.navy,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: const Text(
            'Soja Mar/25: R\$ 138,40/sc (+0.8%)  |  Milho Campinas: R\$ 68,20/sc (+0.3%)',
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Produtor + 3 Métricas
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AgrouColors.surfaceBorder),
                  ),
                  child: Column(
                    children: [
                      const Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: AgrouColors.primary,
                            child: Text('AC',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800)),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text('Produtor Verificado',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: AgrouColors.primary)),
                                    SizedBox(width: 3),
                                    Icon(Icons.verified_rounded,
                                        size: 13, color: AgrouColors.primary),
                                  ],
                                ),
                                Text(
                                  'Antônio Carlos Novaes',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w900,
                                      color: AgrouColors.textDark),
                                ),
                                Text(
                                  'Fazenda Boa Esperança · Mirassol, SP',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: AgrouColors.textMuted),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _kpiBox('${widget.totalAtivos}', 'Anúncios Ativos',
                              null),
                          const SizedBox(width: 8),
                          _kpiBox('${widget.totalWhatsapp}', 'Cliques WhatsApp',
                              '+14%'),
                          const SizedBox(width: 8),
                          _kpiBox('${widget.totalViews}', 'Visualizações', 'Mês'),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Cabeçalho Gestão + Novo anúncio
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Gestão de Lotes & Máquinas',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            color: AgrouColors.textDark),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: widget.onNovoAnuncio,
                      icon: const Icon(Icons.add_circle_outline_rounded,
                          size: 16),
                      label: const Text('Novo anúncio',
                          style: TextStyle(
                              fontSize: 11.5, fontWeight: FontWeight.w800)),
                      style: TextButton.styleFrom(
                          foregroundColor: AgrouColors.primary),
                    ),
                  ],
                ),

                // Abas Ativos | Pausados | Vendidos
                Row(
                  children: [
                    _tabPill(0, 'Ativos', ativos.length),
                    const SizedBox(width: 8),
                    _tabPill(1, 'Pausados', pausados.length),
                    const SizedBox(width: 8),
                    _tabPill(2, 'Vendidos', vendidos.length),
                  ],
                ),
                const SizedBox(height: 12),

                if (listaAtual.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AgrouColors.surfaceSoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      'Nenhum anúncio nesta aba.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AgrouColors.textMuted),
                    ),
                  )
                else
                  ...listaAtual.map((a) => _painelCard(a)),

                const SizedBox(height: 14),

                // Card Segurança da Propriedade (fiel ao Figma página 3)
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AgrouColors.surfaceLilac,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AgrouColors.surfaceBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.shield_rounded,
                              color: AgrouColors.primary, size: 20),
                          const SizedBox(width: 6),
                          const Expanded(
                            child: Text(
                              'Segurança da Propriedade',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w900,
                                  color: AgrouColors.textDark),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AgrouColors.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text('100% Validado',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Documentação do produtor auditada. Seus anúncios possuem selo de confiabilidade institucional contra fraudes.',
                        style: TextStyle(
                            fontSize: 11,
                            color: AgrouColors.textBody,
                            height: 1.35),
                      ),
                      const SizedBox(height: 10),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('✓ CPF / CNPJ Titular',
                              style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: AgrouColors.textDark)),
                          Text('***.482.908-**',
                              style: TextStyle(
                                  fontSize: 11.5,
                                  color: AgrouColors.textMuted)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('✓ CAR (Cadastro Ambiental Rural)',
                              style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: AgrouColors.textDark)),
                          Text('SP-3530300-***',
                              style: TextStyle(
                                  fontSize: 11.5,
                                  color: AgrouColors.textMuted)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => widget.onFeedback(
                                  'Cartilha Antifraude aberta (checklists de inspeção).'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AgrouColors.navy,
                                side: const BorderSide(
                                    color: AgrouColors.surfaceBorder),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                              ),
                              child: const Text('Cartilha Antifraude',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => widget.onFeedback(
                                  'Conectando ao Suporte Agro via WhatsApp...'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AgrouColors.primary,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                              ),
                              child: const Text('Suporte WhatsApp',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _kpiBox(String value, String label, String? tag) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: AgrouColors.surfaceSoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            if (tag != null)
              Text(tag,
                  style: const TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      color: AgrouColors.primary)),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AgrouColors.textDark,
              ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 9.5, color: AgrouColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabPill(int idx, String label, int count) {
    final bool sel = _abaStatus == idx;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _abaStatus = idx),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: sel ? AgrouColors.primary : AgrouColors.surfaceSoft,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: sel ? Colors.white : AgrouColors.textBody,
                ),
              ),
              const SizedBox(width: 5),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: sel
                      ? Colors.white.withAlpha(50)
                      : AgrouColors.surfaceBorder,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: sel ? Colors.white : AgrouColors.navy,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _painelCard(AnuncioItem a) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AgrouColors.surfaceBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => widget.onAbrirDetalhes(a),
            child: SizedBox(
              height: 135,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    a.fotos.first,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AgrouColors.navyMid),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: a.status == AnuncioStatus.ativo
                            ? AgrouColors.primary
                            : (a.status == AnuncioStatus.pausado
                                ? AgrouColors.gold
                                : AgrouColors.navy),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        a.diasBadge,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => widget.onAbrirDetalhes(a),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          a.titulo,
                          style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w900,
                              color: AgrouColors.textDark),
                        ),
                      ),
                      Text(
                        formatarMoeda(a.valor),
                        style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w900,
                            color: AgrouColors.primary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Ano ${a.ano} · ${a.horimetroOuPeso} · ${a.localizacao}',
                  style: const TextStyle(
                      fontSize: 11, color: AgrouColors.textMuted),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.visibility_outlined,
                        size: 14, color: AgrouColors.textMuted),
                    const SizedBox(width: 4),
                    Text('${a.visualizacoes} visualizações',
                        style: const TextStyle(
                            fontSize: 11, color: AgrouColors.textBody)),
                    const SizedBox(width: 14),
                    const Icon(Icons.chat_bubble_outline_rounded,
                        size: 13, color: AgrouColors.primary),
                    const SizedBox(width: 4),
                    Text('${a.cliquesWhatsapp} contatos WhatsApp',
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AgrouColors.primary)),
                  ],
                ),
                const SizedBox(height: 10),
                if (a.status == AnuncioStatus.ativo) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => widget.onFeedback(
                          'Checkout Destaque Ouro (R\$ 29,90 / 15d) iniciado!'),
                      icon: const Icon(Icons.bolt_rounded, size: 17),
                      label: const Text(
                        'Turbinar Anúncio (Destaque Regional)',
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w800),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AgrouColors.gold,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => widget.onEditar(a),
                          icon: const Icon(Icons.edit_outlined, size: 15),
                          label: const Text('Editar',
                              style: TextStyle(fontSize: 11.5)),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              widget.onAlterarStatus(a, AnuncioStatus.pausado),
                          icon: const Icon(Icons.pause_circle_outline, size: 15),
                          label: const Text('Pausar',
                              style: TextStyle(fontSize: 11.5)),
                        ),
                      ),
                      const SizedBox(width: 6),
                      IconButton(
                        onPressed: () => widget.onExcluir(a),
                        icon: const Icon(Icons.delete_outline_rounded,
                            color: AgrouColors.danger, size: 20),
                        tooltip: 'Excluir',
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton.icon(
                      onPressed: () => _abrirModalEncerramento(a),
                      icon: const Icon(Icons.check_circle_outline_rounded,
                          size: 16),
                      label: const Text('Marcar como Vendido',
                          style: TextStyle(
                              fontSize: 11.5, fontWeight: FontWeight.w700)),
                      style: TextButton.styleFrom(
                          foregroundColor: AgrouColors.primary),
                    ),
                  ),
                ] else if (a.status == AnuncioStatus.pausado) ...[
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              widget.onAlterarStatus(a, AnuncioStatus.ativo),
                          icon: const Icon(Icons.play_arrow_rounded, size: 17),
                          label: const Text('Reativar Anúncio',
                              style: TextStyle(
                                  fontSize: 11.5, fontWeight: FontWeight.w800)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AgrouColors.primary,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _abrirModalEncerramento(a),
                          icon: const Icon(Icons.check_rounded, size: 16),
                          label: const Text('Confirmar Venda',
                              style: TextStyle(fontSize: 11.5)),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  Text(
                    '✓ ${a.motivoEncerramento ?? "Venda concluída"}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AgrouColors.primary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// TELA 5 (ABA PERFIL) — CONTA VERIFICADA E RESUMO DO PLANO
// =============================================================================
class PerfilSegurancaScreen extends StatelessWidget {
  final int ativosCount;
  final int totalViews;
  final int totalWhatsapp;
  final VoidCallback onIrParaPainel;
  final VoidCallback onIrParaAnunciar;
  final void Function(String msg, {Color bg}) onFeedback;

  const PerfilSegurancaScreen({
    super.key,
    required this.ativosCount,
    required this.totalViews,
    required this.totalWhatsapp,
    required this.onIrParaPainel,
    required this.onIrParaAnunciar,
    required this.onFeedback,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Meu Perfil Agro',
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AgrouColors.textDark),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AgrouColors.surfaceBorder),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AgrouColors.primary,
                  child: Text('AC',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w900)),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Antônio Carlos Novaes',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w900)),
                      Text('Fazenda Boa Esperança · Mirassol, SP',
                          style: TextStyle(
                              fontSize: 12, color: AgrouColors.textMuted)),
                      SizedBox(height: 4),
                      Text('✓ Plano Fazenda Pro Ativo (R\$ 89/mês)',
                          style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: AgrouColors.primary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AgrouColors.surfaceBorder),
            ),
            leading:
                const Icon(Icons.grid_view_rounded, color: AgrouColors.primary),
            title: const Text('Meus Anúncios & Métricas',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
            subtitle: Text(
                '$ativosCount ativos · $totalViews visitas · $totalWhatsapp cliques WhatsApp',
                style: const TextStyle(fontSize: 11.5)),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: onIrParaPainel,
          ),
          const SizedBox(height: 10),
          ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AgrouColors.surfaceBorder),
            ),
            leading: const Icon(Icons.add_circle_outline_rounded,
                color: AgrouColors.primary),
            title: const Text('Publicar Novo Lote ou Máquina',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
            subtitle: const Text('0% de comissão sobre a venda',
                style: TextStyle(fontSize: 11.5)),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: onIrParaAnunciar,
          ),
          const SizedBox(height: 10),
          ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AgrouColors.surfaceBorder),
            ),
            leading:
                const Icon(Icons.calculate_outlined, color: AgrouColors.primary),
            title: const Text('Calculadoras Agrícolas Gratuitas',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
            subtitle: const Text('Sementes, adubo e taxa de lotação (UA/ha)',
                style: TextStyle(fontSize: 11.5)),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => onFeedback(
                'Simulador Agrícola: 60 sacas/ha · Lotação sugerida 2,1 UA/ha.'),
          ),
        ],
      ),
    );
  }
}
