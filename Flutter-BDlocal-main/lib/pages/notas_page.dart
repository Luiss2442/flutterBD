import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../database/database_helper.dart';
import '../models/nota.dart';

class NotasPage extends StatefulWidget {
  const NotasPage({super.key});

  @override
  State<NotasPage> createState() => _NotasPageState();
}

class _NotasPageState extends State<NotasPage> {
  final _db = DatabaseHelper();
  List<Nota> _notas = [];
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() => _carregando = true);
    final lista = await _db.listarNotas();
    if (mounted) setState(() { _notas = lista; _carregando = false; });
  }

  String _formatarData(String iso) {
    try {
      final dt = DateTime.parse(iso);
      return '${dt.day.toString().padLeft(2, '0')}/'
          '${dt.month.toString().padLeft(2, '0')}/'
          '${dt.year}  '
          '${dt.hour.toString().padLeft(2, '0')}:'
          '${dt.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return iso;
    }
  }

  void _abrirEditor({Nota? nota}) {
    final tituloCtrl  = TextEditingController(text: nota?.titulo ?? '');
    final conteudoCtrl = TextEditingController(text: nota?.conteudo ?? '');
    String? imagemPath = nota?.imagemPath;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: Container(
            height: MediaQuery.of(ctx).size.height * 0.88,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40, height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        nota != null ? 'Editar Nota' : 'Nova Nota',
                        style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold,
                          color: Color(0xFF4A148C),
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Anexar imagem',
                      icon: Icon(
                        imagemPath != null
                            ? Icons.image
                            : Icons.add_photo_alternate_outlined,
                        color: const Color(0xFF7B1FA2),
                      ),
                      onPressed: () async {
                        final src = await showDialog<ImageSource>(
                          context: ctx,
                          builder: (d) => AlertDialog(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            title: const Text('Selecionar imagem'),
                            actions: [
                              TextButton.icon(
                                icon: const Icon(Icons.camera_alt),
                                label: const Text('Câmera'),
                                onPressed: () =>
                                    Navigator.pop(d, ImageSource.camera),
                              ),
                              TextButton.icon(
                                icon: const Icon(Icons.photo_library),
                                label: const Text('Galeria'),
                                onPressed: () =>
                                    Navigator.pop(d, ImageSource.gallery),
                              ),
                            ],
                          ),
                        );
                        if (src != null) {
                          final picked = await ImagePicker()
                              .pickImage(source: src, imageQuality: 80);
                          if (picked != null) {
                            setModal(() => imagemPath = picked.path);
                          }
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Título
                TextField(
                  controller: tituloCtrl,
                  decoration: InputDecoration(
                    labelText: 'Título',
                    prefixIcon: const Icon(Icons.title,
                        color: Color(0xFF7B1FA2)),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: Color(0xFF7B1FA2), width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Conteúdo
                Expanded(
                  child: TextField(
                    controller: conteudoCtrl,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      labelText: 'Escreva sua nota...',
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: Color(0xFF7B1FA2), width: 2),
                      ),
                    ),
                  ),
                ),
                // Preview imagem
                if (imagemPath != null) ...[
                  const SizedBox(height: 10),
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          File(imagemPath!),
                          height: 110,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 4, right: 4,
                        child: GestureDetector(
                          onTap: () => setModal(() => imagemPath = null),
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.black54,
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(4),
                            child: const Icon(Icons.close,
                                color: Colors.white, size: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7B1FA2),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () async {
                      final titulo  = tituloCtrl.text.trim();
                      final conteudo = conteudoCtrl.text.trim();
                      if (titulo.isEmpty || conteudo.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Preencha título e conteúdo!'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      if (nota != null) {
                        await _db.atualizarNota(Nota(
                          id: nota.id,
                          titulo: titulo,
                          conteudo: conteudo,
                          imagemPath: imagemPath,
                          dataCriacao: nota.dataCriacao,
                        ));
                      } else {
                        await _db.inserirNota(Nota(
                          titulo: titulo,
                          conteudo: conteudo,
                          imagemPath: imagemPath,
                          dataCriacao: DateTime.now().toIso8601String(),
                        ));
                      }
                      if (ctx.mounted) Navigator.pop(ctx);
                      _carregar();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(nota != null
                              ? 'Nota atualizada!' : 'Nota salva!'),
                          backgroundColor: const Color(0xFF6A1B9A),
                        ));
                      }
                    },
                    child: Text(
                      nota != null ? 'Salvar Alterações' : 'Salvar Nota',
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _deletar(Nota n) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Excluir Nota'),
        content: Text('Excluir "${n.titulo}"?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Excluir',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    if (ok == true) {
      await _db.deletarNota(n.id!);
      _carregar();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Nota excluída.'),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F0FF),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : _notas.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.note_outlined,
                          size: 80, color: Colors.grey[400]),
                      const SizedBox(height: 16),
                      Text('Nenhuma nota ainda',
                          style: TextStyle(
                              fontSize: 18, color: Colors.grey[600])),
                      const SizedBox(height: 8),
                      Text('Toque no + para criar',
                          style: TextStyle(color: Colors.grey[400])),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: _notas.length,
                  itemBuilder: (_, i) {
                    final n = _notas[i];
                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => _abrirEditor(nota: n),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [
                                const Icon(Icons.sticky_note_2_outlined,
                                    color: Color(0xFF7B1FA2), size: 20),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(n.titulo,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: Color(0xFF4A148C),
                                      )),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline,
                                      color: Colors.red, size: 20),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  onPressed: () => _deletar(n),
                                ),
                              ]),
                              const SizedBox(height: 8),
                              Text(n.conteudo,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      color: Colors.grey[700], height: 1.4)),
                              if (n.imagemPath != null) ...[
                                const SizedBox(height: 10),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    File(n.imagemPath!),
                                    height: 100,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      height: 60,
                                      color: Colors.grey[200],
                                      child: const Center(
                                          child: Icon(Icons.broken_image)),
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 8),
                              Row(children: [
                                Icon(Icons.access_time,
                                    size: 12, color: Colors.grey[400]),
                                const SizedBox(width: 4),
                                Text(_formatarData(n.dataCriacao),
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey[400])),
                                if (n.imagemPath != null) ...[
                                  const Spacer(),
                                  Icon(Icons.image_outlined,
                                      size: 14, color: Colors.grey[400]),
                                  const SizedBox(width: 2),
                                  Text('imagem',
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: Colors.grey[400])),
                                ],
                              ]),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirEditor,
        backgroundColor: const Color(0xFF7B1FA2),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.note_add_outlined),
        label: const Text('Nova Nota'),
      ),
    );
  }
}
