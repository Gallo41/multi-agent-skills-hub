# Protocolo de Motion, Microinterações & Acabamento

Use este fluxo sempre que adicionar movimento ou polimento de interação em interfaces web:

1. **Dúvida de qual skill acionar?** Consulte `ask-emil` ou `animation-vocabulary` (para nomear efeitos vagos).
2. **Antes de animar por impulso:**
   - Em ações de teclado, listas de alta frequência ou tabelas de trabalho densas, menos movimento é mais rápido — considere `remove-animations` se a UI parecer lenta.
   - Use `find-animation-opportunities` para mapear apenas transições que comunicam espaço, estado ou feedback físico.
3. **Implementação correta:**
   - **Elemento único / transição de estado:** `animate` + curvas de `emil-design-eng` (nunca bloquear interrupção; saída mais rápida que entrada).
   - **Vários elementos coordenados:** `choreograph`.
   - **Drag, drawers, bottom sheets e swipe:** `gestures` (tracking 1:1 com o ponteiro/dedo, sem salto no release).
   - **Toast notifications:** `ask-sonner`.
4. **Verificação obrigatória de FPS e qualidade:**
   - Valide orçamento de frames com `animation-performance` (animar apenas `transform`, `opacity` e `clip-path`).
   - Revise o diff final com `review-animations` antes de considerar pronto.
