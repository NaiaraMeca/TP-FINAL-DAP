class Elemento {
  final String id;
  final String titulo;
  final String descripcion;
  final String imagen;
  final String creador;
  final int anio;

  const Elemento({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.imagen,
    required this.creador,
    required this.anio,
  });

  factory Elemento.fromMap(String id, Map<String, dynamic> data) {
    return Elemento(
      id: id,
      titulo: data['titulo'] as String? ?? '',
      descripcion: data['descripcion'] as String? ?? '',
      imagen: data['imagen'] as String? ?? '',
      creador: data['creador'] as String? ?? '',
      anio: (data['anio'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'titulo': titulo,
      'descripcion': descripcion,
      'imagen': imagen,
      'creador': creador,
      'anio': anio,
    };
  }
}