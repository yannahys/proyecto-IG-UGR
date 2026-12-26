# Registro de cambios (Changelog)
-Añadi el neuvo script del Jugador en res://scripts/jugador.gd, borrando el default y poneindo uno nuevo.

-Añadi el nodo hijo renombrad como Jugadorm con Y en 1.0 apra que no nazca a la altura del suelo sino encima de este. Luego el añadi el nodo de tipo CollisionShape3D con las configuraciones de Shape por defecto, despues le añadi el nodo de tipo Camera3D y tamnien le cambie el Y para que quede a la altura de los ojos del nuevo jugador, por último le añadi el nodo RayCast3D, dejando el target como x = 0, y = 0 y z = -4, viendose el nuevo arbol de escena asi:

 <img width="365" height="282" alt="image" src="https://github.com/user-attachments/assets/b5c5bc6d-9cc3-4406-b5ad-45375c45ee5a" />


-Ahora para crear el personaje controlado por el usuario voy a usar CharacterBody3D. Y la camara junto con el rayo seran hijos de este nodo ya que asi cuando camin o gire la cabeza todo se mueva junto.

-Al suelo le añadi un nuevo nodo detipo CollisionShape3D, a este le agregue en Shape un BoxShape3D y le cambie el tamaño para que calzara con el suelo creado anteriormente.

 <img width="1917" height="535" alt="image" src="https://github.com/user-attachments/assets/a7d1ab38-13a3-4664-b63f-927cf53315a6" />

-Añadimos un nuevo nodo (StaticBody3D) para crear el Suelo, a este le añadi el hijo (MeshInstance3D) y le añadi un nuevo PlaneMesh y le cambie el size. Ademas, le añadi en Material un nuevo StandardMaterial3D y en Albedo le puse un color verde, por mientras, ya que luego le añadire texturas.

 <img width="1908" height="556" alt="image" src="https://github.com/user-attachments/assets/c17d1ba1-25fa-4006-92c1-3d92a6d174f9" />

-Añadimos el DirectionalLight3D como nodo hijo del main, lo reenombro como "Sol" y le cambio su posicion. Ademas marco la opcion de shadow, para que tenga sombra.

 <img width="332" height="47" alt="image" src="https://github.com/user-attachments/assets/38c76b87-8ccc-4f4d-92e8-607335e06a6c" />

-Añadimos el nodo 3D de escena base y lo nombramos como "main", este va a ser el nodo raiz del proyecto. Lo guardo en la carpeta de escenas.

-añadimos botones para el movimiento WASD, toggle (como un interruptor) y E para interraciones.

 <img width="1503" height="593" alt="image" src="https://github.com/user-attachments/assets/a9c58dae-b5d7-470e-9b89-6f32c3b6c145" />

-Añadimos carpetas para tener orden de los scripts, modelos, etc.

 <img width="348" height="220" alt="image" src="https://github.com/user-attachments/assets/950a7bcf-7614-48ce-b0c0-37725af4a5cf" />

## [v0.1] - 2026-12-23
- Creación inicial del repositorio y configuración del proyecto en Godot.
