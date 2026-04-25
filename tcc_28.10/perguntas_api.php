<?php
ini_set('display_errors', 1);
error_reporting(E_ALL);

header('Content-Type: application/json; charset=utf-8');

include("conexao.php");

if ($_SERVER['REQUEST_METHOD'] == 'GET') {

    $materia = $_GET['materia'] ?? '';
    $nivel = $_GET['nivel'] ?? 1;

    // Verificar se a matéria e nível são válidos
    if (empty($materia) || !is_numeric($nivel)) {
        echo json_encode(['erro' => 'Parâmetros inválidos']);
        exit;
    }

    // Buscar perguntas aleatórias
    $sql = "SELECT * FROM perguntas 
            WHERE materia = ? AND nivel = ?
            ORDER BY RAND() LIMIT 15";

    $stmt = $conexao->prepare($sql);

    if ($stmt === false) {
        echo json_encode(["erro" => "Erro ao preparar consulta"]);
        exit;
    }

    $stmt->bind_param("si", $materia, $nivel);
    $stmt->execute();
    $result = $stmt->get_result();

    $perguntas = [];

    while ($row = $result->fetch_assoc()) {
        $perguntas[] = [
            'id' => $row['id'],
            'pergunta' => $row['pergunta'],
            'opcoes' => [
                $row['opcao1'],
                $row['opcao2'],
                $row['opcao3'],
                $row['opcao4']
            ],
            'resposta_correta' => $row['correta'],
            'justificativa' => $row['justificativa']
        ];
    }

    echo json_encode($perguntas, JSON_UNESCAPED_UNICODE);
    exit;
}
?>
