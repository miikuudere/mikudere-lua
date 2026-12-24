# Sequências e faixas

Usadas em partículas, rastros e raios (`ParticleEmitter`, `Trail`, `Beam`).

## NumberRange

```lua
NumberRange.new(5)     -- sempre 5
NumberRange.new(2, 8)  -- entre 2 e 8
```

Campos: `Min` e `Max`.

## ColorSequence e NumberSequence

Um valor que muda do começo (0) ao fim (1).

```lua
ColorSequence.new(cor)
ColorSequence.new(corDoComeco, corDoFim)
ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 0)),
    ColorSequenceKeypoint.new(1, Color3.new(0, 1, 0)),
})

NumberSequence.new(1)
NumberSequence.new(1, 0)
NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.2, 2, 0.5), -- o último é a variação
    NumberSequenceKeypoint.new(1, 0),
})
```

A lista tem de 2 a 20 pontos. O primeiro fica no tempo `0`, o último no `1`, e eles vão em ordem.

O campo `Keypoints` devolve a lista. Cada ponto tem `Time`, `Value` e `Envelope`.

Se a propriedade pede uma sequência, dá para passar direto uma cor ou um número: `emissor.Color = Color3.new(1, 0, 0)`.
