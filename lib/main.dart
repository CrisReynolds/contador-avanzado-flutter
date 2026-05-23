import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: ContadorScreen(),
));

class ContadorScreen extends StatefulWidget{
  const ContadorScreen({super.key});
  @override
  State<ContadorScreen> createState() => _ContadorScreenState();
}

class _ContadorScreenState extends State<ContadorScreen> {
  int _contador = 0;
  int _paso = 1;
  final List<String> _historial = [];
  static const int _max = 100;
  static const int _min = -100;

  //El color cambia segun el valor del contador
  Color _getColor(){
    if (_contador>50) return const Color (0xFF06D6A0); //verde
    if (_contador>0) return Colors.deepPurple; ///morado
    if (_contador ==0) return const Color(0xFF4CC9F0); //azul claro
    if (_contador <-50) return const Color(0xFFEF476F); //rojo
    return const Color(0xFFFFD166); //ambar
  }

  void _cambiar(int delta){
    final nuevo = _contador + delta;
    if(nuevo > _max || nuevo < _min) return;
    setState(() {
      _historial.add('$_contador -> $nuevo (${delta > 0 ? "+" : ""}$delta)');
      if(_historial.length >5) _historial.removeAt(0); // max 5 cambios en el historial
      _contador = nuevo;
    });
  }

  void _reiniciar() {
    setState(() {
      _contador = 0;
      _historial.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    return Scaffold(
      backgroundColor: const Color(0xFF0C0C14),
      appBar: AppBar(
        backgroundColor: const Color(0xFF13131F),
        title: const Text('Contador Avanzado', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true, elevation: 0,
        actions: [
          IconButton(onPressed: _reiniciar, icon: const Icon(Icons.refresh, color: Colors.white54,))
        ],
      ),
      
      body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
              children: [
                // DISPLAY PRINCIPAL
              AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(24),
                    border:  Border.all(color: color.withValues(alpha: 0.3)),
                ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedDefaultTextStyle(
                      child: Text(_contador.toString()),
                      style: TextStyle(fontSize: 80, fontWeight:  FontWeight.bold, color: color),
                      duration: const Duration(milliseconds: 300),
                  ),
                  Text('Rango: $_min ... $_max',
                    style: const TextStyle(fontSize: 12, color: Colors.white30),
                  ),
                ],
              ),
            ),
                const SizedBox(height: 24),

                //SELECTOR DE PASO
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Paso: ', style: TextStyle(color: Colors.white30)),
                    ...[1,5,10,25].map((p) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        label: Text('$p'),
                        selected: _paso == p,
                        onSelected: (_) => setState(() => _paso = p),
                        selectedColor: color,
                        labelStyle: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                    backgroundColor: const Color (0xFF1A1A2A),
                      ),
                    )),
                  ],
                ),
                const SizedBox(height: 24),
                //BOTONES
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildBtn('-',() => _cambiar(-_paso), const Color(0xFFEF476F)), //BOTON RESTAR
                    _buildBtn('+',() => _cambiar(_paso), const Color(0xFF06D6A0)), // BOTON SUMAR
                  ],
                ),
                const SizedBox(height: 24),
                //HISTORIAL
                if(_historial.isNotEmpty) ...[
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Ultimos cambios',
                      style: TextStyle(color: Colors.white24, fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ..._historial.reversed.map((h) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A2A),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(h, style: const TextStyle(
                          color: Colors.white70, fontSize: 12, fontFamily: "monospace"
                        )),
                      ),
                  ),
                  ),
                ]
            ],
          ),
      ),
    );
  }

  Widget _buildBtn(String label, VoidCallback onTap, Color color ){
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140, height: 64,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Center(child: Text(label,
          style: TextStyle( fontSize: 36, fontWeight: FontWeight.bold, color: color)
        )),
      ),
    );
  }
}