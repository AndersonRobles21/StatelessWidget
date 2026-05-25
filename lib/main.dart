import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
     home: PantallaAsistencia());
  }
}

class PuntosClase extends StatefulWidget {
  const PuntosClase({super.key});

  @override
  State<PuntosClase> createState() => _PuntosClaseState();
}

class _PuntosClaseState extends State<PuntosClase> {
  int puntos = 0;
  void aumentar() {
    setState(() {
      puntos++;
    });
  }

  void decrementar() {
    setState(() {
      puntos--;
    });
  }

  void reiniciar() {
    setState(() {
      puntos = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contador de Puntos para la clase"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              '$puntos',
              style: TextStyle(
                color: Colors.red,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: aumentar, child: Text("Aumentar")),
                ElevatedButton(
                  onPressed: decrementar,
                  child: Text("Disminuir"),
                ),
                ElevatedButton(
                  onPressed: reiniciar,
                  child: Icon(Icons.refresh),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Motivacion extends StatefulWidget {
  const Motivacion({super.key});

  @override
  State<Motivacion> createState() => _MotivacionState();
}

class _MotivacionState extends State<Motivacion> {
  final List<String> mensajes = [
    "No te rindas… todavía puedes procrastinar mañana",
    "Échale ganas, que la pobreza no se derrota sola.",
    "Cada día es una nueva oportunidad para hacer cosas… o para dormir otra vez."

  
  ];

  void cambiarMensaje() {
    setState(() {
      mensajes.shuffle();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(mainAxisSize: MainAxisSize.max,
        children: [
          Text( mensajes[0], style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
          SizedBox(height: 20),
          ElevatedButton(onPressed: cambiarMensaje, child: Text("Cambiar mensaje")),
        ],
        ),
      ),
    );
  }
}
class Tarjeta extends StatefulWidget {
  const Tarjeta({super.key});

  @override
  State<Tarjeta> createState() => _TarjetaState();
}

class _TarjetaState extends State<Tarjeta> {
Color colortarjeta = Colors.blue;
String nombretarjeta = "Azul";


void cambiarrojo() {
  setState(() {
    colortarjeta = Colors.red;
    nombretarjeta = "Rojo";
  });
}
void cambiarverde(){
  setState(() {
    colortarjeta = Colors.green;
    nombretarjeta = "Verde";
  });
}
void cambiarazul(){
  setState(() {
    colortarjeta = Colors.blue;
    nombretarjeta = "Azul";
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tarjetas de color"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Container(
            height: 200,
            width: 1000,
            decoration: BoxDecoration(
              color: colortarjeta,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          SizedBox(height: 20,),
          Text(nombretarjeta, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: cambiarrojo, child: Text("Cambiar a Rojo")),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: cambiarverde, child: Text("Cambiar a Verde")),   
          SizedBox(height: 20,),
          ElevatedButton(onPressed: cambiarazul, child: Text("Cambiar a Azul")),

        ],
      ),
      )
    );
  }
}

class Explicaccion extends StatefulWidget {
  const Explicaccion({super.key});

  @override
  State<Explicaccion> createState() => _ExplicaccionState();
}

class _ExplicaccionState extends State<Explicaccion> {
bool visible = false;
void mostrar(){
  setState(() {
  visible = !visible;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        title: Text("Fkutter"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Icon(Icons.info, color: Colors.blue, size: 24),
            SizedBox(height: 20),
            if (visible)
              const Text(
                "Flutter es un framework creado por Google para desarrollar aplicaciones multiplataforma con una sola base de código.",
                style: TextStyle(fontSize: 20),
              ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: mostrar,
              child: Text(visible ? 'ocultar texto ' : 'mostrar texto'),
            ),
          ],
        ),
      ),
    );
  }
}

class Formulario extends StatefulWidget {
  const Formulario({super.key});

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController programaController = TextEditingController();
  final TextEditingController ciudadController= TextEditingController();
  String saludo = "";
  void mostrarSaludo() {
    setState(() {
String Hola= "Hola ($nombreController, te gusta $programaController y vives en $ciudadController?)";
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Nombre"), backgroundColor: Colors.blue),
      body: Column(
        children: [
          TextField(
            controller: nombreController,
            decoration: InputDecoration(
              labelText: "Escribe tu nombre",
              icon: Icon(Icons.person),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),

              ),

            ),

          ),
          TextField(
            controller: programaController,
            decoration: InputDecoration(
              labelText: "Escribe tu programa",
              icon: Icon(Icons.school),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          TextField(
            controller: ciudadController,
            decoration: InputDecoration(
              labelText: "Escribe tu ciudad",
              icon: Icon(Icons.location_city),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: mostrarSaludo,
            child: Text("Hola"),
          ),
          Text(saludo, style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}


class PantallaAsistencia extends StatefulWidget {
  const PantallaAsistencia({super.key});

  @override
  State<PantallaAsistencia> createState() => _PantallaAsistenciaState();
}

class _PantallaAsistenciaState extends State<PantallaAsistencia> {
  bool asistencia = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirmar Asistencia"),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CheckboxListTile(
              title: const Text("Confirmar asistencia"),
              value: asistencia,
              activeColor: Colors.red,
              onChanged: (bool? valor) {
                setState(() {
                  asistencia = valor!;
                });
              },
            ),

            const SizedBox(height: 20),

            Text(
              asistencia
                  ? "Asistencia confirmada"
                  : "Asistencia pendiente",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}