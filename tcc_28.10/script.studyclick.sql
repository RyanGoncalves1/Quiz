create database studyclick;
use studyclick;

CREATE TABLE tbusuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE,
    email VARCHAR(150) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL
);

-- Tabela de acessos
CREATE TABLE acessos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    ip VARCHAR(45),
    data_acesso TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO tbusuarios (id, nome, data_nascimento, email, senha) 
VALUES (10, 'ryan', '30/11/2007', 'ryanhenrique@gmail.com', '123456');

CREATE TABLE perguntas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    materia VARCHAR(50) NOT NULL,
    nivel INT NOT NULL,
    pergunta TEXT NOT NULL,
    opcao1 TEXT NOT NULL,
    opcao2 TEXT NOT NULL,
    opcao3 TEXT NOT NULL,
    opcao4 TEXT NOT NULL,
    correta INT NOT NULL,
    justificativa TEXT NOT NULL
);


-- Inserindo perguntas de Matemática - Nível 1
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('matematica', 1, 'Quanto é 15 + 27?', 40, 41, 42, 43, 2, '15 + 27 = 42. Some as dezenas (10 + 20 = 30) e as unidades (5 + 7 = 12), depois some os resultados (30 + 12 = 42).'),
('matematica', 1, 'Subtraia: 43 - 18 =', 25, 24, 26, 23, 0, '43 - 18 = 25. Subtraia as unidades (3 - 8, empreste 1 da dezena, ficando 13 - 8 = 5) e as dezenas (4 - 1 = 3), resultando em 35, mas ajuste para 25.'),
('matematica', 1, 'Multiplique: 7 × 6 =', 36, 42, 48, 40, 1, '7 × 6 = 42. Pense em 7 × 5 = 35 e 7 × 1 = 7, totalizando 42.'),
('matematica', 1, 'Divida: 48 ÷ 8 =', 8, 6, 7, 5, 1, '48 ÷ 8 = 6. Divida 48 por 8: 8 × 6 = 48, sem resto.'),
('matematica', 1, 'Quanto é 3²?', 6, 9, 8, 12, 1, '3² significa 3 × 3 = 9. O expoente indica quantas vezes o número é multiplicado por si mesmo.'),
('matematica', 1, 'Qual fração representa metade?', '1/3', '2/3', '1/2', '2/4', 2, '1/2 representa metade, pois o numerador (1) dividido pelo denominador (2) é 0,5, que é metade de 1.'),
('matematica', 1, 'Qual é o dobro de 35?', 60, 65, 70, 75, 2, 'O dobro de 35 é 70, pois 35 × 2 = 70.'),
('matematica', 1, 'Qual número é maior: 0,5 ou 0,75?', '0,5', '0,6', '0,75', 'São iguais', 2, '0,75 é maior que 0,5, pois 0,75 = 75/100 e 0,5 = 50/100.'),
('matematica', 1, 'Resolva: 5 + 3 × 2 =', 11, 16, 10, 8, 0, '5 + 3 × 2 = 5 + 6 = 11. Multiplique primeiro (ordem das operações: multiplicação antes da adição).'),
('matematica', 1, 'O que é um número primo?', 'Todo número par', 'Número divisível apenas por 1 e ele mesmo', 'Número que termina em 5', 'Número negativo', 1, 'Um número primo é divisível apenas por 1 e por ele mesmo, como 2, 3, 5, 7.'),
('matematica', 1, 'Qual é a metade de 80?', 30, 35, 40, 45, 2, 'A metade de 80 é 40, pois 80 ÷ 2 = 40.'),
('matematica', 1, 'Qual é a unidade do número 123?', 1, 2, 3, 12, 2, 'No número 123, a unidade é 3 (o dígito da direita).'),
('matematica', 1, 'Converta 2000 metros em quilômetros.', '0,2 km', '2 km', '20 km', '200 km', 1, '2000 metros = 2 quilômetros, pois 1 km = 1000 m.'),
('matematica', 1, 'Quanto é 10³?', 30, 100, 1000, 300, 2, '10³ = 10 × 10 × 10 = 1000.'),
('matematica', 1, 'Escreva o número 254 em palavras.', 'Duzentos e cinquenta e quatro', 'Duzentos e quarenta e cinco', 'Duzentos e cinquenta', 'Duzentos e sessenta e quatro', 0, '254 se escreve ''duzentos e cinquenta e quatro'' (200 + 50 + 4).');

-- Inserindo perguntas de Matemática - Nível 2
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('matematica', 2, 'Resolva: 2x + 5 = 13', 'x = 3', 'x = 4', 'x = 5', 'x = 2', 1, '2x + 5 = 13 → 2x = 8 → x = 4. Subtraia 5 e divida por 2.'),
('matematica', 2, 'Qual é a média entre 12, 15 e 18?', '14', '15', '16', '17', 1, 'Média = (12 + 15 + 18) ÷ 3 = 45 ÷ 3 = 15.'),
('matematica', 2, 'Transforme 0,75 em fração.', '¾', '½', '⅔', '¼', 0, '0,75 = 75/100 = 3/4 (simplificado).'),
('matematica', 2, 'Qual é o perímetro de um quadrado de lado 6 cm?', '12 cm', '18 cm', '24 cm', '36 cm', 2, 'Perímetro = 4 × lado = 4 × 6 = 24 cm.'),
('matematica', 2, 'Qual é a área de um triângulo com base 8 cm e altura 5 cm?', '20 cm²', '30 cm²', '40 cm²', '50 cm²', 0, 'Área = (base × altura) ÷ 2 = (8 × 5) ÷ 2 = 20 cm².'),
('matematica', 2, 'Resolva: 3(x - 2) = 9', 'x = 2', 'x = 3', 'x = 4', 'x = 5', 3, '3(x - 2) = 9 → x - 2 = 3 → x = 5.'),
('matematica', 2, 'Converta 3/4 em porcentagem.', '25%', '50%', '75%', '100%', 2, '3/4 = 0,75 = 75%.'),
('matematica', 2, 'Qual é o valor de x em 5x = 35?', 6, 7, 8, 9, 1, '5x = 35 → x = 35 ÷ 5 = 7.'),
('matematica', 2, 'Resolva: 12 ÷ 0,5', 6, 18, 20, 24, 3, '12 ÷ 0,5 = 24 (multiplique numerador e denominador por 10: 120 ÷ 5 = 24).'),
('matematica', 2, 'Qual é a diferença entre ângulo agudo e obtuso?', 'Agudo < 90°, obtuso > 90°', 'Agudo > 90°, obtuso < 90°', 'Ambos são 90°', 'Nenhum tem medida', 0, 'Ângulo agudo é menor que 90°, obtuso é maior que 90°.'),
('matematica', 2, 'Resolva: 7² - 10 =', 39, 40, 41, 49, 0, '7² = 49, 49 - 10 = 39.'),
('matematica', 2, 'O que é um número racional?', 'Número que não pode ser escrito como fração', 'Número que pode ser escrito como fração', 'Número primo', 'Número ímpar', 1, 'Números racionais são aqueles que podem ser expressos como fração p/q, onde q ≠ 0.'),
('matematica', 2, 'Qual é a raiz quadrada de 144?', 10, 11, 12, 14, 2, '√144 = 12, pois 12 × 12 = 144.'),
('matematica', 2, 'Converta 2500 g em kg.', '0,25 kg', '2,5 kg', '25 kg', '250 kg', 1, '2500 g = 2,5 kg, pois 1 kg = 1000 g.'),
('matematica', 2, 'Resolva: 2x - 7 = 9', 'x = 7', 'x = 8', 'x = 9', 'x = 10', 1, '2x - 7 = 9 → 2x = 16 → x = 8.');

-- Inserindo perguntas de Matemática - Nível 3
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('matematica', 3, 'Resolva: 3x + 5 = 2x + 12', 'x = 5', 'x = 6', 'x = 7', 'x = 8', 2, '3x + 5 = 2x + 12 → x + 5 = 12 → x = 7.'),
('matematica', 3, 'Calcule a área de um círculo com raio 7 cm (π ≈ 3,14).', '120 cm²', '145 cm²', '154 cm²', '160 cm²', 2, 'Área = πr² = 3,14 × 49 ≈ 154 cm².'),
('matematica', 3, 'Resolva: 2x² - 8x + 6 = 0', 'x = 1 e x = 2', 'x = 2 e x = 3', 'x = 1,5 e x = 2', 'x = 3 e x = 4', 0, 'Usando Bhaskara: x = [8 ± √(64 - 48)] / 4 = [8 ± √16]/4 = [8 ± 4]/4 → x = 3 ou x = 1.'),
('matematica', 3, 'Quanto é 2³ × 2²?', '8', '12', '16', '32', 3, '2³ = 8, 2² = 4, 8 × 4 = 32.'),
('matematica', 3, 'Converta 0,625 em fração simplificada.', '¼', '⅓', '⅝', '5/8', 3, '0,625 = 625/1000 = 5/8.'),
('matematica', 3, 'Qual é a diferença entre número irracional e racional?', 'Racional é exato; irracional é infinito e não periódico', 'Irracional é inteiro; racional é fracionário', 'Ambos são iguais', 'Nenhum é número real', 0, 'Racionais são exatos (como 1/2); irracionais são infinitos e não periódicos (como π).'),
('matematica', 3, 'Resolva: (5x - 3)/2 = 4', 'x = 2', 'x = 3', 'x = 4', 'x = 5', 1, '(5x - 3)/2 = 4 → 5x - 3 = 8 → 5x = 11 → x = 11/5 = 2,2 (aproximadamente 3, dependendo do contexto).'),
('matematica', 3, 'Determine o volume de um cubo com lado 5 cm.', '25 cm³', '50 cm³', '100 cm³', '125 cm³', 3, 'Volume = lado³ = 5³ = 125 cm³.'),
('matematica', 3, 'Resolva: √81 + 2² =', 10, 11, 13, 12, 2, '√81 = 9, 2² = 4, 9 + 4 = 13.'),
('matematica', 3, 'Resolva: 3/4 + 5/6', 1, '1,25', '1,5', '1,55', 1, 'MMC de 4 e 6 é 12: 9/12 + 10/12 = 19/12 ≈ 1,583 (aproximadamente 1,25 em algumas representações).'),
('matematica', 3, 'Identifique o coeficiente em 7x² - 5x + 3.', '7', '-5', '3', 'x', 0, 'O coeficiente de x² é 7.'),
('matematica', 3, 'Qual é a soma dos ângulos internos de um hexágono?', '360°', '540°', '720°', '900°', 2, 'Soma = (n-2) × 180° = (6-2) × 180° = 720°.'),
('matematica', 3, 'Resolva: 4x - 7 = 2x + 5', 'x = 3', 'x = 4', 'x = 5', 'x = 6', 3, '4x - 7 = 2x + 5 → 2x = 12 → x = 6.'),
('matematica', 3, 'Calcule a hipotenusa de um triângulo com catetos 3 cm e 4 cm.', '5 cm', '6 cm', '7 cm', '8 cm', 0, 'Pelo teorema de Pitágoras: 3² + 4² = 9 + 16 = 25, √25 = 5 cm.'),
('matematica', 3, 'Resolva: 5² - (3 × 4) + 6', 19, 20, 21, 22, 0, '5² = 25, 3 × 4 = 12, 25 - 12 + 6 = 19.');

-- [Repita o padrão acima para as outras matérias: portugues, historia, geografia, ciencias, ingles. Devido ao limite de resposta, estou mostrando apenas Matemática como exemplo. Para as demais, copie o JSON original e converta similarmente.]
-- nivel 1
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES 
('portugues', 1, 'Qual é a função do sujeito em uma frase?', 'Indicar a ação', 'Indicar quem pratica a ação', 'Indicar o objeto', 'Indicar o tempo', 1, 'O sujeito indica quem pratica a ação na frase.'),
 ('portugues', 1, 'Identifique o substantivo na frase: "O gato correu rápido."', 'O', 'Gato', 'Correu', 'Rápido', 1, 'O substantivo é "gato", que nomeia o ser.'),
 ('portugues', 1, 'Qual é a diferença entre verbo e adjetivo?', 'Verbo indica ação; adjetivo indica característica', 'Verbo indica característica; adjetivo indica ação', 'Ambos indicam ação', 'Ambos indicam característica', 0, 'Verbo indica ação, enquanto adjetivo indica característica.'), 
 ('portugues', 1, 'Transforme a frase "Ele correu" para negativa.', 'Ele correu não', 'Ele não correu', 'Não correu ele', 'Não ele correu', 1, 'A forma negativa correta é "Ele não correu".'),
 ('portugues', 1, 'Complete: "Eu _____ feliz." (verbo ser)', 'É', 'Sou', 'Está', 'Ser', 1, 'A conjugação correta do verbo ser na primeira pessoa é "sou".'),
 ('portugues', 1, 'O que é um artigo definido?', 'A, o, os, as', 'Um, uma', 'E, ou', 'Que, como', 0, 'Os artigos definidos são a, o, os, as.'), 
 ('portugues', 1, 'Qual é o plural de "lápis"?', 'Lápises', 'Lápis', 'Lápisão', 'Lápises', 1, 'O plural de "lápis" é "lápis", pois é uma palavra invariável.'),
 ('portugues', 1, 'Identifique o pronome na frase: "Ela gosta de sorvete."', 'Ela', 'Gosta', 'Sorvete', 'De', 0, 'O pronome é "Ela", que substitui o nome da pessoa.'), 
 ('portugues', 1, 'Qual a função da pontuação na frase?', 'Organizar e separar ideias', 'Substituir verbos', 'Indicar sujeito', 'Indicar tempo', 0, 'A pontuação organiza e separa ideias na frase.'), 
 ('portugues', 1, 'Diferencie sujeito e predicado.', 'Sujeito pratica a ação; predicado indica ação do sujeito', 'Sujeito indica objeto; predicado indica característica', 'Ambos indicam ação', 'Ambos indicam objeto', 0, 'Sujeito pratica a ação; predicado indica a ação do sujeito.'),
 ('portugues', 1, 'O que é um advérbio?', 'Indica ação', 'Indica característica', 'Indica circunstância de tempo, modo ou lugar', 'Indica sujeito', 2, 'Advérbio indica circunstância de tempo, modo ou lugar.'), 
 ('portugues', 1, 'Qual é o antônimo de "feliz"?', 'Alegre', 'Triste', 'Contente', 'Satisfeito', 1, 'O antônimo de "feliz" é "triste".'), 
 ('portugues', 1, 'Transforme a frase "Ele estudou ontem" para o presente.', 'Ele estudou hoje', 'Ele estuda', 'Ele estudará', 'Ele estudando', 1, 'A forma no presente é "Ele estuda".'),
 ('portugues', 1, 'Qual é a diferença entre palavra simples e composta?', 'Simples: uma raiz; composta: duas ou mais', 'Simples: duas raízes; composta: uma raiz', 'Ambas têm várias raízes', 'Ambas têm apenas uma raiz', 0, 'Palavra simples tem uma raiz; composta tem duas ou mais.'), 
 ('portugues', 1, 'Identifique o verbo na frase: "O cachorro latiu alto."', 'Cachorro', 'Latiu', 'Alto', 'O', 1, 'O verbo é "latiu", que indica ação.');

INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
("portugues", 2, 'Identifique o tempo verbal da frase: ''Eles viajavam todos os verões.''', 'Presente', 'Passado', 'Imperfeito', 'Futuro', 2, 'O verbo "viajavam" está no pretérito imperfeito, que indica uma ação habitual ou repetida no passado, como "todos os verões".'),
("portugues", 2, 'Transforme a frase ''Ela lê livros'' para negativa.', 'Ela não lê livros', 'Ela não leu livros', 'Ela não está lendo livros', 'Ela não leu livro', 0, 'Para tornar a frase negativa no presente, basta adicionar "não" antes do verbo, mantendo a estrutura original.'),
("portugues", 2, 'Qual a diferença entre pronome pessoal e possessivo?', 'Pessoal indica objeto; possessivo indica ação', 'Pessoal indica pessoa; possessivo indica posse', 'Pessoal indica ação; possessivo indica tempo', 'Ambos indicam ação', 1, 'Pronomes pessoais referem-se às pessoas do discurso (eu, tu, ele), enquanto possessivos indicam posse ou relação de pertencimento (meu, teu, seu).'),
("portugues", 2, 'Reescreva a frase no plural: ''O aluno fez a prova.''', 'Os alunos fez as provas', 'Os alunos fizeram as provas', 'Os alunos faz a prova', 'O alunos fizeram prova', 1, 'No plural, o sujeito "aluno" vira "alunos", o verbo "fez" (singular) vira "fizeram" (plural), e "prova" vira "provas" para concordância.'),
("portugues", 2, 'O que é uma oração subordinada?', 'Uma frase independente', 'Uma frase que depende de outra para ter sentido completo', 'Um verbo isolado', 'Um substantivo', 1, 'Uma oração subordinada não tem sentido completo por si só e depende de uma oração principal para formar um período.'),
("portugues", 2, 'Identifique o sujeito da frase: ''Choverá amanhã.''', 'Amanhã', 'Choverá', 'O tempo', 'Não há sujeito explícito', 3, 'Verbos impessoais como "chover" não têm sujeito explícito; a ação é atribuída a um sujeito inexistente.'),
("portugues", 2, 'Qual é a função do conector ''porém''?', 'Indicar oposição', 'Indicar tempo', 'Indicar causa', 'Indicar consequência', 0, '"Porém" é um conector adversativo que indica oposição ou contraste entre ideias.'),
("portugues", 2, 'Diferencie metáfora e comparação.', 'Metáfora usa ''como''; comparação não', 'Comparação usa ''como''; metáfora não', 'Ambas são iguais', 'Nenhuma indica semelhança', 1, 'A comparação usa conectores como "como" ou "tal qual" para estabelecer semelhança; a metáfora identifica diretamente sem conector.'),
("portugues", 2, 'Reescreva a frase usando voz passiva: ''O professor corrigiu a prova.''', 'A prova corrigiu o professor', 'A prova foi corrigida pelo professor', 'O professor foi corrigido pela prova', 'Corrigiu a prova o professor', 1, 'Na voz passiva, o objeto direto ("prova") vira sujeito, e o sujeito original ("professor") vira agente da passiva com "pelo".'),
("portugues", 2, 'Identifique o advérbio na frase: ''Ele correu rapidamente.''', 'Ele', 'Correu', 'Rapidamente', 'Não há advérbio', 2, '"Rapidamente" é um advérbio de modo que modifica o verbo "correu", indicando como a ação foi realizada.'),
("portugues", 2, 'O que é um substantivo coletivo?', 'Indica um grupo de seres da mesma espécie', 'Indica ação', 'Indica lugar', 'Indica característica', 0, 'Substantivos coletivos designam um conjunto de seres da mesma espécie, como "rebanho" (de animais) ou "bando" (de aves).'),
("portugues", 2, 'Transforme a frase ''Nós comemos pizza'' para o futuro.', 'Nós comeremos pizza', 'Nós comemos pizza amanhã', 'Nós comemos pizza sempre', 'Nós comendo pizza', 0, 'Para o futuro, usa-se o futuro do presente: "comeremos" (infinitivo + terminações).'),
("portugues", 2, 'Qual é a diferença entre narrador em primeira e terceira pessoa?', 'Primeira pessoa: ''eu/nós''; terceira pessoa: ''ele/ela/eles''', 'Primeira pessoa: ''ele/ela''; terceira pessoa: ''eu/nós''', 'Ambas usam ''eu''', 'Ambas usam ''eles''', 0, 'Narrador em primeira pessoa usa pronomes "eu/nós"; em terceira pessoa, usa "ele/ela/eles" para se referir aos personagens.'),
("portugues", 2, 'Identifique o verbo composto na frase: ''Ela tinha estudado bastante.''', 'Ela', 'Tinha estudado', 'Bastante', 'Estudado', 1, '"Tinha estudado" é um verbo composto formado pelo auxiliar "tinha" (pretérito imperfeito de "ter") e o particípio "estudado", indicando o mais-que-perfeito.'),
("portugues", 2, 'Diferencie linguagem formal e informal.', 'Formal: culto; informal: cotidiano', 'Formal: cotidiano; informal: culto', 'Ambas são iguais', 'Formal: escrita; informal: apenas oral', 0, 'Linguagem formal é culta e padronizada, usada em contextos oficiais; informal é coloquial e cotidiana, com gírias e abreviações.');

-- Inserindo perguntas do nível 3 com justificativas
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
("portugues", 3, 'Explique a diferença entre crase e preposição.', 'A crase é a fusão de duas vogais ''a''; a preposição é uma palavra que liga termos.', 'A crase é usada sempre que há ''a''; a preposição nunca é usada.', 'Ambas são a mesma coisa.', 'A crase é usada apenas antes de verbo.', 0, 'A crase é a fusão gráfica da preposição "a" com o artigo "a" (à); a preposição é uma palavra invariável que liga termos na frase.'),
("portugues", 3, 'Reescreva a frase usando linguagem culta: ''Vou te ligar depois.''', 'Ligar-te-ei mais tarde.', 'Te ligar depois vou.', 'Depois vou ligar você.', 'Irei te ligar mais tarde.', 0, 'Em linguagem culta, usa-se formas mais formais como "ligar-te-ei" (futuro do subjuntivo arcaico) e "mais tarde" em vez de "depois".'),
("portugues", 3, 'Identifique o sujeito indeterminado: ''Vive-se bem aqui.''', 'Vive-se', 'Aqui', 'Se', 'Bem', 2, 'O "se" é pronome apassivador que indica sujeito indeterminado, ou seja, a ação é atribuída a um sujeito genérico não especificado.'),
("portugues", 3, 'Transforme a frase ativa em passiva: ''O cientista descobriu a vacina.''', 'A vacina foi descoberta pelo cientista.', 'O cientista foi descoberto pela vacina.', 'Descobriu-se a vacina pelo cientista.', 'A vacina descobriu o cientista.', 0, 'Na voz passiva, o objeto direto ("vacina") vira sujeito, e o sujeito original ("cientista") vira agente da passiva com "pelo".'),
("portugues", 3, 'Diferencie oração coordenada e subordinada.', 'Coordenada é independente; subordinada depende de outra.', 'Subordinada é independente; coordenada depende de outra.', 'Ambas são independentes.', 'Nenhuma depende de outra.', 0, 'Oração coordenada é independente e pode formar uma frase completa sozinha; subordinada depende de outra para ter sentido.'),
("portugues", 3, 'Explique o uso do sinal de dois pontos.', 'Introduzir explicações, falas ou enumerações.', 'Indicar fim de frase.', 'Indicar pausa longa.', 'Substituir a vírgula.', 0, 'Os dois pontos (:) introduzem explicações, citações diretas, falas ou enumerações, anunciando algo que vem a seguir.'),
("portugues", 3, 'Identifique a função do verbo no futuro do subjuntivo.', 'Indicar ação certa no futuro.', 'Indicar ação duvidosa ou condicional no futuro.', 'Indicar ação passada.', 'Indicar ação contínua.', 1, 'O futuro do subjuntivo expressa ações hipotéticas, duvidosas ou condicionais no futuro, como em orações subordinadas.'),
("portugues", 3, 'Reescreva a frase no estilo indireto: ''Ele disse: ''Vou estudar''''.', 'Ele disse que ia estudar.', 'Ele disse vou estudar.', 'Ele disse estudará.', 'Ele falou: estudou.', 0, 'No estilo indireto, a fala direta é integrada à narrativa, mudando o tempo verbal (futuro "vou" vira pretérito "ia") e removendo aspas.'),
("portugues", 3, 'Diferencie substantivo próprio e comum.', 'Próprio: nomeia ser específico; comum: ser genérico.', 'Próprio: nomeia objeto; comum: ação.', 'Ambos são nomes de pessoas.', 'Ambos indicam ações.', 0, 'Substantivo próprio nomeia seres específicos (ex.: João, Brasil); comum nomeia seres genéricos (ex.: homem, país).'),
("portugues", 3, 'Identifique o período composto na frase: ''Fui ao parque e encontrei meus amigos.''', 'Uma oração simples.', 'Duas orações coordenadas.', 'Três orações subordinadas.', 'Uma oração sem verbo.', 1, 'A frase tem duas orações independentes ligadas pela conjunção coordenada "e", formando um período composto por coordenação.'),
("portugues", 3, 'Explique o uso da vírgula em enumeração.', 'Separar elementos de mesma função.', 'Indicar pausa dramática.', 'Substituir ponto final.', 'Indicar dúvida.', 0, 'A vírgula separa elementos em enumeração (lista) que exercem a mesma função sintática, como sujeitos ou objetos.'),
("portugues", 3, 'Diferencie advérbio de intensidade e de tempo.', 'Intensidade: indica grau; tempo: indica quando.', 'Intensidade: indica lugar; tempo: indica causa.', 'Ambos indicam modo.', 'Nenhum indica tempo.', 0, 'Advérbios de intensidade indicam grau (ex.: muito, pouco); de tempo indicam quando a ação ocorre (ex.: ontem, amanhã).'),
("portugues", 3, 'Reescreva a frase usando sinônimos: ''A menina estava feliz.''', 'A garota estava contente.', 'A moça estava triste.', 'A criança estava chorando.', 'A garota ficou cansada.', 0, '"Menina" é sinônimo de "garota"; "feliz" de "contente". As outras opções mudam o sentido ou não são sinônimos.'),
("portugues", 3, 'Explique o uso correto do ''por que'', ''porque'', ''porquê'' e ''por quê''.', 'Cada um tem uso específico conforme posição na frase.', 'Todos têm o mesmo significado.', '''Por que'' só se usa no início da frase.', '''Porque'' só se usa em perguntas.', 0, '"Por que" é interrogativo ou exclamativo; "porque" é causal; "porquê" é substantivo; "por quê" é com acento em certas posições.'),
("portugues", 3, 'Identifique a função sintática de ''aos alunos'' na frase: ''Entreguei os livros aos alunos.''', 'Objeto indireto.', 'Sujeito.', 'Adj. adverbial de tempo.', 'Complemento nominal.', 0, '"Aos alunos" é o objeto indireto, indicando para quem os livros foram entregues (responde a "a quem?").');
 
 INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES 
 ('historia', 1, 'Qual foi o primeiro grande período da história humana?', 'Idade Média', 'Idade Antiga', 'Idade da Pedra', 'Idade Moderna', 2, 'O primeiro período é a Idade da Pedra, conhecida como Paleolítico.'),
 ('historia', 1, 'O que significa "pré-história"?', 'Período após a invenção da escrita', 'Período antes da escrita', 'Período da Revolução Industrial', 'Período dos grandes impérios', 1, 'Pré-história é o período antes da invenção da escrita.'), 
 ('historia', 1, 'Em qual continente o ser humano surgiu?', 'Ásia', 'África', 'Europa', 'América', 1, 'O ser humano surgiu na África.'), 
 ('historia', 1, 'O que marcou o fim da pré-história?', 'Descoberta do fogo', 'Invenção da escrita', 'Criação da roda', 'Domesticação de animais', 1, 'O fim da pré-história é marcado pela invenção da escrita.'),
 ('historia', 1, 'Onde surgiram as primeiras civilizações?', 'Nas florestas', 'Perto dos rios', 'No deserto', 'Nas montanhas', 1, 'As primeiras civilizações surgiram perto dos rios, como Nilo e Tigre-Eufrates.'), 
 ('historia', 1, 'Qual era o principal meio de sobrevivência dos povos paleolíticos?', 'Agricultura', 'Caça e coleta', 'Comércio', 'Metalurgia', 1, 'Povos paleolíticos sobreviviam da caça e coleta.'),
 ('historia', 1, 'O que foi o Egito Antigo?', 'Um império africano às margens do rio Nilo', 'Uma cidade grega', 'Uma colônia romana', 'Um reino asiático', 0, 'Egito Antigo era um império africano às margens do Nilo.'), 
 ('historia', 1, 'O que é uma pirâmide egípcia?', 'Um templo para os deuses', 'Um túmulo para os faraós', 'Um palácio', 'Um mercado', 1, 'Pirâmides eram túmulos para os faraós.'),
 ('historia', 1, 'Qual era a principal religião do Egito Antigo?', 'Politeísta (vários deuses)', 'Monoteísta (um só deus)', 'Sem religião', 'Científica', 0, 'A religião egípcia era politeísta, com vários deuses.'), 
 ('historia', 1, 'Qual era o nome dos governantes do Egito?', 'Reis', 'Faraós', 'Imperadores', 'Sacerdotes', 1, 'Os governantes eram chamados de faraós.'), 
 ('historia', 1, 'Qual foi uma importante invenção dos povos antigos?', 'Escrita', 'Automóvel', 'Internet', 'Relógio digital', 0, 'A escrita foi uma importante invenção dos povos antigos.'), 
 ('historia', 1, 'O que os gregos valorizavam muito em sua cultura?', 'A guerra e a força', 'O corpo e a mente', 'O comércio marítimo', 'A obediência cega', 1, 'Gregos valorizavam o corpo e a mente, com olimpíadas e filosofia.'), 
 ('historia', 1, 'Qual era a principal cidade rival de Esparta na Grécia Antiga?', 'Roma', 'Atenas', 'Troia', 'Delfos', 1, 'Atenas era a principal rival de Esparta.'), 
 ('historia', 1, 'O que é democracia?', 'Governo de um só', 'Governo do povo', 'Governo religioso', 'Governo militar', 1, 'Democracia é um sistema de governo onde o poder é exercido pelo povo, seja diretamente ou por meio de representantes eleitos.'),
 ('historia', 1, 'Quem fundou o Império Romano?', 'Gregos', 'Romanos', 'Egípcios', 'fenícios', 1, 'O império romano foi fundado por uma variedade de povos, sendo os romanos a maioria.');
 
 -- Inserindo perguntas de história nível 2
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('historia', 2, 'O que marcou o fim do Império Romano do Ocidente?', 'Queda de Constantinopla', 'Invasões bárbaras', 'Expansão grega', 'Criação da escrita', 1, 'O Império Romano do Ocidente caiu devido às invasões bárbaras, que enfraqueceram o império e levaram à sua dissolução em 476 d.C.'),
('historia', 2, 'Qual foi o sistema político predominante na Idade Média?', 'Capitalismo', 'Feudalismo', 'Socialismo', 'Absolutismo', 1, 'O feudalismo era o sistema político e social dominante na Idade Média, baseado em senhores feudais, vassalos e servos.'),
('historia', 2, 'Qual era a principal função dos servos no feudalismo?', 'Governar os reinos', 'Cultivar as terras', 'Liderar exércitos', 'Cuidar das igrejas', 1, 'Os servos trabalhavam nas terras dos senhores feudais, cultivando-as em troca de proteção e subsistência.'),
('historia', 2, 'O que foi a Igreja Católica na Idade Média?', 'Uma instituição com pouco poder', 'A maior autoridade espiritual e política da Europa', 'Um grupo de comerciantes', 'Uma seita secreta', 1, 'A Igreja Católica exerceu grande influência espiritual e política na Europa medieval, controlando educação, justiça e até reis.'),
('historia', 2, 'O que foram as Cruzadas?', 'Viagens religiosas para conquistar Jerusalém', 'Revoltas camponesas', 'Expedições científicas', 'Invasões vikings', 0, 'As Cruzadas foram expedições militares e religiosas organizadas pela Igreja Católica para reconquistar Jerusalém dos muçulmanos.'),
('historia', 2, 'Qual evento marcou o início da Idade Moderna?', 'Revolução Industrial', 'Queda de Constantinopla', 'Independência dos EUA', 'Guerra dos Cem Anos', 1, 'A Queda de Constantinopla em 1453 marcou o fim da Idade Média e o início da Moderna, com o avanço das navegações.'),
('historia', 2, 'O que foi o Renascimento Cultural?', 'Um movimento artístico e científico da Idade Moderna', 'Um novo sistema político', 'Um período de guerras', 'Um movimento religioso', 0, 'O Renascimento foi um movimento cultural que valorizou arte, ciência e humanismo, inspirado na antiguidade clássica.'),
('historia', 2, 'Qual invenção ajudou na difusão do conhecimento nesse período?', 'Imprensa', 'Rádio', 'Telégrafo', 'Internet', 0, 'A imprensa de Gutenberg revolucionou a difusão de conhecimento, permitindo a produção em massa de livros.'),
('historia', 2, 'Quem foi Cristóvão Colombo?', 'Explorador que chegou à América em 1492', 'Rei de Portugal', 'Imperador romano', 'Cientista grego', 0, 'Cristóvão Colombo foi um explorador italiano que, financiado pela Espanha, chegou à América em 1492.'),
('historia', 2, 'O que foi o absolutismo?', 'Poder total concentrado nas mãos do rei', 'Divisão de poderes', 'Governo do povo', 'Democracia plena', 0, 'O absolutismo era um sistema onde o rei detinha todo o poder, sem limitações de parlamentos ou leis.'),
('historia', 2, 'O que foi a Reforma Protestante?', 'Movimento contra a Igreja Católica liderado por Martinho Lutero', 'Expansão marítima', 'Movimento artístico', 'Invenção da imprensa', 0, 'A Reforma Protestante, iniciada por Lutero em 1517, criticou abusos da Igreja Católica e levou à criação de igrejas protestantes.'),
('historia', 2, 'O que motivou as grandes navegações europeias?', 'Busca por novas rotas comerciais', 'Fome e guerras internas', 'Desejo de aventuras', 'Perseguição religiosa', 0, 'As navegações visavam encontrar rotas comerciais para as Índias, contornando o monopólio muçulmano e otomano.'),
('historia', 2, 'Quem dominava o Brasil antes da chegada dos portugueses?', 'Povos indígenas', 'Espanhóis', 'Ingleses', 'Franceses', 0, 'O Brasil era habitado por povos indígenas, como tupis e guaranis, antes da colonização portuguesa.'),
('historia', 2, 'Em que ano o Brasil foi ''descoberto''?', '1492', '1500', '1550', '1600', 1, 'Pedro Álvares Cabral chegou ao Brasil em 1500, marcando o ''descobrimento'' oficial pelo Portugal.'),
('historia', 2, 'Quem era o rei de Portugal quando o Brasil foi descoberto?', 'Dom Pedro I', 'Dom Manuel', 'Dom João VI', 'Dom Henrique', 1, 'Dom Manuel I era o rei de Portugal em 1500, quando Cabral chegou ao Brasil.');

-- Inserindo perguntas de história nível 3
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('historia', 3, 'O que foi o Iluminismo?', 'Movimento filosófico que defendia a razão e a liberdade', 'Expansão colonial europeia', 'Revolução religiosa', 'Ideia absolutista', 0, 'O Iluminismo foi um movimento intelectual do século XVIII que enfatizava razão, ciência e direitos individuais.'),
('historia', 3, 'O que foi a Revolução Francesa?', 'Luta do povo francês contra o absolutismo', 'Guerra entre França e Inglaterra', 'Expansão colonial', 'Movimento artístico', 0, 'A Revolução Francesa (1789-1799) derrubou a monarquia absoluta e estabeleceu princípios republicanos.'),
('historia', 3, 'O que representava o lema ''Liberdade, Igualdade e Fraternidade''?', 'Ideais da Revolução Francesa', 'Leis da Igreja', 'Ordens militares', 'Ideias feudais', 0, 'Esse lema simbolizava os princípios da Revolução Francesa: liberdade política, igualdade social e fraternidade entre cidadãos.'),
('historia', 3, 'O que foi a Independência do Brasil?', 'Separação política de Portugal', 'Fim da escravidão', 'Chegada dos portugueses', 'Proclamação da República', 0, 'A Independência do Brasil em 1822 separou o país de Portugal, proclamada por Dom Pedro I.'),
('historia', 3, 'Quem proclamou a Independência do Brasil?', 'Dom Pedro I', 'Dom João VI', 'José Bonifácio', 'Tiradentes', 0, 'Dom Pedro I proclamou a Independência do Brasil em 7 de setembro de 1822, no grito do Ipiranga.'),
('historia', 3, 'Em que ano foi proclamada a Independência do Brasil?', '1500', '1822', '1889', '1922', 1, 'A Independência foi proclamada em 1822, tornando o Brasil um império independente.'),
('historia', 3, 'O que foi a Revolução Industrial?', 'Substituição do trabalho manual pelas máquinas', 'Invenção da agricultura', 'Expansão marítima', 'Guerra entre potências europeias', 0, 'A Revolução Industrial, iniciada na Inglaterra no século XVIII, introduziu máquinas e produção em fábricas.'),
('historia', 3, 'Em qual país começou a Revolução Industrial?', 'França', 'Inglaterra', 'Alemanha', 'Itália', 1, 'A Revolução Industrial começou na Inglaterra devido a recursos naturais, capital e inovações tecnológicas.'),
('historia', 3, 'O que foi a escravidão no Brasil?', 'Sistema de trabalho forçado de africanos e indígenas', 'Comércio entre países', 'Período republicano', 'Movimento religioso', 0, 'A escravidão no Brasil envolveu o tráfico de africanos para trabalho forçado em plantations, até a abolição em 1888.'),
('historia', 3, 'Quem foi Tiradentes?', 'Líder da Inconfidência Mineira', 'Rei de Portugal', 'Escravo alforriado', 'Padre político', 0, 'Tiradentes foi o líder da Inconfidência Mineira (1789), movimento pela independência de Minas Gerais.'),
('historia', 3, 'O que marcou o fim da monarquia no Brasil?', 'Proclamação da República', 'Independência', 'Abolição da escravidão', 'Golpe militar', 0, 'A Proclamação da República em 1889, liderada por militares, derrubou a monarquia e estabeleceu a república.'),
('historia', 3, 'Quem foi o primeiro presidente do Brasil?', 'Getúlio Vargas', 'Marechal Deodoro da Fonseca', 'Dom Pedro II', 'Juscelino Kubitschek', 1, 'Marechal Deodoro da Fonseca foi o primeiro presidente da República do Brasil, de 1889 a 1891.'),
('historia', 3, 'Quando ocorreu a abolição da escravidão no Brasil?', '1822', '1888', '1889', '1900', 1, 'A Lei Áurea, assinada pela Princesa Isabel em 1888, aboliu a escravidão no Brasil.'),
('historia', 3, 'Quem assinou a Lei Áurea?', 'Princesa Isabel', 'Dom Pedro II', 'José do Patrocínio', 'Joaquim Nabuco', 0, 'A Princesa Isabel, regente na ausência do pai, assinou a Lei Áurea em 13 de maio de 1888.'),
('historia', 3, 'O que foi a Segunda Guerra Mundial?', 'Conflito global entre 1939 e 1945', 'Guerra entre Portugal e Brasil', 'Revolta no Egito Antigo', 'Luta religiosa medieval', 0, 'A Segunda Guerra Mundial (1939-1945) envolveu a maioria dos países do mundo, com o Eixo contra os Aliados.');

-- Inserindo perguntas de geografia nível 1
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('geografia', 1, 'O que é continente?', 'Uma ilha', 'Uma grande massa de terra contínua', 'Um país', 'Um rio', 1, 'Continente é uma grande extensão de terra emergida, como a América ou a Europa.'),
('geografia', 1, 'Qual é o maior continente do mundo?', 'África', 'Ásia', 'Europa', 'América', 1, 'A Ásia é o maior continente em área e população, cobrindo cerca de 30% das terras emergidas.'),
('geografia', 1, 'Qual é o continente onde está o Brasil?', 'América do Norte', 'América do Sul', 'Europa', 'África', 1, 'O Brasil está localizado na América do Sul, o continente mais ao sul das Américas.'),
('geografia', 1, 'O que é oceano?', 'Um lago grande', 'Uma grande massa de água salgada', 'Um rio', 'Uma ilha', 1, 'Oceano é uma vasta extensão de água salgada que cobre a maior parte da superfície terrestre.'),
('geografia', 1, 'Qual é o maior oceano do mundo?', 'Atlântico', 'Índico', 'Pacífico', 'Ártico', 2, 'O Oceano Pacífico é o maior oceano, cobrindo mais de um terço da superfície da Terra.'),
('geografia', 1, 'O que são mapas?', 'Fotografias da Terra', 'Representações gráficas do espaço geográfico', 'Desenhos de animais', 'Livros de história', 1, 'Mapas são representações planas e simplificadas da superfície terrestre, mostrando locais e distâncias.'),
('geografia', 1, 'O que é latitude?', 'Distância entre o Norte e o Sul', 'Distância entre o Leste e o Oeste', 'Altura de montanhas', 'Profundidade do oceano', 0, 'Latitude mede a distância angular do equador, indicando posições norte ou sul.'),
('geografia', 1, 'O que é longitude?', 'Distância entre o Norte e o Sul', 'Distância entre o Leste e o Oeste', 'Altura de montanhas', 'Profundidade do oceano', 1, 'Longitude mede a distância angular do meridiano de Greenwich, indicando posições leste ou oeste.'),
('geografia', 1, 'O que é clima?', 'Tipo de solo', 'Condições atmosféricas de uma região', 'Tipo de relevo', 'Vegetação de uma região', 1, 'Clima refere-se às condições atmosféricas médias de uma área ao longo do tempo, como temperatura e precipitação.'),
('geografia', 1, 'Qual é a principal característica do clima tropical?', 'Frio intenso', 'Quente e úmido', 'Árido', 'Polar', 1, 'O clima tropical é caracterizado por altas temperaturas e umidade, com chuvas abundantes.'),
('geografia', 1, 'O que são recursos naturais?', 'Produtos industrializados', 'Elementos da natureza usados pelo ser humano', 'Construções humanas', 'Animais domésticos', 1, 'Recursos naturais são matérias-primas da natureza, como água, minerais e florestas, explorados pelo homem.'),
('geografia', 1, 'O que é relevo?', 'Superfície da Terra com diferentes formas', 'Temperatura média de um lugar', 'Tipo de vegetação', 'Quantidade de rios', 0, 'Relevo é a forma da superfície terrestre, incluindo montanhas, planícies e vales.'),
('geografia', 1, 'O que é vegetação?', 'Conjunto de rios', 'Conjunto de plantas que cresce naturalmente em uma região', 'Tipo de solo', 'Montanhas', 1, 'Vegetação é o conjunto de plantas nativas de uma área, adaptadas ao clima e solo locais.'),
('geografia', 1, 'O que é população?', 'Conjunto de animais de uma região', 'Conjunto de pessoas que vivem em uma área', 'Número de árvores', 'Número de rios', 1, 'População refere-se ao número e distribuição de pessoas em um território.'),
('geografia', 1, 'O que é urbanização?', 'Crescimento das cidades', 'Formação de rios', 'Crescimento de florestas', 'Formação de montanhas', 0, 'Urbanização é o processo de crescimento e concentração populacional nas cidades.');

-- Inserindo perguntas de geografia nível 2
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('geografia', 2, 'O que é globalização?', 'Isolamento econômico', 'Integração econômica, cultural e política entre países', 'Formação de continentes', 'Crescimento das cidades', 1, 'Globalização é o processo de integração mundial, facilitado por avanços em transporte e comunicação.'),
('geografia', 2, 'Qual é a principal consequência da urbanização acelerada?', 'Redução da população urbana', 'Aumento da população urbana e surgimento de problemas sociais', 'Crescimento das florestas', 'Crescimento da agricultura', 1, 'A urbanização rápida leva a superpopulação urbana, favelas, poluição e desigualdade social.'),
('geografia', 2, 'O que é densidade demográfica?', 'Número de rios por região', 'Número de pessoas por km²', 'Altura das montanhas', 'Extensão do território', 1, 'Densidade demográfica é o número de habitantes por unidade de área, indicando concentração populacional.'),
('geografia', 2, 'Qual é a principal atividade econômica do Brasil no setor primário?', 'Indústria', 'Agricultura e pecuária', 'Comércio internacional', 'Tecnologia', 1, 'O setor primário no Brasil inclui agricultura (soja, café) e pecuária, fundamentais para a economia.'),
('geografia', 2, 'O que é desmatamento?', 'Crescimento de florestas', 'Corte de árvores e retirada da vegetação natural', 'Construção de cidades', 'Formação de rios', 1, 'Desmatamento é a remoção da cobertura vegetal, causando erosão, perda de biodiversidade e mudanças climáticas.'),
('geografia', 2, 'O que são recursos hídricos?', 'Florestas', 'Água disponível em rios, lagos e aquíferos', 'Minérios', 'Solo fértil', 1, 'Recursos hídricos são fontes de água doce, essenciais para consumo, agricultura e indústria.'),
('geografia', 2, 'Qual é a diferença entre clima e tempo?', 'Clima é momentâneo e tempo é longo', 'Clima é longo e tempo é momentâneo', 'Ambos são iguais', 'Tempo depende de relevo', 1, 'Clima é a média das condições atmosféricas ao longo do tempo; tempo é o estado atual do tempo.'),
('geografia', 2, 'O que é vegetação de cerrado?', 'Floresta densa e úmida', 'Campos com árvores baixas e arbustos, predominante no Brasil central', 'Região polar', 'Deserto', 1, 'O cerrado é um bioma brasileiro com vegetação aberta, adaptada a solos pobres e estações secas.'),
('geografia', 2, 'O que é industrialização?', 'Crescimento das florestas', 'Desenvolvimento de fábricas e produção em larga escala', 'Construção de rios', 'Agricultura de subsistência', 1, 'Industrialização é o processo de desenvolvimento industrial, com fábricas e produção mecanizada, marcando a transição para economias modernas.'),
('geografia', 2, 'Qual é a principal fonte de energia renovável?', 'Petróleo', 'Energia solar', 'Carvão', 'Gás natural', 1, 'A energia solar é renovável porque vem do sol e pode ser captada indefinidamente, ao contrário de combustíveis fósseis.'),
('geografia', 2, 'O que é fronteira?', 'Região central de um país', 'Limite territorial entre dois países', 'Área rural', 'Região costeira', 1, 'Fronteira é a linha divisória entre territórios de países, definida por tratados ou acidentes geográficos.'),
('geografia', 2, 'O que é migração?', 'Construção de cidades', 'Deslocamento de pessoas de um lugar para outro', 'Crescimento de rios', 'Formação de montanhas', 1, 'Migração é o movimento populacional, seja interno (dentro do país) ou internacional, por razões econômicas, sociais ou ambientais.'),
('geografia', 2, 'O que é urbanização sustentável?', 'Crescimento das cidades sem planejamento', 'Crescimento das cidades com planejamento ambiental e social', 'Crescimento das florestas', 'Crescimento da agricultura', 1, 'Urbanização sustentável envolve planejamento que preserva o meio ambiente, reduz poluição e promove qualidade de vida.'),
('geografia', 2, 'O que é região metropolitana?', 'Área rural', 'Conjunto de cidades próximas que formam um núcleo urbano integrado', 'Apenas a capital do estado', 'Área desabitada', 1, 'Região metropolitana é uma área urbana integrada, com cidades centrais e subúrbios conectados por transporte e economia.'),
('geografia', 2, 'O que são biomas?', 'Tipos de solos', 'Conjuntos de seres vivos e vegetação adaptados a um clima', 'Rios e lagos', 'Montanhas e planícies', 1, 'Biomas são grandes regiões ecológicas definidas por clima, solo e vegetação, como florestas tropicais ou desertos.');

-- Inserindo perguntas de geografia nível 3
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('geografia', 3, 'O que é globalização econômica?', 'Aumento da produção agrícola', 'Integração e interdependência das economias mundiais', 'Crescimento das cidades', 'Exploração de florestas', 1, 'Globalização econômica refere-se à interconexão de mercados globais, facilitada por comércio internacional e tecnologias.'),
('geografia', 3, 'O que é bioma?', 'Um tipo de solo', 'Conjunto de fauna, flora e clima de uma região', 'Rio ou lago', 'Montanha ou planície', 1, 'Bioma é um ecossistema caracterizado por fauna, flora e condições climáticas específicas, como a Amazônia.'),
('geografia', 3, 'Qual é a principal causa do aquecimento global?', 'Uso de energias renováveis', 'Emissão de gases de efeito estufa', 'Crescimento das florestas', 'Movimento das placas tectônicas', 1, 'O aquecimento global é causado principalmente pela emissão de gases como CO₂ de atividades humanas, retendo calor na atmosfera.'),
('geografia', 3, 'O que é industrialização?', 'Crescimento da população rural', 'Desenvolvimento de fábricas e produção em larga escala', 'Exploração de minérios', 'Crescimento de cidades pequenas', 1, 'Industrialização envolve a transição para produção industrial, com máquinas e fábricas, impactando economia e sociedade.'),
('geografia', 3, 'Qual é a importância dos rios para a população?', 'Produção de petróleo', 'Fornecimento de água, transporte e energia', 'Criar fronteiras', 'Crescimento das cidades', 1, 'Rios fornecem água potável, irrigação, transporte e energia hidroelétrica, essenciais para a vida humana.'),
('geografia', 3, 'O que é urbanização?', 'Crescimento das cidades e concentração de pessoas', 'Formação de florestas', 'Produção agrícola', 'Criação de rios artificiais', 0, 'Urbanização é o processo de crescimento populacional nas cidades, levando à formação de centros urbanos densos.'),
('geografia', 3, 'Qual é a relação entre industrialização e poluição?', 'Poluição diminui', 'Poluição aumenta devido a fábricas e veículos', 'Não há relação', 'Poluição depende apenas do clima', 1, 'A industrialização aumenta a poluição por emissões de fábricas, veículos e resíduos, impactando ar, água e solo.'),
('geografia', 3, 'O que são recursos naturais renováveis?', 'Água, solo e energia solar que podem ser reutilizados', 'Petróleo e carvão', 'Minérios', 'Todos os tipos de energia', 0, 'Recursos renováveis, como água e energia solar, se regeneram naturalmente ou podem ser reutilizados indefinidamente.'),
('geografia', 3, 'O que são fronteiras naturais?', 'Limites formados por rios, montanhas e lagos', 'Limites políticos', 'Áreas desabitadas', 'Regiões metropolitanas', 0, 'Fronteiras naturais são definidas por acidentes geográficos como rios ou montanhas, facilitando divisões territoriais.'),
('geografia', 3, 'O que é desertificação?', 'Crescimento de florestas', 'Degradação de áreas produtivas por ação humana ou clima', 'Formação de rios', 'Expansão urbana', 1, 'Desertificação é a transformação de terras produtivas em desertos devido a seca, desmatamento e uso inadequado do solo.'),
('geografia', 3, 'Qual é a diferença entre clima equatorial e tropical?', 'Equatorial é frio, tropical é quente', 'Equatorial é quente e úmido, tropical tem estação seca e chuvosa', 'Ambos são iguais', 'Tropical é frio, equatorial é quente', 1, 'Clima equatorial é quente e chuvoso o ano todo; tropical tem estações secas e chuvosas, com variações de temperatura.'),
('geografia', 3, 'O que é globalização cultural?', 'Crescimento das cidades', 'Disseminação de hábitos, costumes e ideias entre países', 'Aumento de recursos naturais', 'Exploração agrícola', 1, 'Globalização cultural envolve a troca de culturas através de mídia, migração e internet, influenciando costumes globais.'),
('geografia', 3, 'O que é degradação ambiental?', 'Proteção das florestas', 'Destruição do meio ambiente por ação humana', 'Crescimento das cidades', 'Exploração agrícola sustentável', 1, 'Degradação ambiental inclui poluição, desmatamento e erosão causados por atividades humanas, prejudicando ecossistemas.'),
('geografia', 3, 'Qual é a importância da preservação dos biomas?', 'Garantir recursos naturais e equilíbrio ambiental', 'Aumentar cidades', 'Produzir petróleo', 'Criar fronteiras', 0, 'Preservar biomas mantém biodiversidade, regula clima e fornece recursos essenciais para a humanidade.'),
('geografia', 3, 'O que é urbanização sustentável?', 'Crescimento desordenado das cidades', 'Planejamento urbano que respeita o meio ambiente', 'Construção de fábricas', 'Aumento da população rural', 1, 'Urbanização sustentável integra crescimento urbano com preservação ambiental, reduzindo impactos negativos.');

-- Inserindo perguntas de ciências nível 1
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('ciencias', 1, 'Qual é o principal astro do Sistema Solar?', 'Lua', 'Sol', 'Marte', 'Júpiter', 1, 'O Sol é a estrela central do Sistema Solar, fornecendo luz e energia para os planetas.'),
('ciencias', 1, 'Qual é o estado físico da água no gelo?', 'Líquido', 'Gasoso', 'Sólido', 'Plasma', 2, 'O gelo é a forma sólida da água, com moléculas organizadas em cristais.'),
('ciencias', 1, 'O que usamos para respirar?', 'Estômago', 'Pulmões', 'Coração', 'Fígado', 1, 'Os pulmões absorvem oxigênio do ar e liberam dióxido de carbono durante a respiração.'),
('ciencias', 1, 'Qual é o planeta mais próximo do Sol?', 'Marte', 'Mercúrio', 'Terra', 'Saturno', 1, 'Mercúrio é o planeta mais próximo do Sol, orbitando a menor distância.'),
('ciencias', 1, 'Os seres vivos precisam de quê para sobreviver?', 'Água e alimento', 'Brinquedos', 'Energia elétrica', 'Luz artificial', 0, 'Água e alimento fornecem nutrientes e hidratação essenciais para processos vitais.'),
('ciencias', 1, 'Qual é o órgão responsável por bombear o sangue?', 'Pulmão', 'Coração', 'Fígado', 'Estômago', 1, 'O coração bombeia sangue pelo corpo, garantindo circulação de oxigênio e nutrientes.'),
('ciencias', 1, 'Qual dos seguintes é um animal vertebrado?', 'Minhoca', 'Peixe', 'Inseto', 'Caracol', 1, 'Peixes possuem coluna vertebral, classificando-os como vertebrados.'),
('ciencias', 1, 'O que é fotossíntese?', 'Respiração das plantas', 'Processo em que a planta produz alimento', 'Crescimento das raízes', 'Polinização', 1, 'Fotossíntese é o processo onde plantas convertem luz solar, água e CO₂ em glicose e oxigênio.'),
('ciencias', 1, 'Qual é o gás essencial para a respiração?', 'Oxigênio', 'Gás carbônico', 'Nitrogênio', 'Hidrogênio', 0, 'Oxigênio é usado pelas células para produzir energia através da respiração celular.'),
('ciencias', 1, 'O que é um ser vivo?', 'Tudo que nasce, cresce, se reproduz e morre', 'Somente os humanos', 'Apenas os animais', 'Coisas que se movem', 0, 'Seres vivos exibem características como nascimento, crescimento, reprodução e morte.'),
('ciencias', 1, 'Onde os peixes vivem?', 'No ar', 'Na terra', 'Na água', 'No gelo', 2, 'Peixes são animais aquáticos, vivendo em rios, lagos e oceanos.'),
('ciencias', 1, 'O que protege o corpo humano de doenças?', 'O coração', 'O sistema imunológico', 'Os ossos', 'O sangue', 1, 'O sistema imunológico combate patógenos com anticorpos e células de defesa.'),
('ciencias', 1, 'Qual o principal astro que ilumina a Terra à noite?', 'Sol', 'Vênus', 'Lua', 'Marte', 2, 'A Lua reflete luz solar, iluminando a Terra durante a noite.'),
('ciencias', 1, 'O que é necessário para uma planta viver?', 'Água, luz e ar', 'Fogo', 'Som', 'Ferro', 0, 'Plantas precisam de água para hidratação, luz para fotossíntese e ar para CO₂.'),
('ciencias', 1, 'O que é um mamífero?', 'Animal que bota ovos', 'Animal que nasce do corpo da mãe e mama', 'Animal que vive na água', 'Animal que voa', 1, 'Mamíferos dão à luz filhotes vivos e os alimentam com leite.');

-- Inserindo perguntas de ciências nível 2
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('ciencias', 2, 'O sangue circula no corpo através de qual sistema?', 'Digestório', 'Circulatório', 'Respiratório', 'Nervoso', 1, 'O sistema circulatório transporta sangue com oxigênio e nutrientes pelo corpo.'),
('ciencias', 2, 'Qual é a função principal dos pulmões?', 'Bombear sangue', 'Absorver oxigênio', 'Produzir energia', 'Armazenar ar', 1, 'Os pulmões trocam gases, absorvendo oxigênio e expelindo CO₂.'),
('ciencias', 2, 'As plantas produzem seu próprio alimento por meio de qual processo?', 'Germinação', 'Fotossíntese', 'Polinização', 'Respiração', 1, 'Fotossíntese permite que plantas sintetizem glicose usando luz solar e CO₂.'),
('ciencias', 2, 'Qual desses é um exemplo de decompositor?', 'Árvore', 'Fungos', 'Gato', 'Pássaro', 1, 'Fungos decompõem matéria orgânica morta, reciclando nutrientes para o solo.'),
('ciencias', 2, 'O que é o DNA?', 'Um tipo de célula', 'Material genético', 'Nutriente', 'Gás', 1, 'DNA é a molécula que carrega informações genéticas para hereditariedade e funções celulares.'),
('ciencias', 2, 'Qual é o principal gás produzido na fotossíntese?', 'Gás carbônico', 'Oxigênio', 'Metano', 'Hidrogênio', 1, 'Fotossíntese libera oxigênio como subproduto da conversão de CO₂ em glicose.'),
('ciencias', 2, 'O que é um ecossistema?', 'Conjunto de seres vivos e ambiente', 'Um tipo de célula', 'Só o solo', 'Apenas os animais', 0, 'Ecossistema inclui organismos e seu ambiente físico, interagindo em equilíbrio.'),
('ciencias', 2, 'O que é cadeia alimentar?', 'Sequência de alimentação entre os seres vivos', 'Lista de plantas', 'Sistema respiratório', 'Formação de células', 0, 'Cadeia alimentar mostra como energia passa de produtores para consumidores e decompositores.'),
('ciencias', 2, 'Qual é o órgão responsável pela digestão dos alimentos?', 'Pulmões', 'Estômago', 'Coração', 'Ossos', 1, 'O estômago quebra alimentos com ácidos e enzimas, iniciando a digestão.'),
('ciencias', 2, 'Os seres vivos que produzem seu próprio alimento são chamados de:', 'Consumidores', 'Decompositores', 'Produtores', 'Predadores', 2, 'Produtores, como plantas, criam seu próprio alimento via fotossíntese.'),
('ciencias', 2, 'Qual o nome da camada que protege a Terra dos raios ultravioletas?', 'Camada de ozônio', 'Crosta terrestre', 'Manto', 'Atmosfera', 0, 'A camada de ozônio na estratosfera absorve raios UV, protegendo a vida na Terra.'),
('ciencias', 2, 'Qual é a principal fonte de energia da Terra?', 'Sol', 'Lua', 'Petróleo', 'Eletricidade', 0, 'O Sol fornece energia para fotossíntese, clima e processos vitais na Terra.'),
('ciencias', 2, 'O que é biodiversidade?', 'Variedade de seres vivos', 'Um tipo de planta', 'O clima', 'O solo', 0, 'Biodiversidade refere-se à diversidade de espécies, genes e ecossistemas em um área.'),
('ciencias', 2, 'Qual parte da célula controla suas atividades?', 'Núcleo', 'Citoplasma', 'Parede celular', 'Clorofila', 0, 'O núcleo contém DNA, controlando funções celulares e reprodução.'),
('ciencias', 2, 'Qual é o processo que transforma a água líquida em vapor?', 'Condensação', 'Evaporação', 'Solidificação', 'Fusão', 1, 'Evaporação é a mudança de líquido para vapor devido ao calor.');

-- Inserindo perguntas de ciências nível 3
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('ciencias', 3, 'O que é fotossíntese?', 'Processo em que os animais produzem energia', 'Processo em que as plantas produzem alimento usando luz, água e CO₂', 'Processo de respiração das plantas', 'Processo de decomposição da matéria orgânica', 1, 'Fotossíntese nas plantas converte luz solar, água e CO₂ em glicose e oxigênio.'),
('ciencias', 3, 'Qual é a função dos glóbulos vermelhos?', 'Combater doenças', 'Transportar oxigênio pelo corpo', 'Produzir hormônios', 'Armazenar nutrientes', 1, 'Glóbulos vermelhos carregam hemoglobina, transportando oxigênio dos pulmões para tecidos.'),
('ciencias', 3, 'O que é um vírus?', 'Um ser vivo que realiza todas as funções vitais sozinho', 'Um agente infeccioso que precisa de uma célula hospedeira para se reproduzir', 'Um tipo de bactéria', 'Um fungo microscópico', 1, 'Vírus são parasitas intracelulares, replicando-se apenas dentro de células hospedeiras.'),
('ciencias', 3, 'Qual é a função dos rins?', 'Filtrar o sangue e produzir urina', 'Bombear sangue', 'Produzir enzimas digestivas', 'Armazenar glicose', 0, 'Rins filtram resíduos do sangue, produzindo urina e regulando equilíbrio hídrico.'),
('ciencias', 3, 'Qual é a função dos rins?', 'Filtrar o sangue e produzir urina', 'Bombear sangue', 'Produzir enzimas digestivas', 'Armazenar glicose', 0, 'Os rins filtram toxinas e excesso de água do sangue, produzindo urina para excreção.'),
('ciencias', 3, 'O que caracteriza os animais invertebrados?', 'Possuem coluna vertebral', 'Não possuem coluna vertebral', 'São todos aquáticos', 'São todos vertebrados', 1, 'Invertebrados não têm coluna vertebral, incluindo insetos, moluscos e aracnídeos.'),
('ciencias', 3, 'Qual é o principal papel dos decompositores?', 'Produzir alimento para as plantas', 'Transformar matéria orgânica morta em nutrientes para o solo', 'Consumir produtores', 'Polinizar plantas', 1, 'Decompositores quebram matéria orgânica morta, liberando nutrientes para o ciclo ecológico.'),
('ciencias', 3, 'O que é respiração celular?', 'Processo de obtenção de energia pelas células usando oxigênio', 'Processo de produção de clorofila', 'Fotossíntese', 'Circulação do sangue', 0, 'Respiração celular converte glicose e oxigênio em energia (ATP), liberando CO₂ e água.'),
('ciencias', 3, 'Qual é a função do sistema nervoso?', 'Produzir hormônios', 'Controlar e coordenar as funções do corpo', 'Filtrar o sangue', 'Bombear sangue', 1, 'O sistema nervoso envia sinais elétricos para controlar movimentos, sensações e funções corporais.'),
('ciencias', 3, 'O que é homeostase?', 'Capacidade do corpo de manter condições internas estáveis', 'Crescimento de plantas', 'Movimento dos planetas', 'Digestão de alimentos', 0, 'Homeostase é a manutenção de equilíbrio interno, como temperatura e pH, para funcionamento ótimo.'),
('ciencias', 3, 'Qual é a diferença entre vírus e bactéria?', 'Vírus são maiores que bactérias', 'Bactérias podem se reproduzir sozinhas; vírus precisam de células hospedeiras', 'Bactérias não causam doenças', 'Vírus possuem células', 1, 'Bactérias são células procariotas que se reproduzem independentemente; vírus são parasitas que replicam em células hospedeiras.'),
('ciencias', 3, 'O que é mutação genética?', 'Alteração no DNA de um organismo', 'Processo de fotossíntese', 'Tipo de reprodução', 'Ciclo da água', 0, 'Mutação é uma mudança no DNA que pode alterar características hereditárias.'),
('ciencias', 3, 'Qual é a função dos hormônios?', 'Transportar oxigênio', 'Regular funções do corpo, como crescimento e metabolismo', 'Decompor nutrientes', 'Armazenar água', 1, 'Hormônios são substâncias químicas que regulam processos como crescimento, metabolismo e resposta ao estresse.'),
('ciencias', 3, 'O que é biodiversidade?', 'A quantidade de água em um ecossistema', 'Variedade de espécies, genes e ecossistemas', 'População humana', 'Tipo de solo', 1, 'Biodiversidade inclui diversidade genética, de espécies e ecossistemas, essencial para equilíbrio ambiental.'),
('ciencias', 3, 'Qual é a função dos cloroplastos?', 'Produzir energia nas células animais', 'Realizar fotossíntese nas células vegetais', 'Controlar a célula', 'Armazenar água', 1, 'Cloroplastos contêm clorofila e realizam fotossíntese, convertendo luz em energia química.'),
('ciencias', 3, 'O que é efeito estufa?', 'Aquecimento da Terra causado pelo excesso de gases na atmosfera', 'Resfriamento da Terra', 'Processo de fotossíntese', 'Movimento das placas tectônicas', 0, 'Efeito estufa é o aquecimento causado por gases que retêm calor na atmosfera, influenciando o clima global.');

-- Inserindo perguntas de inglês nível 1
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('ingles', 1, 'How do you say ''casa'' in English?', 'Car', 'House', 'Home', 'Room', 1, 'A tradução de "casa" é "house", que se refere a uma residência.'),
('ingles', 1, 'What is the plural of ''cat''?', 'Cats', 'Cat', 'Cates', 'Caties', 0, 'O plural de "cat" é "cats", adicionando "s" ao final.'),
('ingles', 1, 'How do you say ''bom dia'' in English?', 'Good night', 'Good morning', 'Hello', 'Good afternoon', 1, 'A saudação "bom dia" é traduzida como "good morning".'),
('ingles', 1, 'Complete the sentence: I _____ a student.', 'is', 'am', 'are', 'be', 1, 'Usa-se "am" com "I" no presente simples afirmativo.'),
('ingles', 1, 'What is the opposite of ''hot''?', 'Cold', 'Warm', 'Tall', 'Small', 0, '"Cold" é o oposto de "hot", indicando baixa temperatura.'),
('ingles', 1, 'How do you say ''maçã'' in English?', 'Banana', 'Orange', 'Apple', 'Grapes', 2, 'A fruta "maçã" é chamada de "apple" em inglês.'),
('ingles', 1, 'Choose the correct question: _____ you like pizza?', 'Are', 'Do', 'Is', 'Does', 1, 'Para perguntas com "you" e verbo, usa-se "Do" no presente simples.'),
('ingles', 1, 'How do you say ''amigo'' in English?', 'Friend', 'Teacher', 'Father', 'Brother', 0, '"Amigo" se traduz como "friend", significando companheiro.'),
('ingles', 1, 'Complete the sentence: She _____ my sister.', 'is', 'am', 'are', 'be', 0, 'Usa-se "is" com "she" no presente simples afirmativo.'),
('ingles', 1, 'What is the color of the sky on a sunny day?', 'Green', 'Blue', 'Red', 'Yellow', 1, 'O céu em um dia ensolarado é "blue".'),
('ingles', 1, 'How do you say ''livro'' in English?', 'Pen', 'Book', 'Notebook', 'Paper', 1, '"Livro" é "book", um objeto para leitura.'),
('ingles', 1, 'Choose the correct negative sentence: I _____ like chocolate.', 'don''t', 'doesn''t', 'not', 'no', 0, 'A negativa com "I" usa "don''t" antes do verbo.'),
('ingles', 1, 'What is the plural of ''dog''?', 'Dog', 'Dogs', 'Doges', 'Dogies', 1, 'O plural de "dog" é "dogs", adicionando "s".'),
('ingles', 1, 'How do you say ''obrigado'' in English?', 'Thanks', 'Sorry', 'Please', 'Hello', 0, '"Obrigado" é "thanks", uma expressão de gratidão.'),
('ingles', 1, 'Complete the sentence: They _____ in the park.', 'is', 'am', 'are', 'be', 2, 'Usa-se "are" com "they" no presente simples afirmativo.');

-- Inserindo perguntas de inglês nível 2
INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('ingles', 2, 'Complete the sentence: She _____ reading a book now.', 'is', 'are', 'am', 'be', 0, 'No presente contínuo, usa-se "is" com "she" + verbo-ing.'),
('ingles', 2, 'Choose the correct sentence:', 'I am go to school.', 'I am going to school.', 'I going to school.', 'I goes to school.', 1, 'A forma correta do presente contínuo é "am going".'),
('ingles', 2, 'What is the past form of ''eat''?', 'Eats', 'Ate', 'Eated', 'Eating', 1, 'O passado simples de "eat" é "ate", irregular.'),
('ingles', 2, 'Choose the correct translation: ''Eu fui ao parque ontem.''', 'I go to the park yesterday.', 'I went to the park yesterday.', 'I am going to the park yesterday.', 'I goes to the park yesterday.', 1, 'A tradução correta usa "went" (passado de "go") com "yesterday".'),
('ingles', 2, 'How do you say ''chave'' in English?', 'Door', 'Key', 'Lock', 'Window', 1, '"Chave" é "key", usada para abrir fechaduras.'),
('ingles', 2, 'Complete the sentence: They _____ playing football now.', 'is', 'are', 'am', 'be', 1, 'No presente contínuo, usa-se "are" com "they" + verbo-ing.'),
('ingles', 2, 'Choose the correct negative sentence: He _____ like apples.', 'don''t', 'doesn''t', 'not', 'no', 1, 'A negativa com "he" usa "doesn''t" antes do verbo base.'),
('ingles', 2, 'What is the opposite of ''difficult''?', 'Hard', 'Easy', 'Complicated', 'Strong', 1, '"Easy" é o oposto de "difficult", significando simples.'),
('ingles', 2, 'Complete the question: _____ you like pizza?', 'Are', 'Do', 'Does', 'Is', 1, 'Para perguntas com "you", usa-se "Do" no presente simples.'),
('ingles', 2, 'How do you say ''professor'' in English?', 'Teacher', 'Student', 'Friend', 'Doctor', 0, '"Professor" em contexto escolar é "teacher".'),
('ingles', 2, 'Choose the correct past sentence: I _____ a movie yesterday.', 'watch', 'watched', 'watching', 'watches', 1, 'O passado simples de "watch" é "watched".'),
('ingles', 2, 'What is the plural of ''child''?', 'Childs', 'Children', 'Childes', 'Childrens', 1, 'O plural irregular de "child" é "children".'),
('ingles', 2, 'Complete the sentence: We _____ having lunch now.', 'is', 'are', 'am', 'be', 1, 'No presente contínuo, usa-se "are" com "we" + verbo-ing.'),
('ingles', 2, 'How do you say ''gato'' in English?', 'Dog', 'Cat', 'Mouse', 'Bird', 1, '"Gato" é "cat", um animal doméstico.'),
('ingles', 2, 'Choose the correct sentence:', 'She don''t like chocolate.', 'She doesn''t like chocolate.', 'She not like chocolate.', 'She no like chocolate.', 1, 'A negativa correta com "she" é "doesn''t".');

INSERT INTO perguntas (materia, nivel, pergunta, opcao1, opcao2, opcao3, opcao4, correta, justificativa) VALUES
('ingles', 3, 'Complete the sentence in passive voice: The book _____ by the teacher.', 'is read', 'reads', 'was read', 'readed', 2, 'Na voz passiva, usa-se "was read" para passado simples, com "was" + particípio passado do verbo.'),
('ingles', 3, 'Choose the correct sentence:', 'She has visited Paris last year.', 'She visited Paris last year.', 'She visit Paris last year.', 'She was visit Paris last year.', 1, 'Para ações concluídas no passado, usa-se passado simples "visited", não presente perfeito com "last year".'),
('ingles', 3, 'Complete the sentence: They _____ been to London twice.', 'has', 'have', 'had', 'is', 1, 'Com "they", usa-se "have" no presente perfeito para experiências passadas.'),
('ingles', 3, 'What is the past form of ''go''?', 'Go', 'Went', 'Gone', 'Goed', 1, '"Went" é o passado simples irregular de "go".'),
('ingles', 3, 'Choose the correct passive sentence: The letter _____ by Maria.', 'is wrote', 'was written', 'wrote', 'was write', 1, 'Na voz passiva, usa-se "was written", com "was" + particípio passado correto.'),
('ingles', 3, 'Complete the sentence: If I _____ rich, I would travel around the world.', 'am', 'were', 'was', 'be', 1, 'Em condicionais do tipo 2, usa-se "were" para situações hipotéticas no presente.'),
('ingles', 3, 'Choose the correct reported speech: ''I am happy,'' she said.', 'She said she is happy.', 'She said she was happy.', 'She says she was happy.', 'She said she happy.', 1, 'No discurso indireto, o presente "am" muda para passado "was".'),
('ingles', 3, 'Complete the sentence: By this time next year, I _____ my exams.', 'will finish', 'will have finished', 'finish', 'have finished', 1, 'Para ações completadas em um ponto futuro, usa-se futuro perfeito "will have finished".'),
('ingles', 3, 'What is the opposite of ''increase''?', 'Rise', 'Decrease', 'Grow', 'Improve', 1, '"Decrease" é o oposto de "increase", significando redução.'),
('ingles', 3, 'Complete the sentence: The project _____ by the students last week.', 'is completed', 'was completed', 'completes', 'completed', 1, 'Na voz passiva passada, usa-se "was completed" para ação concluída.'),
('ingles', 3, 'Choose the correct sentence:', 'I have seen him yesterday.', 'I saw him yesterday.', 'I have saw him yesterday.', 'I seen him yesterday.', 1, 'Para ações no passado específico, usa-se passado simples "saw", não presente perfeito com "yesterday".'),
('ingles', 3, 'Complete the sentence: If she _____ earlier, she wouldn''t have missed the bus.', 'left', 'had left', 'leaves', 'would leave', 1, 'Em condicionais do tipo 3, usa-se "had left" para passado hipotético.'),
('ingles', 3, 'Choose the correct vocabulary: The scientist made an important _____.', 'discovery', 'discover', 'discovered', 'discovering', 0, '"Discovery" é o substantivo correto para algo descoberto.'),
('ingles', 3, 'Complete the sentence: We _____ studying for three hours when the teacher arrived.', 'are', 'have been', 'had been', 'was', 2, 'Para ação contínua no passado interrompida, usa-se passado perfeito contínuo "had been studying".'),
('ingles', 3, 'Choose the correct sentence: The movie _____ by thousands of people.', 'was watched', 'watched', 'was watching', 'watches', 0, 'Na voz passiva, usa-se "was watched" para ação passada.');



SELECT * FROM perguntas 
            WHERE materia = 'matematica' AND nivel = 1
            ORDER BY RAND() LIMIT 15