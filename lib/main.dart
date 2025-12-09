import 'package:flutter/material.dart';

void main() {
  runApp(const MenteLeveApp());
}

// ================================
// EAP 1.0 - APLICATIVO MENTE LEVE
// ================================
class MenteLeveApp extends StatelessWidget {
  const MenteLeveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mente Leve',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark, // SM-2025-003 - Modo Escuro
        useMaterial3: true,
      ),
      home: const TelaLogin(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ============================================
// EAP 1.3.1.1 - TELA DE CADASTRO E LOGIN
// ============================================
class TelaLogin extends StatelessWidget {
  const TelaLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mente Leve'),
        centerTitle: true,
        actions: [
          // SM-2025-003 - Toggle Modo Escuro
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              // Futuro: alternar entre modo claro/escuro
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.psychology_outlined,
              size: 100,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            const Text(
              'Sua saúde mental em primeiro lugar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            
            // Campo email
            TextField(
              decoration: InputDecoration(
                labelText: 'E-mail',
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 15),
            
            // Campo senha
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Senha',
                prefixIcon: const Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 25),
            
            // Botão Login
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ListaTarefas(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Entrar',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            
            TextButton(
              onPressed: () {},
              child: const Text('Não tem conta? Cadastre-se'),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// EAP 1.1.1.1 - TELA DE LISTAGEM DE TAREFAS
// RF02, RF03, RF06, RF07, SM-2025-001
// ============================================
class ListaTarefas extends StatefulWidget {
  const ListaTarefas({super.key});

  @override
  State<ListaTarefas> createState() => _ListaTarefasState();
}

class _ListaTarefasState extends State<ListaTarefas> {
  // RF01 - Lista de tarefas em memória (futuro: banco de dados)
  List<Map<String, dynamic>> _tarefas = [
    {
      'id': '1',
      'titulo': 'Estudar Gestão de Projetos',
      'descricao': 'Revisar EAP e critérios de aceitação',
      'data': '2025-09-10',
      'prioridade': 'Alta',
      'categoria': 'Estudos',
      'concluida': false,
      'etiquetas': ['faculdade', 'prova'], // SM-2025-001
    },
    {
      'id': '2',
      'titulo': 'Entregar Documento de Requisitos',
      'descricao': 'Documento para professor Fernando',
      'data': '2025-09-12',
      'prioridade': 'Média',
      'categoria': 'Trabalho',
      'concluida': true,
      'etiquetas': ['urgente'],
    },
    {
      'id': '3',
      'titulo': 'Reunião com Stakeholders',
      'descricao': 'Apresentação do progresso do projeto',
      'data': '2025-09-08',
      'prioridade': 'Alta',
      'categoria': 'Reunião',
      'concluida': false,
      'etiquetas': ['importante'],
    },
  ];

  String _filtroPrioridade = 'Todas';
  String _filtroCategoria = 'Todas';
  bool _modoEscuro = false;

  // RF02 - Ordenar por data
  List<Map<String, dynamic>> _getTarefasOrdenadas() {
    return List.from(_tarefas)
      ..sort((a, b) => a['data'].compareTo(b['data']));
  }

  // RF03 - Aplicar filtros
  List<Map<String, dynamic>> _getTarefasFiltradas() {
    return _getTarefasOrdenadas().where((tarefa) {
      final prioridadeMatch = _filtroPrioridade == 'Todas' || 
                             tarefa['prioridade'] == _filtroPrioridade;
      final categoriaMatch = _filtroCategoria == 'Todas' || 
                            tarefa['categoria'] == _filtroCategoria;
      return prioridadeMatch && categoriaMatch;
    }).toList();
  }

  // RF01 - Adicionar nova tarefa (EAP 1.1.1.2)
  void _adicionarTarefa(Map<String, dynamic> novaTarefa) {
    setState(() {
      _tarefas.add(novaTarefa);
    });
  }

  // RF05 - Editar tarefa existente
  void _editarTarefa(String id, Map<String, dynamic> tarefaEditada) {
    setState(() {
      final index = _tarefas.indexWhere((t) => t['id'] == id);
      if (index != -1) {
        _tarefas[index] = {..._tarefas[index], ...tarefaEditada};
      }
    });
  }

  // RF06 - Excluir tarefa (com confirmação)
  void _excluirTarefa(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Tarefa'),
        content: const Text('Tem certeza que deseja excluir esta tarefa?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _tarefas.removeWhere((t) => t['id'] == id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tarefa excluída com sucesso!')),
              );
            },
            child: const Text('Excluir', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // SM-2025-002 - Recuperação de tarefas excluídas (simulação)
  final List<Map<String, dynamic>> _lixeira = [];

  void _moverParaLixeira(String id) {
    final tarefa = _tarefas.firstWhere((t) => t['id'] == id);
    setState(() {
      _tarefas.removeWhere((t) => t['id'] == id);
      _lixeira.add(tarefa);
    });
  }

  // RF07 - Alternar conclusão
  void _alternarConclusao(String id) {
    setState(() {
      final index = _tarefas.indexWhere((t) => t['id'] == id);
      if (index != -1) {
        _tarefas[index]['concluida'] = !_tarefas[index]['concluida'];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tarefasFiltradas = _getTarefasFiltradas();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Tarefas'),
        centerTitle: true,
        actions: [
          // RF03 - Botão de filtros
          IconButton(
            onPressed: _mostrarDialogoFiltros,
            icon: const Icon(Icons.filter_list),
            tooltip: 'Filtrar tarefas',
          ),
          // SM-2025-003 - Toggle modo escuro
          IconButton(
            onPressed: () {
              setState(() {
                _modoEscuro = !_modoEscuro;
              });
            },
            icon: Icon(_modoEscuro ? Icons.light_mode : Icons.dark_mode),
            tooltip: _modoEscuro ? 'Modo claro' : 'Modo escuro',
          ),
        ],
      ),
      body: Column(
        children: [
          // Indicador de filtros ativos
          if (_filtroPrioridade != 'Todas' || _filtroCategoria != 'Todas')
            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.blue[50],
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 16),
                  const SizedBox(width: 5),
                  Text(
                    'Filtros: ${_filtroPrioridade != 'Todas' ? _filtroPrioridade : ''} ${_filtroCategoria != 'Todas' ? _filtroCategoria : ''}',
                    style: const TextStyle(fontSize: 14),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _limparFiltros,
                    child: const Text('Limpar'),
                  ),
                ],
              ),
            ),
          
          // Contador de tarefas
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                const Icon(Icons.task, size: 20),
                const SizedBox(width: 5),
                Text(
                  '${tarefasFiltradas.length} tarefa${tarefasFiltradas.length != 1 ? 's' : ''}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                if (_lixeira.isNotEmpty)
                  TextButton(
                    onPressed: _mostrarLixeira,
                    child: Text('Lixeira (${_lixeira.length})'),
                  ),
              ],
            ),
          ),
          
          // Lista de tarefas
          Expanded(
            child: tarefasFiltradas.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox_outlined, size: 60, color: Colors.grey),
                        SizedBox(height: 10),
                        Text(
                          'Nenhuma tarefa encontrada',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        Text(
                          'Tente ajustar os filtros ou adicione uma nova tarefa',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: tarefasFiltradas.length,
                    itemBuilder: (context, index) {
                      final tarefa = tarefasFiltradas[index];
                      return _buildItemTarefa(tarefa);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _mostrarDialogoCadastro(),
        child: const Icon(Icons.add),
        tooltip: 'Adicionar nova tarefa',
      ),
    );
  }

  Widget _buildItemTarefa(Map<String, dynamic> tarefa) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      elevation: 2,
      child: ListTile(
        leading: Icon(
          tarefa['concluida'] ? Icons.check_circle : Icons.radio_button_unchecked,
          color: tarefa['concluida'] ? Colors.green : _getCorPrioridade(tarefa['prioridade']),
        ),
        title: Text(
          tarefa['titulo'],
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: tarefa['concluida'] ? TextDecoration.lineThrough : null,
            color: tarefa['concluida'] ? Colors.grey[600] : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tarefa['descricao'],
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                _buildChipPrioridade(tarefa['prioridade']),
                const SizedBox(width: 5),
                _buildChipCategoria(tarefa['categoria']),
                if (tarefa['etiquetas'].isNotEmpty) ...[
                  const SizedBox(width: 5),
                  const Icon(Icons.label_outline, size: 14, color: Colors.grey),
                  Text(
                    ' ${tarefa['etiquetas'].join(', ')}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ],
            ),
            Text(
              'Vence: ${_formatarData(tarefa['data'])}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // RF07 - Concluir/Reabrir
            IconButton(
              onPressed: () => _alternarConclusao(tarefa['id']),
              icon: Icon(
                tarefa['concluida'] ? Icons.undo : Icons.check,
                color: tarefa['concluida'] ? Colors.grey : Colors.green,
              ),
              tooltip: tarefa['concluida'] ? 'Reabrir tarefa' : 'Concluir tarefa',
            ),
            // RF05 - Editar
            IconButton(
              onPressed: () => _mostrarDialogoEdicao(tarefa),
              icon: const Icon(Icons.edit, color: Colors.blue),
              tooltip: 'Editar tarefa',
            ),
            // RF06 - Excluir (para lixeira)
            IconButton(
              onPressed: () => _moverParaLixeira(tarefa['id']),
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              tooltip: 'Mover para lixeira',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChipPrioridade(String prioridade) {
    return Chip(
      label: Text(prioridade),
      backgroundColor: _getCorPrioridade(prioridade).withOpacity(0.1),
      labelStyle: TextStyle(
        color: _getCorPrioridade(prioridade),
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  Widget _buildChipCategoria(String categoria) {
    return Chip(
      label: Text(categoria),
      backgroundColor: Colors.grey[200],
      labelStyle: const TextStyle(fontSize: 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  Color _getCorPrioridade(String prioridade) {
    switch (prioridade) {
      case 'Alta': return Colors.red;
      case 'Média': return Colors.orange;
      case 'Baixa': return Colors.green;
      default: return Colors.grey;
    }
  }

  String _formatarData(String data) {
    // Formatação simples de data
    return data;
  }

  void _mostrarDialogoFiltros() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filtrar Tarefas'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Filtro por prioridade
            const Text('Prioridade:', style: TextStyle(fontWeight: FontWeight.bold)),
            DropdownButtonFormField<String>(
              value: _filtroPrioridade,
              items: ['Todas', 'Alta', 'Média', 'Baixa'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _filtroPrioridade = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            
            // Filtro por categoria
            const Text('Categoria:', style: TextStyle(fontWeight: FontWeight.bold)),
            DropdownButtonFormField<String>(
              value: _filtroCategoria,
              items: ['Todas', 'Estudos', 'Trabalho', 'Reunião', 'Pessoal'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _filtroCategoria = value!;
                });
              },
            ),
          ],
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

  void _limparFiltros() {
    setState(() {
      _filtroPrioridade = 'Todas';
      _filtroCategoria = 'Todas';
    });
  }

  void _mostrarLixeira() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Lixeira'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _lixeira.length,
            itemBuilder: (context, index) {
              final tarefa = _lixeira[index];
              return ListTile(
                title: Text(tarefa['titulo']),
                subtitle: Text('Excluída em: ${DateTime.now().toString()}'),
                trailing: IconButton(
                  icon: const Icon(Icons.restore, color: Colors.green),
                  onPressed: () {
                    setState(() {
                      _tarefas.add(tarefa);
                      _lixeira.removeAt(index);
                    });
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Tarefa restaurada!')),
                    );
                  },
                ),
              );
            },
          ),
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

  // ============================================
  // EAP 1.1.1.2 - TELA DE CADASTRO/EDIÇÃO DE TAREFA
  // RF01, RF05, SM-2025-001
  // ============================================
  void _mostrarDialogoCadastro() {
    final formKey = GlobalKey<FormState>();
    final tituloController = TextEditingController();
    final descricaoController = TextEditingController();
    final dataController = TextEditingController(text: _formatarData(DateTime.now().toString()));
    String prioridadeSelecionada = 'Média';
    String categoriaSelecionada = 'Estudos';
    final etiquetasController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nova Tarefa'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // RF01 - Título (obrigatório)
                TextFormField(
                  controller: tituloController,
                  decoration: const InputDecoration(
                    labelText: 'Título *',
                    hintText: 'Ex: Estudar para a prova',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'O título é obrigatório';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                
                // RF01 - Descrição
                TextFormField(
                  controller: descricaoController,
                  decoration: const InputDecoration(
                    labelText: 'Descrição',
                    hintText: 'Detalhes da tarefa...',
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 15),
                
                // RF01 - Data de vencimento
                TextFormField(
                  controller: dataController,
                  decoration: const InputDecoration(
                    labelText: 'Data de Vencimento',
                    hintText: 'AAAA-MM-DD',
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2024),
                      lastDate: DateTime(2026),
                    );
                    if (picked != null) {
                      dataController.text = "${picked.toLocal()}".split(' ')[0];
                    }
                  },
                ),
                const SizedBox(height: 15),
                
                // RF01 - Prioridade
                const Text('Prioridade:', style: TextStyle(fontWeight: FontWeight.bold)),
                DropdownButtonFormField<String>(
                  value: prioridadeSelecionada,
                  items: ['Alta', 'Média', 'Baixa'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    prioridadeSelecionada = value!;
                  },
                ),
                const SizedBox(height: 15),
                
                // RF01 - Categoria
                const Text('Categoria:', style: TextStyle(fontWeight: FontWeight.bold)),
                DropdownButtonFormField<String>(
                  value: categoriaSelecionada,
                  items: ['Estudos', 'Trabalho', 'Reunião', 'Pessoal', 'Saúde'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    categoriaSelecionada = value!;
                  },
                ),
                const SizedBox(height: 15),
                
                // SM-2025-001 - Etiquetas
                TextFormField(
                  controller: etiquetasController,
                  decoration: const InputDecoration(
                    labelText: 'Etiquetas (opcional)',
                    hintText: 'Ex: faculdade, urgente, importante',
                    suffixIcon: Icon(Icons.label),
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Separe as etiquetas por vírgula',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                final novaTarefa = {
                  'id': DateTime.now().millisecondsSinceEpoch.toString(),
                  'titulo': tituloController.text,
                  'descricao': descricaoController.text,
                  'data': dataController.text,
                  'prioridade': prioridadeSelecionada,
                  'categoria': categoriaSelecionada,
                  'concluida': false,
                  'etiquetas': etiquetasController.text
                      .split(',')
                      .map((e) => e.trim())
                      .where((e) => e.isNotEmpty)
                      .toList(),
                };
                
                _adicionarTarefa(novaTarefa);
                Navigator.pop(context);
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Tarefa "${tituloController.text}" adicionada!'),
                    action: SnackBarAction(
                      label: 'Desfazer',
                      onPressed: () {
                        setState(() {
                          _tarefas.removeLast();
                        });
                      },
                    ),
                  ),
                );
              }
            },
            child: const Text('Salvar Tarefa'),
          ),
        ],
      ),
    );
  }

  void _mostrarDialogoEdicao(Map<String, dynamic> tarefa) {
    final formKey = GlobalKey<FormState>();
    final tituloController = TextEditingController(text: tarefa['titulo']);
    final descricaoController = TextEditingController(text: tarefa['descricao']);
    final dataController = TextEditingController(text: tarefa['data']);
    String prioridadeSelecionada = tarefa['prioridade'];
    String categoriaSelecionada = tarefa['categoria'];
    final etiquetasController = TextEditingController(text: tarefa['etiquetas'].join(', '));

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar Tarefa'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: tituloController,
                  decoration: const InputDecoration(labelText: 'Título *'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'O título é obrigatório';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                
                TextFormField(
                  controller: descricaoController,
                  decoration: const InputDecoration(labelText: 'Descrição'),
                  maxLines: 3,
                ),
                const SizedBox(height: 15),
                
                TextFormField(
                  controller: dataController,
                  decoration: const InputDecoration(
                    labelText: 'Data',
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2024),
                      lastDate: DateTime(2026),
                    );
                    if (picked != null) {
                      dataController.text = "${picked.toLocal()}".split(' ')[0];
                    }
                  },
                ),
                const SizedBox(height: 15),
                
                const Text('Prioridade:'),
                DropdownButtonFormField<String>(
                  value: prioridadeSelecionada,
                  items: ['Alta', 'Média', 'Baixa'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    prioridadeSelecionada = value!;
                  },
                ),
                const SizedBox(height: 15),
                
                const Text('Categoria:'),
                DropdownButtonFormField<String>(
                  value: categoriaSelecionada,
                  items: ['Estudos', 'Trabalho', 'Reunião', 'Pessoal', 'Saúde'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    categoriaSelecionada = value!;
                  },
                ),
                const SizedBox(height: 15),
                
                TextFormField(
                  controller: etiquetasController,
                  decoration: const InputDecoration(labelText: 'Etiquetas'),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Separe por vírgula',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                final tarefaEditada = {
                  'titulo': tituloController.text,
                  'descricao': descricaoController.text,
                  'data': dataController.text,
                  'prioridade': prioridadeSelecionada,
                  'categoria': categoriaSelecionada,
                  'etiquetas': etiquetasController.text
                      .split(',')
                      .map((e) => e.trim())
                      .where((e) => e.isNotEmpty)
                      .toList(),
                };
                
                _editarTarefa(tarefa['id'], tarefaEditada);
                Navigator.pop(context);
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tarefa atualizada com sucesso!')),
                );
              }
            },
            child: const Text('Salvar Alterações'),
          ),
        ],
      ),
    );
  }
}