:::bilgi Lo que aprenderás
- Qué papel tienen los módulos disciplinares de matemáticas en el EXANI-II y por qué van más allá de Pensamiento matemático
- Álgebra avanzada: exponentes racionales, logaritmos, ecuaciones exponenciales y logarítmicas, discriminante y relaciones de Vieta
- Funciones: dominio, composición, inversa y modelos de crecimiento y decaimiento exponencial
- Geometría analítica: distancia, punto medio, rectas paralelas y perpendiculares, circunferencia, parábola, elipse e hipérbola
- Trigonometría: radianes, signos por cuadrante, identidades, ecuaciones trigonométricas, leyes de senos y cosenos
- Cálculo diferencial e integral básico: límites, reglas de derivación, recta tangente, optimización, integrales y áreas
- Probabilidad y estadística: condicional, árboles, binomial, conteo con restricciones, puntaje z y correlación
:::

Esta lección es para quien presentará el EXANI-II con módulos disciplinares de matemáticas (ingeniería, ciencias exactas, económico-administrativas o salud): contenidos de bachillerato que el área general de Pensamiento matemático solo toca de forma superficial.

## 1. Los módulos de matemáticas en el EXANI-II

El EXANI-II tiene una parte común de admisión (Pensamiento matemático, Comprensión lectora y Redacción indirecta, y en muchas aplicaciones Inglés como diagnóstico) y una parte de **módulos disciplinares** que cada institución selecciona de acuerdo con la carrera. Los nombres y el número de módulos, su cantidad de reactivos y su duración se publican en la guía para el sustentante del CENEVAL de cada año y pueden cambiar entre ediciones; por eso, antes de estudiar, revisa en la convocatoria de tu universidad qué módulos te tocan.

Para las carreras con fuerte carga matemática, los contenidos coinciden con los programas de bachillerato: álgebra (incluidos logaritmos), funciones, geometría analítica, trigonometría, cálculo diferencial e integral, y probabilidad y estadística. Los reactivos son de opción múltiple con una sola respuesta correcta y piden un procedimiento (resolver, derivar, integrar), reconocer un concepto (qué cónica es, qué significa un coeficiente) o modelar una situación (optimizar, calcular una probabilidad).

En esta app cada pregunta tiene cinco opciones; los distractores reproducen errores frecuentes.

Consejo para el examen: los módulos disciplinares no se resuelven "a ojo"; lleva un procedimiento ordenado en tu hoja de trabajo y verifica sustituyendo cuando sea posible.

## 2. Álgebra avanzada

### Exponentes racionales y negativos

Las leyes de los exponentes se extienden a exponentes fraccionarios y negativos: a^(m/n) = (ⁿ√a)^m y a^(−n) = 1/a^n. Así, 8^(2/3) = (∛8)^2 = 4 y 25^(−1/2) = 1/5. Calcula primero la raíz y después la potencia; un exponente negativo solo indica el recíproco.

### Logaritmos

El logaritmo responde a la pregunta "¿a qué exponente debo elevar la base?": log_b N = x significa b^x = N, con b > 0, b ≠ 1 y N > 0. Sus propiedades son el espejo de las leyes de los exponentes:

- log_b (MN) = log_b M + log_b N
- log_b (M/N) = log_b M − log_b N
- log_b M^n = n·log_b M
- Cambio de base: log_b N = log N / log b
- log_b 1 = 0 y log_b b = 1

Una consecuencia útil: si conoces log 2 y log 3 puedes calcular log 4, log 6, log 12, log 18 o log 1.5 sin calculadora. Lo que no existe es una regla para log (M + N): el logaritmo de una suma no se separa.

### Ecuaciones exponenciales y logarítmicas

Para una ecuación exponencial se intenta escribir ambos lados con la misma base y se igualan exponentes; si no es posible, se aplican logaritmos. Para una ecuación logarítmica se juntan los logaritmos en uno solo, se pasa a forma exponencial y, al final, **se verifica el dominio**: toda solución que haga negativo o cero un argumento se descarta.

:::ornek Ejemplo 1 — Ecuación logarítmica con solución extraña
¿Cuál es el conjunto solución de log₃ (x + 1) + log₃ (x − 1) = 1?
A) {−2, 2}
B) {2}
C) {−2}
D) {4}
E) {√2}
---
Por la propiedad del producto, log₃ [(x + 1)(x − 1)] = 1, es decir, x^2 − 1 = 3^1 = 3, y x^2 = 4, de modo que x = 2 o x = −2. Ahora se revisa el dominio: x − 1 debe ser positivo, así que x > 1. El −2 se descarta y queda {2}. La opción A es la trampa de no verificar; la D toma x^2 = 4 como si fuera x = 4, y la E iguala x^2 − 1 a 1 en lugar de a 3. Respuesta: B.
:::

### Ecuación cuadrática: discriminante y Vieta

Para ax^2 + bx + c = 0, la fórmula general es x = [−b ± √(b^2 − 4ac)]/(2a). El **discriminante** Δ = b^2 − 4ac decide sin resolver cuántas raíces reales hay: dos si Δ > 0, una doble si Δ = 0 y ninguna si Δ < 0. Las **relaciones de Vieta** dan la suma (−b/a) y el producto (c/a) de las raíces, muy útiles en reactivos con parámetros.

:::ornek Ejemplo 2 — Parámetro y raíz doble
¿Para qué valores de k la ecuación x^2 + kx + 9 = 0 tiene una raíz real doble?
A) k = 36
B) Solo k = 6
C) k = 3 o k = −3
D) k = 6 o k = −6
E) Ningún valor de k
---
Raíz doble significa Δ = 0: k^2 − 4·1·9 = 0, de donde k^2 = 36 y k = ±6. Con k = 6 la ecuación es (x + 3)^2 = 0 y con k = −6 es (x − 3)^2 = 0. La opción B olvida la raíz negativa de k^2 = 36; la C toma la raíz de 9 en lugar de la de 36, y la A olvida sacar la raíz. Respuesta: D.
:::

### Expresiones racionales

Para simplificar una fracción algebraica se factorizan numerador y denominador (diferencia de cuadrados, trinomios, suma o diferencia de cubos) y se cancelan **factores** comunes, nunca términos sumados. Los valores que anulan el denominador original siguen excluidos aunque el factor se cancele.

:::dikkat Errores clásicos de álgebra
- log (M + N) no es log M + log N.
- (a + b)^2 no es a^2 + b^2: falta el término 2ab.
- En (x + 3)/(x + 5) no se puede "cancelar la x".
- Al resolver una ecuación logarítmica o con radicales, las soluciones obtenidas deben comprobarse en la ecuación original.
:::

Consejo para el examen: en las ecuaciones con logaritmos o raíces, antes de marcar la respuesta sustituye cada candidato en la ecuación original; la opción que incluye una solución extraña es el distractor favorito.

## 3. Funciones

### Dominio y rango

El dominio es el conjunto de valores de x para los que la regla tiene sentido en los reales. Hay tres restricciones que se combinan: los denominadores no pueden valer cero; los radicandos de raíces de índice par deben ser mayores o iguales a cero; los argumentos de los logaritmos deben ser estrictamente positivos. El rango es el conjunto de valores que toma la función; en una cuadrática se obtiene a partir del vértice y en una exponencial b^x es siempre positivo.

### Composición e inversa

La composición (f ∘ g)(x) = f(g(x)) aplica primero g y después f. En general f ∘ g ≠ g ∘ f. La función inversa f⁻¹ deshace lo que hace f: f(f⁻¹(x)) = x. Solo existe si f es uno a uno (cada salida proviene de una sola entrada). Para calcularla: se escribe y = f(x), se intercambian x e y y se despeja y. Las gráficas de f y f⁻¹ son simétricas respecto de la recta y = x, y la exponencial y el logaritmo de la misma base son inversas entre sí.

:::ornek Ejemplo 3 — Inversa de una exponencial
Si f(x) = 3^(x − 1), ¿cuánto vale f⁻¹(27)?
A) 26
B) 3
C) 4
D) 1/27
E) 2
---
Se puede calcular la inversa: y = 3^(x−1) → x = 3^(y−1) → y − 1 = log₃ x → f⁻¹(x) = 1 + log₃ x. Entonces f⁻¹(27) = 1 + 3 = 4. Más rápido: f⁻¹(27) es el valor de x tal que 3^(x−1) = 27 = 3^3, o sea x − 1 = 3 y x = 4. La opción B olvida sumar 1; la D confunde inversa con recíproco. Respuesta: C.
:::

### Modelos exponenciales

El crecimiento (o decaimiento) en el que la cantidad se multiplica por el mismo factor en intervalos iguales se modela con N(t) = N₀·b^(t/T), donde T es el tiempo en que la cantidad se multiplica por b. Con b = 2 es tiempo de duplicación; con b = 1/2, **vida media**; con porcentaje fijo, N₀(1 + r)^t.

:::ornek Ejemplo 4 — Vida media de un fármaco
Un paciente recibe una dosis de 400 mg de un medicamento cuya vida media en el organismo es de 6 horas. ¿Qué cantidad queda después de 18 horas?
A) 200 mg
B) 100 mg
C) 133 mg
D) 25 mg
E) 50 mg
---
En 18 horas caben 18/6 = 3 vidas medias, así que la cantidad se divide entre 2 tres veces: 400 → 200 → 100 → 50 mg. Con el modelo: 400·(1/2)^3 = 50. La opción C divide 400 entre 3 como si el decaimiento fuera lineal; la B corresponde a 12 horas y la D a 24 horas. Respuesta: E.
:::

Consejo para el examen: si un problema dice "se duplica", "se reduce a la mitad" o "crece un porcentaje fijo cada año", el modelo es exponencial; si dice "aumenta la misma cantidad cada año", es lineal.

## 4. Geometría analítica

### La recta

Entre dos puntos (x₁, y₁) y (x₂, y₂): distancia d = √[(x₂ − x₁)^2 + (y₂ − y₁)^2], punto medio ((x₁ + x₂)/2, (y₁ + y₂)/2) y pendiente m = (y₂ − y₁)/(x₂ − x₁). La ecuación punto-pendiente es y − y₁ = m(x − x₁); la forma general Ax + By + C = 0 tiene pendiente −A/B. Dos rectas son paralelas si tienen la misma pendiente y perpendiculares si m₁·m₂ = −1. La **mediatriz** de un segmento es la recta perpendicular que pasa por su punto medio; todos sus puntos equidistan de los extremos.

:::ornek Ejemplo 5 — Mediatriz de un segmento
¿Cuál es la ecuación de la mediatriz del segmento con extremos A(1, 2) y B(5, −6)?
A) x − 2y − 7 = 0
B) 2x + y − 4 = 0
C) x + 2y + 1 = 0
D) x − 2y + 7 = 0
E) 2x − y − 8 = 0
---
Punto medio: ((1 + 5)/2, (2 − 6)/2) = (3, −2). Pendiente de AB: (−6 − 2)/(5 − 1) = −2, así que la perpendicular tiene pendiente 1/2. Ecuación: y + 2 = (1/2)(x − 3), que multiplicada por 2 da 2y + 4 = x − 3, es decir, x − 2y − 7 = 0. Comprobación: 3 − 2(−2) − 7 = 0. La opción B es la recta AB misma, que pasa por el punto medio con pendiente −2; la D no pasa por (3, −2). Respuesta: A.
:::

### Circunferencia

Con centro (h, k) y radio r: (x − h)^2 + (y − k)^2 = r^2. Al desarrollar se obtiene la forma general x^2 + y^2 + Dx + Ey + F = 0, con centro (−D/2, −E/2). Para pasar de la forma general a la ordinaria se **completan cuadrados**, sumando a ambos lados el cuadrado de la mitad de cada coeficiente lineal.

### Parábola, elipse e hipérbola

| Cónica | Ecuación ordinaria (centro o vértice en el origen) | Elementos clave |
|---|---|---|
| Parábola vertical | x^2 = 4py | Foco (0, p), directriz y = −p |
| Parábola horizontal | y^2 = 4px | Foco (p, 0), directriz x = −p |
| Elipse horizontal | x^2/a^2 + y^2/b^2 = 1, a > b | c^2 = a^2 − b^2, focos (±c, 0) |
| Hipérbola horizontal | x^2/a^2 − y^2/b^2 = 1 | c^2 = a^2 + b^2, asíntotas y = ±(b/a)x |

La excentricidad e = c/a mide qué tan "alargada" es la cónica: en la circunferencia e = 0, en la elipse 0 < e < 1, en la parábola e = 1 y en la hipérbola e > 1. Si el vértice o el centro está en (h, k), se sustituye x por x − h e y por y − k. Para reconocer la cónica en la forma general Ax^2 + Cy^2 + Dx + Ey + F = 0 basta mirar A y C: iguales, circunferencia; mismo signo y distintos, elipse; signos opuestos, hipérbola; uno de ellos cero, parábola.

:::ornek Ejemplo 6 — Parábola trasladada
¿Cuál es el foco de la parábola y^2 − 4y − 8x + 28 = 0?
A) (3, 2)
B) (5, 2)
C) (1, 2)
D) (3, 4)
E) (2, 5)
---
Se completa el cuadrado en y: y^2 − 4y + 4 = 8x − 28 + 4, es decir, (y − 2)^2 = 8(x − 3). Es una parábola horizontal con vértice (3, 2) y 4p = 8, así que p = 2 y abre hacia la derecha. El foco está p unidades a la derecha del vértice: (5, 2); la directriz es x = 1. La opción A es el vértice, la C un punto de la directriz y la E intercambia coordenadas. Respuesta: B.
:::

:::dikkat Signos del centro y del vértice
En (x − h)^2 + (y − k)^2 = r^2 el centro es (h, k): si la ecuación dice (x + 3)^2, la abscisa del centro es −3. El mismo cuidado aplica al vértice de una parábola y al centro de una elipse o hipérbola. Y no confundas r con r^2: si el lado derecho vale 49, el radio es 7.
:::

Consejo para el examen: en cónicas, completa cuadrados aunque parezca lento; con la forma ordinaria a la vista, centro, radio, focos y vértices se leen sin errores de signo.

## 5. Trigonometría

### Radianes y círculo unitario

Un radián es el ángulo cuyo arco mide lo mismo que el radio; π rad = 180°. Para convertir: grados → radianes multiplicando por π/180, y radianes → grados multiplicando por 180/π. En el círculo unitario, el punto asociado a un ángulo θ es (cos θ, sen θ). De ahí los signos: en el primer cuadrante todas las razones son positivas; en el segundo solo el seno; en el tercero solo la tangente; en el cuarto solo el coseno. El **ángulo de referencia** (el ángulo agudo con el eje x) da el valor absoluto.

| Ángulo | sen | cos | tan |
|---|---|---|---|
| 0° | 0 | 1 | 0 |
| 30° = π/6 | 1/2 | √3/2 | √3/3 |
| 45° = π/4 | √2/2 | √2/2 | 1 |
| 60° = π/3 | √3/2 | 1/2 | √3 |
| 90° = π/2 | 1 | 0 | no definida |

### Identidades y ecuaciones

Las identidades fundamentales son sen^2 x + cos^2 x = 1, tan x = sen x/cos x, y las recíprocas sec x = 1/cos x, csc x = 1/sen x, cot x = 1/tan x. De la pitagórica salen 1 + tan^2 x = sec^2 x y 1 + cot^2 x = csc^2 x; para simplificar, escribe todo en senos y cosenos.

En una ecuación trigonométrica, una vez despejada la razón, se buscan **todas** las soluciones del intervalo pedido usando los signos de los cuadrantes. Por ejemplo, cos x = −1/2 en [0°, 360°) tiene dos soluciones: 120° y 240°.

### Leyes de senos y cosenos

Para triángulos que no son rectángulos: ley de senos, a/sen A = b/sen B = c/sen C (útil cuando conoces dos ángulos y un lado, o dos lados y un ángulo opuesto a uno de ellos); ley de cosenos, c^2 = a^2 + b^2 − 2ab·cos C (útil con dos lados y el ángulo comprendido, o con los tres lados). El área de un triángulo con dos lados y el ángulo comprendido es (1/2)ab·sen C.

:::ornek Ejemplo 7 — Ángulo obtuso por ley de cosenos
Los lados de un triángulo miden 7 cm, 8 cm y 13 cm. ¿Cuánto mide su ángulo mayor?
A) 135°
B) 60°
C) 150°
D) 90°
E) 120°
---
El ángulo mayor se opone al lado mayor (13 cm). Por la ley de cosenos, cos C = (7^2 + 8^2 − 13^2)/(2·7·8) = (49 + 64 − 169)/112 = −56/112 = −1/2. El ángulo entre 0° y 180° cuyo coseno es −1/2 es 120°. La opción B olvida el signo negativo; la D supone un triángulo rectángulo, pero 49 + 64 ≠ 169. Respuesta: E.
:::

Consejo para el examen: antes de usar la calculadora, decide el cuadrante; el signo correcto elimina de inmediato la mitad de las opciones.

## 6. Límites y derivadas

### Límites

El límite describe a qué valor se acerca f(x) cuando x se acerca a un número. Si al sustituir se obtiene un número, ese es el límite (funciones continuas). Si se obtiene 0/0, se factoriza, se racionaliza o se simplifica y se vuelve a sustituir. Para límites al infinito de cocientes de polinomios: si el grado del numerador es menor, el límite es 0; si son iguales, es el cociente de coeficientes principales; si el del numerador es mayor, el cociente crece sin límite.

### Reglas de derivación

La derivada f′(x) = lim (h → 0) [f(x + h) − f(x)]/h es la pendiente de la recta tangente y la razón de cambio instantánea. Reglas que debes dominar:

- Constante: (c)′ = 0; potencia: (x^n)′ = n·x^(n−1)
- Suma: (u + v)′ = u′ + v′
- Producto: (uv)′ = u′v + uv′
- Cociente: (u/v)′ = (u′v − uv′)/v^2
- Cadena: [f(g(x))]′ = f′(g(x))·g′(x)
- Exponencial y logaritmo: (e^x)′ = e^x, (ln x)′ = 1/x
- Trigonométricas: (sen x)′ = cos x, (cos x)′ = −sen x

:::ornek Ejemplo 8 — Regla del cociente
Si f(x) = (2x + 3)/(x − 1), ¿cuánto vale f′(2)?
A) 2
B) 5
C) −5
D) 7
E) −1
---
Con u = 2x + 3 (u′ = 2) y v = x − 1 (v′ = 1): f′(x) = [2(x − 1) − (2x + 3)·1]/(x − 1)^2 = (2x − 2 − 2x − 3)/(x − 1)^2 = −5/(x − 1)^2. En x = 2: −5/1 = −5. La opción B invierte el orden de la resta del numerador (uv′ − u′v); la D es f(2) = 7/1, el valor de la función, y la A es el cociente de las derivadas, 2/1, que no es la derivada del cociente. Respuesta: C.
:::

### La derivada como razón de cambio

En física, si s(t) es la posición, v(t) = s′(t) es la velocidad y a(t) = v′(t) la aceleración. En economía, C′(x) es el **costo marginal**. La recta tangente en x = a es y − f(a) = f′(a)(x − a).

:::dikkat Derivada del producto y de la composición
(uv)′ no es u′·v′ y [f(g(x))]′ no es f′(g′(x)). Cuando veas un paréntesis elevado a una potencia, una raíz de una expresión o una exponencial con exponente compuesto, piensa en la regla de la cadena y multiplica por la derivada de lo de adentro.
:::

Consejo para el examen: si una opción coincide con f(a) y otra con f′(a), lee de nuevo qué se pide: "valor", "pendiente", "razón de cambio" o "velocidad" no son lo mismo.

## 7. Aplicaciones de la derivada e integrales

### Máximos, mínimos y optimización

En un punto crítico la derivada vale cero (o no existe). Si f′ cambia de positiva a negativa, hay un máximo local; si cambia de negativa a positiva, un mínimo. Con la segunda derivada: f″(a) < 0 indica máximo, f″(a) > 0 mínimo. En problemas de optimización: (1) dibuja y nombra variables; (2) escribe la función objetivo; (3) usa la restricción para dejarla en una sola variable; (4) deriva, iguala a cero y resuelve; (5) verifica que el valor tiene sentido físico (longitudes positivas, dentro del intervalo).

:::ornek Ejemplo 9 — Caja de volumen máximo
De una lámina cuadrada de 12 cm de lado se recortan cuadrados iguales de lado x en las esquinas y se doblan los bordes para formar una caja sin tapa. ¿Cuál es el volumen máximo de la caja?
A) 100 cm³
B) 144 cm³
C) 108 cm³
D) 128 cm³
E) 216 cm³
---
La base mide (12 − 2x) por lado y la altura es x: V(x) = x(12 − 2x)^2, con 0 < x < 6. Al derivar: V′(x) = (12 − 2x)^2 − 4x(12 − 2x) = (12 − 2x)(12 − 6x). Se anula en x = 6 (caja sin base, se descarta) y en x = 2. Entonces V(2) = 2·8^2 = 128 cm³. La opción C corresponde a x = 3 (3·36 = 108) y la A a x = 1 (1·100 = 100): valores posibles, pero no máximos. La E es el volumen de un cubo de 6 cm, que no se puede formar con esa lámina. Respuesta: D.
:::

### Integrales

La integral indefinida ∫f(x) dx es la familia de antiderivadas F(x) + C. Reglas básicas: ∫x^n dx = x^(n+1)/(n + 1) + C (n ≠ −1), ∫(1/x) dx = ln ∣x∣ + C, ∫e^x dx = e^x + C, ∫cos x dx = sen x + C, ∫sen x dx = −cos x + C. La integral definida ∫ de a a b de f(x) dx = F(b) − F(a) da el área bajo la curva cuando f ≥ 0. El área entre dos curvas es la integral de (superior − inferior) entre los puntos de corte.

:::ornek Ejemplo 10 — Integral definida
¿Cuál es el valor de la integral de (x^2 − 2x + 2) entre x = 1 y x = 3?
A) 6
B) 14/3
C) 4/3
D) 5
E) 26/3
---
Una antiderivada es F(x) = x^3/3 − x^2 + 2x. F(3) = 9 − 9 + 6 = 6 y F(1) = 1/3 − 1 + 2 = 4/3. El resultado es 6 − 4/3 = 14/3. La opción A es solo F(3), olvidando restar F(1); la C es solo F(1). Como el integrando es siempre positivo (su discriminante es negativo), el resultado también es el área bajo la curva. Respuesta: B.
:::

Consejo para el examen: verifica cualquier antiderivada derivándola; en diez segundos descartas las opciones que olvidaron dividir entre el nuevo exponente.

## 8. Probabilidad y estadística avanzada

### Probabilidad condicional y árboles

P(A ∣ B) = P(A ∩ B)/P(B) es la probabilidad de A sabiendo que ocurrió B. De aquí, P(A ∩ B) = P(B)·P(A ∣ B), que es lo que se hace al multiplicar a lo largo de una rama de un diagrama de árbol. La **probabilidad total** suma las ramas que llevan al mismo resultado, y el **teorema de Bayes** invierte la condición: P(B ∣ A) = P(B)·P(A ∣ B)/P(A). A y B son independientes si P(A ∩ B) = P(A)·P(B); son mutuamente excluyentes si no pueden ocurrir juntos, P(A ∩ B) = 0.

:::ornek Ejemplo 11 — Árbol y probabilidad inversa
En una convocatoria, el 60% de los aspirantes viene de bachilleratos públicos y el 40% de privados. Aprueba el 40% de los primeros y el 55% de los segundos. Si un aspirante aprobó, ¿cuál es la probabilidad de que venga de un bachillerato público?
A) 12/23
B) 0.40
C) 0.24
D) 0.60
E) 0.46
---
Rama pública y aprobado: 0.6·0.4 = 0.24. Rama privada y aprobado: 0.4·0.55 = 0.22. Probabilidad total de aprobar: 0.24 + 0.22 = 0.46. Por Bayes: P(público ∣ aprobó) = 0.24/0.46 = 12/23 ≈ 0.52. La opción B es P(aprobó ∣ público), la condición invertida; la C es la intersección y la E la probabilidad total, ambas pasos intermedios. Respuesta: A.
:::

### Conteo y binomial

Permutaciones (importa el orden): P(n, r) = n!/(n − r)!. Combinaciones (no importa): C(n, r) = n!/[r!(n − r)!]. Con elementos repetidos, n!/(n₁!·n₂!·…). Cuando hay condiciones ("exactamente 2 mujeres"), se cuenta cada grupo por separado y se multiplica. La distribución binomial modela n ensayos independientes con probabilidad de éxito p: P(X = k) = C(n, k)p^k(1 − p)^(n−k), con media np.

:::ornek Ejemplo 12 — Comité con condición
Se formará un comité de 4 personas a partir de 6 mujeres y 5 hombres. ¿De cuántas maneras puede formarse si debe tener exactamente 2 mujeres?
A) 600
B) 330
C) 25
D) 150
E) 60
---
Se eligen 2 de las 6 mujeres, C(6, 2) = 15, y 2 de los 5 hombres, C(5, 2) = 10. Por el principio multiplicativo: 15·10 = 150. La opción B es C(11, 4) = 330, todos los comités sin la condición; la A multiplica permutaciones (30·20) como si importara el orden, y la C suma 15 + 10. Respuesta: D.
:::

### Estadística: puntaje z, transformaciones y correlación

El puntaje z = (x − μ)/σ indica a cuántas desviaciones estándar está un dato de la media y permite comparar resultados de escalas distintas. En una distribución normal, aproximadamente el 68%, 95% y 99.7% de los datos está a menos de 1, 2 y 3 desviaciones de la media (regla empírica). Si a cada dato se le aplica y = kx + c, la media se transforma igual (kμ + c), la desviación estándar se multiplica por ∣k∣ y la varianza por k^2. El coeficiente de correlación r (entre −1 y 1) mide la fuerza de una relación **lineal**; no demuestra causalidad.

Consejo para el examen: en probabilidad, escribe con palabras qué es dato y qué es condición antes de sustituir; la mayoría de los distractores son la condicional al revés o una rama del árbol.

## 9. Tabla resumen

| Tema | Fórmula o idea clave | Error típico |
|---|---|---|
| Logaritmos | log (MN) = log M + log N | Separar log (M + N) |
| Cuadrática | Δ = b^2 − 4ac; suma −b/a, producto c/a | Signo de −b/a |
| Dominio | Denominador ≠ 0, radicando ≥ 0, argumento log > 0 | Incluir extremos de log |
| Inversa | Intercambiar x e y, despejar | Confundir con 1/f |
| Recta | m₁·m₂ = −1 si son perpendiculares | Usar −m en lugar de −1/m |
| Circunferencia | Completar cuadrados | Signos del centro, r vs r^2 |
| Elipse / hipérbola | c^2 = a^2 − b^2 / c^2 = a^2 + b^2 | Intercambiar fórmulas |
| Trigonometría | Ángulo de referencia + signo del cuadrante | Olvidar la segunda solución |
| Derivada | Producto, cociente, cadena | Producto de derivadas |
| Optimización | f′ = 0 y verificar | No descartar valores sin sentido |
| Integral definida | F(b) − F(a) | Olvidar F(a) |
| Condicional | P(A ∣ B) = P(A ∩ B)/P(B) | Invertir la condición |

:::akilda Para recordar
- Ecuación con logaritmos o raíces: comprueba el dominio; el discriminante decide cuántas raíces reales hay.
- (f ∘ g)(x) = f(g(x)) y la inversa se obtiene intercambiando x e y.
- Elipse: c^2 = a^2 − b^2; hipérbola: c^2 = a^2 + b^2; asíntotas y = ±(b/a)x.
- Ley de cosenos para dos lados y el ángulo comprendido o para tres lados.
- Derivada = pendiente = razón de cambio; regla de la cadena: multiplica por la derivada interna.
- Máximo si f″ < 0, mínimo si f″ > 0.
- Integral definida = F(b) − F(a); área entre curvas = arriba menos abajo.
- La condición de una probabilidad condicional va en el denominador.
:::

Consejo para el examen: repasa esta tabla la noche anterior; cada fila resume un tipo de reactivo que aparece con frecuencia en los módulos de matemáticas.

## 10. Tipos de reactivo y estrategias

Los reactivos de los módulos de matemáticas se agrupan en unos pocos formatos. Reconocerlos ahorra tiempo.

**Cálculo directo y conceptos.** "¿Cuánto vale f′(2)?", "¿Qué cónica representa…?". Estima antes el orden de magnitud y repasa los criterios (signos de los coeficientes, significado de r, independiente frente a excluyente).

**Reactivos con parámetros.** "¿Para qué valor de k…?". Traduce la condición a una ecuación: raíz doble → Δ = 0; rectas perpendiculares → m₁m₂ = −1; raíz conocida → sustituirla.

**Problemas de aplicación.** Optimización, crecimiento exponencial, costo marginal, probabilidad en tablas. Define variables, escribe el modelo y, al final, interpreta: un área no puede ser negativa, un tiempo de 0 suele ser una solución trivial que se descarta.

**Reactivos de opciones combinadas (I, II, III).** Evalúa cada afirmación por separado y marca verdadero o falso a un lado; luego busca la opción que coincide. Si estás seguro de que I es falsa, elimina todas las que la incluyen.

Estrategias generales:

- **Sustituye las opciones** en la ecuación original y comprueba inversas con un número.
- **Usa casos particulares:** evalúa identidades trigonométricas en 30° o 45°.
- **Desconfía de los resultados intermedios:** el vértice en lugar del foco, f(a) en lugar de f′(a), la probabilidad total en lugar de la condicional.
- **Administra el tiempo:** márcalo y regresa al final si te atoras.

Consejo para el examen: entrena con cronómetro; resolver bien y rápido los reactivos de procedimiento te deja tiempo para los de aplicación, que son los que más se fallan.

:::dayanak Fuentes y referencias
- CENEVAL, Guía para el sustentante del EXANI-II (edición vigente): estructura del examen y módulos disciplinares.
- Secretaría de Educación Pública (México), programas de estudio de Matemáticas de educación media superior: álgebra, geometría analítica, trigonometría, cálculo diferencial e integral, probabilidad y estadística.
- Textos universitarios de precálculo y cálculo de uso común en bachillerato para las definiciones y propiedades.
- Todos los ejemplos y reactivos de esta lección son originales y fueron resueltos y verificados paso a paso.
:::
