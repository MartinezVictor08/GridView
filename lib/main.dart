import 'package:flutter/material.dart';

void main() => runApp(const FirebaseGridApp());

class FirebaseGridApp extends StatelessWidget {
  const FirebaseGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smile Studio - Catálogo',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
      ),
      home: const PantallaGrid(),
    );
  }
}

class PantallaGrid extends StatelessWidget {
  const PantallaGrid({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista con los 14 servicios (7 filas x 2 columnas)
    // Se usan enlaces directos de imágenes de stock para facilitar la tarea
    final List<Map<String, String>> servicios = [
      {
        'titulo': 'Limpieza Ultrasónica', 
        'sub': 'Eliminación profunda de sarro', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/1.jfif'
      },
      {
        'titulo': 'Blanqueamiento Láser', 
        'sub': 'Sonrisa reluciente en una sesión', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/2.jfif'
      },
      {
        'titulo': 'Ortodoncia Invisible', 
        'sub': 'Alineación dental sin brackets', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/3.jfif'
      },
      {
        'titulo': 'Endodoncia Especializada', 
        'sub': 'Salvamos tu pieza dental', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/4.jfif'
      },
      {
        'titulo': 'Implante de Titanio', 
        'sub': 'Restauración permanente', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/5.jfif'
      },
      {
        'titulo': 'Cirugía de Cordales', 
        'sub': 'Extracción de muelas del juicio', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/6.jfif'
      },
      {
        'titulo': 'Resinas de Alta Estética', 
        'sub': 'Restauraciones imperceptibles', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/7.jfif'
      },
      {
        'titulo': 'Carillas de Porcelana', 
        'sub': 'Diseño de sonrisa perfecto', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/8.jfif'
      },
      {
        'titulo': 'Odontología Infantil', 
        'sub': 'Cuidado especial para niños', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/9.jfif'
      },
      {
        'titulo': 'Tratamiento de Encías', 
        'sub': 'Prevención de periodontitis', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/10.jfif'
      },
      {
        'titulo': 'Radiografía Panorámica', 
        'sub': 'Diagnóstico integral digital', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/11.jfif'
      },
      {
        'titulo': 'Guardas de Relajación', 
        'sub': 'Protección contra bruxismo', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/12.jfif'
      },
      {
        'titulo': 'Prótesis Dental Fija', 
        'sub': 'Puentes de alta resistencia', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/13.jfif'
      },
      {
        'titulo': 'Evaluación Preventiva', 
        'sub': 'Chequeo general preventivo', 
        'img': 'https://raw.githubusercontent.com/MartinezVictor08/fotos/refs/heads/main/14.jfif'
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Catálogo Dental Smile', 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        // Configuración de 2 columnas (CrossAxisCount)
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          mainAxisExtent: 300, // Altura ajustada para que quepan las 3 filas inferiores
        ),
        itemCount: servicios.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen desde el enlace directo de la lista
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      servicios[index]['img']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) => 
                        const Center(child: Icon(Icons.broken_image, color: Colors.grey, size: 40)),
                    ),
                  ),
                ),
                
                // Las 3 filas inferiores requeridas
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Fila 1: Título de dentista
                      Text(
                        servicios[index]['titulo']!,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      // Fila 2: Subtítulo
                      Text(
                        servicios[index]['sub']!,
                        style: TextStyle(color: Colors.grey[600], fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      // Fila 3: Estrellitas (Rating)
                      const Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 14),
                          Icon(Icons.star, color: Colors.amber, size: 14),
                          Icon(Icons.star, color: Colors.amber, size: 14),
                          Icon(Icons.star, color: Colors.amber, size: 14),
                          Icon(Icons.star, color: Colors.amber, size: 14),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}