# Registro de cambios (Changelog)
-Creación del Fuego como nodo hijo de Hoguera y de tipo GPUParticles3D. Antes de nada, definimos dónde nacen las llamas, cuántas van a haber y cuánto van a durar:

Para esto ponemos Position: Y = 0.25 para que las partículas no nazcan del suelo o los troncos. 

Amount: 40 y Lifetime: 0.8: Ponemos una cantidad de definida de 40 para que Godot no cree ni destruya particlas infinitamente. El tiempo de vida en 0.8 segundos para que las llamas se vean densas y continuas sin sobrecargas la memoria.

Y en Emission Shape: Sphere (Radius: 0.25): La esfera que elegí es un tipo de emisor de "volumen" para que las particulas no nazcan todas en el mismo lugar y se vea mas realista.

<img width="335" height="347" alt="image" src="https://github.com/user-attachments/assets/083ad003-93ba-4d1f-abe1-47929e7b589a" />
<img width="346" height="266" alt="image" src="https://github.com/user-attachments/assets/67fe8567-90e5-421e-b289-738044e5dbf6" />


Quedando así:

<img width="310" height="337" alt="image" src="https://github.com/user-attachments/assets/62a90c0f-a427-48d6-9238-a506c97c8df4" />


--------------------------------------------------------------------------------------------------------------------------------------------------------
-Para la creación de la luz del fuego cree un nodo hijo de Hoguera de tipo OmniLight3D, llamado "LuzFuego". Con las siguientes configuraciones: En Light-> Color elegí un naranja cálido. En Light-> Energy = 3.0, en Omni->Range = 10.0 y marque enabled en Shadow. 

Elegi una OmniLight3D con un rango limitado de 10 para poder dar mas realismo, la Position: Y = 0.7 para evitar que los troncos creados bloquenla luz.

 <img width="342" height="831" alt="image" src="https://github.com/user-attachments/assets/b709d84f-06ef-4c3a-8b83-f48f52926eb2" />

--------------------------------------------------------------------------------------------------------------------------------------------------------

-Creacion de la fogata: añadi como hijo del Main el nodo de tipo StaticBody3D llamado Hoguera, ademas de un nodo hijo de tipo CollisionShape3D (Y en Shape un Nuevo CylinderShape3D con las configuraciones de Radius = 0.8 y Height = 1.0 para que el RayCast lo pueda detectar bien.

 <img width="340" height="272" alt="image" src="https://github.com/user-attachments/assets/4b8c4b43-95e0-4e9b-9f3b-9ec6e9e37b24" />

Para la creación de los troncos le añadi dos MeshInstance3D (llamados Tronco 1 y Tronco 2) con las configuracione de la imagen, en Material Override le añadi un Nuevo StandardMaterial3D con un Albedo color cafe para que parezca madera. Ademas en la posicion la deje en Y = 0.12  y la rotacion Z = 90 y Y = 25  para el primer tronco, pero para el Tronco2, la rotacion está en Y = -35, para que así los troncos queden cruzados.

 <img width="317" height="538" alt="image" src="https://github.com/user-attachments/assets/a5e5bc3d-d127-4067-8ab0-d5d66a138466" />
 <img width="348" height="522" alt="image" src="https://github.com/user-attachments/assets/898054b7-fddb-4b62-ad8e-4a4ef11ec93a" />


Quedando asi: 

 <img width="331" height="115" alt="image" src="https://github.com/user-attachments/assets/09248f75-8138-42a6-8827-a30f212536bb" />
 <img width="292" height="267" alt="image" src="https://github.com/user-attachments/assets/ee06f4d8-a576-4096-9244-6f1bde470102" />

--------------------------------------------------------------------------------------------------------------------------------------------------------
-Añadi el neuvo script del Jugador en res://scripts/jugador.gd, borrando el default.
 
--------------------------------------------------------------------------------------------------------------------------------------------------------
-Añadi el nodo hijo renombrado como Jugador con Y en 1.0 apra que no nazca a la altura del suelo sino encima de este. Luego el añadi el nodo de tipo CollisionShape3D con las configuraciones de Shape por defecto, despues le añadi el nodo de tipo Camera3D y tamnien le cambie el Y para que quede a la altura de los ojos del nuevo jugador, por último le añadi el nodo RayCast3D, dejando el target como x = 0, y = 0 y z = -4, viendose el nuevo arbol de escena asi:

 <img width="365" height="282" alt="image" src="https://github.com/user-attachments/assets/b5c5bc6d-9cc3-4406-b5ad-45375c45ee5a" />

 
--------------------------------------------------------------------------------------------------------------------------------------------------------
-Ahora para crear el personaje controlado por el usuario voy a usar CharacterBody3D. Y la camara junto con el rayo seran hijos de este nodo ya que asi cuando camin o gire la cabeza todo se mueva junto.
 
--------------------------------------------------------------------------------------------------------------------------------------------------------
-Al suelo le añadi un nuevo nodo detipo CollisionShape3D, a este le agregue en Shape un BoxShape3D y le cambie el tamaño para que calzara con el suelo creado anteriormente.

 <img width="1917" height="535" alt="image" src="https://github.com/user-attachments/assets/a7d1ab38-13a3-4664-b63f-927cf53315a6" />
 
--------------------------------------------------------------------------------------------------------------------------------------------------------
-Añadimos un nuevo nodo (StaticBody3D) para crear el Suelo, a este le añadi el hijo (MeshInstance3D) y le añadi un nuevo PlaneMesh y le cambie el size. Ademas, le añadi en Material un nuevo StandardMaterial3D y en Albedo le puse un color verde, por mientras, ya que luego le añadire texturas.

 <img width="1908" height="556" alt="image" src="https://github.com/user-attachments/assets/c17d1ba1-25fa-4006-92c1-3d92a6d174f9" />
 
--------------------------------------------------------------------------------------------------------------------------------------------------------
-Añadimos el DirectionalLight3D como nodo hijo del main, lo reenombro como "Sol" y le cambio su posicion. Ademas marco la opcion de shadow, para que tenga sombra.

 <img width="332" height="47" alt="image" src="https://github.com/user-attachments/assets/38c76b87-8ccc-4f4d-92e8-607335e06a6c" />
 
--------------------------------------------------------------------------------------------------------------------------------------------------------
-Añadimos el nodo 3D de escena base y lo nombramos como "main", este va a ser el nodo raiz del proyecto. Lo guardo en la carpeta de escenas.
 
--------------------------------------------------------------------------------------------------------------------------------------------------------
-añadimos botones para el movimiento WASD, toggle (como un interruptor) y E para interraciones.

 <img width="1503" height="593" alt="image" src="https://github.com/user-attachments/assets/a9c58dae-b5d7-470e-9b89-6f32c3b6c145" />
 
--------------------------------------------------------------------------------------------------------------------------------------------------------
-Añadimos carpetas para tener orden de los scripts, modelos, etc.

 <img width="348" height="220" alt="image" src="https://github.com/user-attachments/assets/950a7bcf-7614-48ce-b0c0-37725af4a5cf" />  
 
--------------------------------------------------------------------------------------------------------------------------------------------------------
- Creación inicial del repositorio y configuración del proyecto en Godot.
