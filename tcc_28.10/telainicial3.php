<!DOCTYPE html>
<html lang="pt-BR">
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz Ensino Fundamental 2</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #a464dc, #0d4cab );
            color: #333;
            min-height: 100vh;
            padding: 20px;
            transition: all 0.3s ease;
        }

        /* Esquemas de Contraste */
        
        /* 1. Alto Contraste Preto/Branco (Para baixa visão severa) */
        body.contrast-black-white {
            background: #000000 !important;
            color: #FFFFFF !important;
        }

        body.contrast-black-white .container {
            background: #000000 !important;
            border: 3px solid #FFFFFF !important;
        }

        body.contrast-black-white .subject-card,
        body.contrast-black-white .level-card,
        body.contrast-black-white .option {
            background: #000000 !important;
            color: #FFFFFF !important;
            border: 2px solid #FFFFFF !important;
        }

        body.contrast-black-white .btn {
            background: #FFFFFF !important;
            color: #000000 !important;
            border: 2px solid #FFFFFF !important;
        }

        body.contrast-black-white .correct {
            color: #00FF00 !important;
            font-weight: bold;
        }

        body.contrast-black-white .wrong {
            color: #FF0000 !important;
            font-weight: bold;
        }

        body.contrast-black-white .option.correct {
            background: #003300 !important;
            border-color: #00FF00 !important;
            color: #FFFFFF !important;
        }

        body.contrast-black-white .option.incorrect {
            background: #330000 !important;
            border-color: #FF0000 !important;
            color: #FFFFFF !important;
        }

        /* 2. Contraste Amarelo/Preto (Para fotossensibilidade) */
        body.contrast-yellow-black {
            background: #000000 !important;
            color: #FFFF00 !important;
        }

        body.contrast-yellow-black .container {
            background: #000000 !important;
            border: 3px solid #FFFF00 !important;
        }

        body.contrast-yellow-black .subject-card,
        body.contrast-yellow-black .level-card,
        body.contrast-yellow-black .option {
            background: #000000 !important;
            color: #FFFF00 !important;
            border: 2px solid #FFFF00 !important;
        }

        body.contrast-yellow-black .btn {
            background: #FFFF00 !important;
            color: #000000 !important;
            border: 2px solid #FFFF00 !important;
        }

        body.contrast-yellow-black .correct {
            color: #00FF00 !important;
            font-weight: bold;
        }

        body.contrast-yellow-black .wrong {
            color: #FF0000 !important;
            font-weight: bold;
        }

        body.contrast-yellow-black .option.correct {
            background: #003300 !important;
            border-color: #00FF00 !important;
            color: #FFFFFF !important;
        }

        body.contrast-yellow-black .option.incorrect {
            background: #330000 !important;
            border-color: #FF0000 !important;
            color: #FFFFFF !important;
        }

        /* 3. Contraste Azul/Branco (Para daltonismo - Tritanopia) */
        body.contrast-blue-white {
            background: #000080 !important;
            color: #FFFFFF !important;
        }

        body.contrast-blue-white .container {
            background: #000080 !important;
            border: 3px solid #FFFFFF !important;
        }

        body.contrast-blue-white .subject-card,
        body.contrast-blue-white .level-card,
        body.contrast-blue-white .option {
            background: #000080 !important;
            color: #FFFFFF !important;
            border: 2px solid #FFFFFF !important;
        }

        body.contrast-blue-white .btn {
            background: #FFFFFF !important;
            color: #000080 !important;
            border: 2px solid #FFFFFF !important;
        }

        body.contrast-blue-white .correct {
            color: #00FFFF !important;
            font-weight: bold;
        }

        body.contrast-blue-white .wrong {
            color: #FF69B4 !important;
            font-weight: bold;
        }

        body.contrast-blue-white .option.correct {
            background: #004d4d !important;
            border-color: #00FFFF !important;
            color: #FFFFFF !important;
        }

        body.contrast-blue-white .option.incorrect {
            background: #4d004d !important;
            border-color: #FF69B4 !important;
            color: #FFFFFF !important;
        }

        /* 4. Modo Escuro Suave (Para sensibilidade à luz) */
        body.contrast-dark-mode {
            background: #1a1a1a !important;
            color: #e0e0e0 !important;
        }

        body.contrast-dark-mode .container {
            background: #2d2d2d !important;
            border: 2px solid #555 !important;
        }

        body.contrast-dark-mode .subject-card,
        body.contrast-dark-mode .level-card,
        body.contrast-dark-mode .option {
            background: #2d2d2d !important;
            color: #e0e0e0 !important;
            border: 2px solid #555 !important;
        }

        body.contrast-dark-mode .btn {
            background: #4FC3F7 !important;
            color: #000000 !important;
            border: 2px solid #4FC3F7 !important;
        }

        body.contrast-dark-mode .correct {
            color: #81C784 !important;
            font-weight: bold;
        }

        body.contrast-dark-mode .wrong {
            color: #E57373 !important;
            font-weight: bold;
        }

        body.contrast-dark-mode .option.correct {
            background: #1b5e20 !important;
            border-color: #81C784 !important;
            color: #FFFFFF !important;
        }

        body.contrast-dark-mode .option.incorrect {
            background: #b71c1c !important;
            border-color: #E57373 !important;
            color: #FFFFFF !important;
        }

        /* Tamanhos de fonte */
        body.font-small {
            font-size: 14px;
        }

        body.font-medium {
            font-size: 18px;
        }

        body.font-large {
            font-size: 22px;
        }

        body.font-xlarge {
            font-size: 26px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            overflow: hidden;
            transition: all 0.3s ease;
        }
        
        header {
            background: linear-gradient(135deg, #a464dc, #0d4cab );
            color: white;
            padding: 20px;
            text-align: center;
            position: relative;
        }

        .contrast-black-white header,
        .contrast-yellow-black header,
        .contrast-blue-white header,
        .contrast-dark-mode header {
            background: #000000 !important;
            border-bottom: 3px solid #FFFFFF;
        }

        .contrast-yellow-black header {
            border-bottom-color: #FFFF00;
        }

        .contrast-blue-white header {
            border-bottom-color: #FFFFFF;
        }

        .contrast-dark-mode header {
            background: #1a1a1a !important;
            border-bottom-color: #555;
        }

        .accessibility-panel {
            position: absolute;
            top: 10px;
            right: 10px;
            display: flex;
            gap: 10px;
        }

        .accessibility-btn {
            background: rgba(255, 255, 255, 0.2);
            border: 2px solid white;
            color: white;
            padding: 8px 12px;
            border-radius: 20px;
            cursor: pointer;
            font-size: 0.9rem;
            transition: all 0.3s ease;
        }

        .accessibility-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: scale(1.05);
        }
        
        h1 {
            font-size: 2.2rem;
            margin-bottom: 10px;
        }
        
        .subtitle {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        
        .content {
            padding: 30px;
        }
        
        .screen {
            display: none;
        }
        
        .active {
            display: block;
        }
        
        .subject-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        
        .subject-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            cursor: pointer;
            transition: transform 0.3s, box-shadow 0.3s;
            border: 2px solid transparent;
        }
        
        .subject-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
            border-color: #1a8cff;
        }
        
        .subject-icon {
            font-size: 2.5rem;
            margin-bottom: 10px;
        }

        .contrast-black-white .subject-icon,
        .contrast-yellow-black .subject-icon,
        .contrast-blue-white .subject-icon,
        .contrast-dark-mode .subject-icon {
            color: #FFFFFF !important;
        }

        .contrast-yellow-black .subject-icon {
            color: #FFFF00 !important;
        }
        
        .level-selector {
            display: flex;
            justify-content: space-between;
            margin-top: 30px;
        }
        
        .level-card {
            flex: 1;
            margin: 0 10px;
            background: white;
            border-radius: 10px;
            padding: 25px 15px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            cursor: pointer;
            transition: transform 0.3s, box-shadow 0.3s;
            border: 2px solid transparent;
        }
        
        .level-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
        }
        
        .level-1 {
            border-color: #4CAF50;
        }
        
        .level-2 {
            border-color: #FF9800;
        }
        
        .level-3 {
            border-color: #F44336;
        }
        
        .level-title {
            font-size: 1.3rem;
            margin-bottom: 10px;
        }
        
        .level-desc {
            font-size: 0.9rem;
            color: #666;
        }

        .contrast-black-white .level-desc,
        .contrast-yellow-black .level-desc,
        .contrast-blue-white .level-desc {
            color: #FFFFFF !important;
        }

        .contrast-dark-mode .level-desc {
            color: #b0b0b0 !important;
        }
        
        .question-container {
            margin-bottom: 30px;
        }
        
        .question-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
            align-items: center;
        }
        
        .progress-bar {
            height: 8px;
            background-color: #e0e0e0;
            border-radius: 4px;
            margin-bottom: 20px;
            overflow: hidden;
        }

        .contrast-black-white .progress-bar,
        .contrast-yellow-black .progress-bar,
        .contrast-blue-white .progress-bar {
            background-color: #333 !important;
        }

        .contrast-dark-mode .progress-bar {
            background-color: #555 !important;
        }
        
        .progress {
            height: 100%;
            background: linear-gradient(to right, #4CAF50, #8BC34A);
            width: 0%;
            transition: width 0.5s;
        }

        .contrast-black-white .progress,
        .contrast-yellow-black .progress {
            background: #00FF00 !important;
        }

        .contrast-blue-white .progress {
            background: #00FFFF !important;
        }

        .contrast-dark-mode .progress {
            background: #81C784 !important;
        }
        
        .question-text {
            font-size: 1.3rem;
            margin-bottom: 25px;
            line-height: 1.5;
        }
        
        .options-container {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        
        .option {
            padding: 15px;
            background-color: #f5f5f5;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }
        
        .option:hover {
            background-color: #e8e8e8;
            transform: translateY(-2px);
        }
        
        .option.selected {
            border-color: #1a8cff;
            background-color: #e3f2fd;
        }
        
        .option.correct {
            background-color: #4CAF50 !important;
            color: white;
            border-color: #388E3C;
        }
        
        .option.incorrect {
            background-color: #F44336 !important;
            color: white;
            border-color: #D32F2F;
        }
        
        .option.correct::after {
            content: " ✓";
            font-weight: bold;
            position: absolute;
            right: 15px;
        }
        
        .option.incorrect::after {
            content: " ✗";
            font-weight: bold;
            position: absolute;
            right: 15px;
        }
        
        .timer {
            font-size: 1.1rem;
            font-weight: bold;
            color: #1a8cff;
            padding: 8px 15px;
            background: #E3F2FD;
            border-radius: 25px;
            border: 2px solid #1a8cff;
            min-width: 100px;
            text-align: center;
            transition: all 0.3s ease;
        }

        .timer.warning {
            background: #FFF3CD;
            color: #856404;
            border-color: #FFC107;
            animation: pulse 1s infinite;
        }

        .timer.danger {
            background: #F8D7DA;
            color: #721C24;
            border-color: #DC3545;
            animation: pulse 0.5s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        .contrast-black-white .timer,
        .contrast-yellow-black .timer,
        .contrast-blue-white .timer {
            background: #333 !important;
            color: #FFFFFF !important;
            border-color: #FFFFFF !important;
        }

        .contrast-yellow-black .timer {
            color: #FFFF00 !important;
            border-color: #FFFF00 !important;
        }

        .contrast-black-white .timer.warning,
        .contrast-yellow-black .timer.warning,
        .contrast-blue-white .timer.warning {
            background: #333 !important;
            color: #FFFF00 !important;
            border-color: #FFFF00 !important;
        }

        .contrast-black-white .timer.danger,
        .contrast-yellow-black .timer.danger,
        .contrast-blue-white .timer.danger {
            background: #333 !important;
            color: #FF0000 !important;
            border-color: #FF0000 !important;
        }

        .contrast-dark-mode .timer {
            background: #555 !important;
            color: #e0e0e0 !important;
            border-color: #4FC3F7 !important;
        }

        .contrast-dark-mode .timer.warning {
            background: #5d4037 !important;
            color: #FFD54F !important;
            border-color: #FFD54F !important;
        }

        .contrast-dark-mode .timer.danger {
            background: #4a235a !important;
            color: #E57373 !important;
            border-color: #E57373 !important;
        }
        
        .btn {
            padding: 12px 25px;
            background: linear-gradient(to right, #1a8cff, #00cc99);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: 600;
            transition: transform 0.2s, box-shadow 0.2s;
            margin-top: 10px;
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }
        
        .btn:active {
            transform: translateY(0);
        }
        
        .btn-next {
            float: right;
        }

        .btn-back {
            background: linear-gradient(to right, #1a8cff, #00cc99) !important;
            margin-right: 10px;
        }
        
        .result-container {
            text-align: center;
            padding: 30px;
        }
        
        .score-circle {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            background: linear-gradient(135deg, #1a8cff, #00cc99);
            margin: 0 auto 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 2.5rem;
            font-weight: bold;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
        }

        .contrast-black-white .score-circle,
        .contrast-yellow-black .score-circle,
        .contrast-blue-white .score-circle {
            background: #000000 !important;
            border: 3px solid #FFFFFF;
            color: #FFFFFF !important;
        }

        .contrast-yellow-black .score-circle {
            border-color: #FFFF00;
            color: #FFFF00 !important;
        }

        .contrast-dark-mode .score-circle {
            background: #2d2d2d !important;
            border: 2px solid #555;
        }
        
        .result-message {
            font-size: 1.5rem;
            margin-bottom: 20px;
        }
        
        .result-details {
            margin-bottom: 30px;
            font-size: 1.1rem;
        }
        
        .correct {
            color: #4CAF50;
        }
        
        .wrong {
            color: #F44336;
        }
        
        /* Estilos inclusivos */
        .inclusive-message {
            background: linear-gradient(135deg, #FFD700, #FF6B6B);
            color: #333;
            padding: 15px;
            border-radius: 10px;
            margin-top: 25px;
            text-align: center;
            border: 2px solid #FF6B6B;
            box-shadow: 0 4px 8px rgba(255, 107, 107, 0.2);
        }

        .contrast-black-white .inclusive-message,
        .contrast-yellow-black .inclusive-message,
        .contrast-blue-white .inclusive-message {
            background: #000000 !important;
            border: 2px solid #FFFFFF;
            color: #FFFFFF !important;
        }

        .contrast-yellow-black .inclusive-message {
            border-color: #FFFF00;
            color: #FFFF00 !important;
        }

        .contrast-dark-mode .inclusive-message {
            background: #2d2d2d !important;
            border: 2px solid #555;
            color: #e0e0e0 !important;
        }
        
        .inclusive-message p {
            margin: 0;
            font-weight: 600;
        }
        
        .encouragement-message {
            background-color: #E3F2FD;
            color: #1565C0;
            padding: 12px;
            border-radius: 8px;
            margin: 20px 0;
            text-align: center;
            border-left: 4px solid #2196F3;
        }

        .contrast-black-white .encouragement-message,
        .contrast-yellow-black .encouragement-message,
        .contrast-blue-white .encouragement-message {
            background: #333 !important;
            border-left: 4px solid #FFFFFF;
            color: #FFFFFF !important;
        }

        .contrast-yellow-black .encouragement-message {
            border-left-color: #FFFF00;
            color: #FFFF00 !important;
        }

        .contrast-dark-mode .encouragement-message {
            background: #555 !important;
            border-left: 4px solid #4FC3F7;
            color: #e0e0e0 !important;
        }
        
        .encouragement-message p {
            margin: 0;
            font-weight: 500;
        }
        
        .inclusive-celebration {
            background: linear-gradient(135deg, #4CAF50, #8BC34A);
            color: white;
            padding: 15px;
            border-radius: 10px;
            margin: 20px 0;
            text-align: center;
        }

        .contrast-black-white .inclusive-celebration,
        .contrast-yellow-black .inclusive-celebration,
        .contrast-blue-white .inclusive-celebration {
            background: #000000 !important;
            border: 2px solid #FFFFFF;
            color: #FFFFFF !important;
        }

        .contrast-yellow-black .inclusive-celebration {
            border-color: #FFFF00;
            color: #FFFF00 !important;
        }

        .contrast-dark-mode .inclusive-celebration {
            background: #2d2d2d !important;
            border: 2px solid #555;
            color: #e0e0e0 !important;
        }
        
        .inclusive-celebration p {
            margin: 0;
            font-weight: 600;
        }
        
        .inclusive-footer {
            background: linear-gradient(135deg, #666, #333);
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 20px;
        }

        .contrast-black-white .inclusive-footer,
        .contrast-yellow-black .inclusive-footer,
        .contrast-blue-white .inclusive-footer {
            background: #000000 !important;
            border-top: 3px solid #FFFFFF;
        }

        .contrast-yellow-black .inclusive-footer {
            border-top-color: #FFFF00;
        }

        .contrast-dark-mode .inclusive-footer {
            background: #1a1a1a !important;
            border-top: 2px solid #555;
        }
        
        .inclusive-footer p {
            margin: 0;
            font-size: 0.9rem;
        }

        /* Acessibilidade Visual */
        .accessibility-features {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin: 20px 0;
            border: 2px solid #4FC3F7;
        }

        .contrast-black-white .accessibility-features,
        .contrast-yellow-black .accessibility-features,
        .contrast-blue-white .accessibility-features {
            background: #000000 !important;
            border: 2px solid #FFFFFF;
        }

        .contrast-yellow-black .accessibility-features {
            border-color: #FFFF00;
        }

        .contrast-dark-mode .accessibility-features {
            background: #2d2d2d !important;
            border: 2px solid #555;
        }

        .accessibility-title {
            font-size: 1.2rem;
            margin-bottom: 15px;
            color: #1565C0;
            font-weight: 600;
        }

        .contrast-black-white .accessibility-title,
        .contrast-yellow-black .accessibility-title,
        .contrast-blue-white .accessibility-title {
            color: #FFFFFF !important;
        }

        .contrast-yellow-black .accessibility-title {
            color: #FFFF00 !important;
        }

        .contrast-dark-mode .accessibility-title {
            color: #4FC3F7 !important;
        }

        .font-size-controls {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;
            align-items: center;
        }

        .font-btn {
            padding: 8px 15px;
            background: #4FC3F7;
            color: white;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .font-btn:hover {
            background: #039BE5;
        }

        .font-btn.active {
            background: #1565C0;
        }

        .contrast-controls {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 10px;
        }

        .contrast-option {
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
        }

        .contrast-option:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .contrast-option.active {
            border-color: #1565C0;
            background: #E3F2FD;
        }

        .contrast-preview {
            width: 100%;
            height: 40px;
            border-radius: 4px;
            margin-bottom: 8px;
            border: 1px solid #ccc;
        }

        .preview-normal { background: linear-gradient(135deg, #1a8cff, #00cc99); }
        .preview-black-white { background: #000000; border: 2px solid #FFFFFF; }
        .preview-yellow-black { background: #000000; border: 2px solid #FFFF00; }
        .preview-blue-white { background: #000080; border: 2px solid #FFFFFF; }
        .preview-dark { background: #2d2d2d; border: 2px solid #555; }

        .contrast-label {
            font-weight: 600;
            font-size: 0.9rem;
        }

        .contrast-desc {
            font-size: 0.8rem;
            color: #666;
            margin-top: 4px;
        }

        .contrast-black-white .contrast-desc,
        .contrast-yellow-black .contrast-desc,
        .contrast-blue-white .contrast-desc {
            color: #FFFFFF !important;
        }

        .contrast-dark-mode .contrast-desc {
            color: #b0b0b0 !important;
        }

        /* Melhorias de acessibilidade */
        .btn:focus,
        .option:focus,
        .subject-card:focus,
        .level-card:focus,
        .font-btn:focus,
        .contrast-option:focus {
            outline: 3px solid #FFD700;
            outline-offset: 2px;
        }

        .sr-only {
            position: absolute;
            width: 1px;
            height: 1px;
            padding: 0;
            margin: -1px;
            overflow: hidden;
            clip: rect(0, 0, 0, 0);
            white-space: nowrap;
            border: 0;
        }
        
        /* Responsividade */
        @media (max-width: 768px) {
            .subject-grid {
                grid-template-columns: 1fr 1fr;
            }
            
            .level-selector {
                flex-direction: column;
                gap: 15px;
            }
            
            .level-card {
                margin: 0;
            }
            
            .question-header {
                flex-direction: column;
                gap: 10px;
            }

            .accessibility-panel {
                position: relative;
                top: 0;
                right: 0;
                justify-content: center;
                margin-bottom: 15px;
            }

            .contrast-controls {
                grid-template-columns: 1fr;
            }
        }
        
        @media (max-width: 480px) {
            .subject-grid {
                grid-template-columns: 1fr;
            }
            
            .font-size-controls,
            .contrast-controls {
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <div class="accessibility-panel">
            </div>
            <h1>Quiz Ensino Fundamental 2</h1>
            <p class="subtitle">Teste seus conhecimentos em diferentes matérias de forma inclusiva</p>
        </header>
        
        <div class="content">
            <!-- Tela de seleção de matéria -->
            <div id="subject-screen" class="screen active">
                <h2>Escolha uma Matéria</h2>
                <p>Selecione a matéria que você quer testar seus conhecimentos:</p>
                
                <div class="subject-grid">
                    <div class="subject-card" data-subject="matematica">
                        <div class="subject-icon">∫</div>
                        <h3>Matemática</h3>
                    </div>
                    <div class="subject-card" data-subject="portugues">
                        <div class="subject-icon">📚</div>
                        <h3>Português</h3>
                    </div>
                    <div class="subject-card" data-subject="historia">
                        <div class="subject-icon">🏛️</div>
                        <h3>História</h3>
                    </div>
                    <div class="subject-card" data-subject="geografia">
                        <div class="subject-icon">🌎</div>
                        <h3>Geografia</h3>
                    </div>
                    <div class="subject-card" data-subject="ciencias">
                        <div class="subject-icon">🔬</div>
                        <h3>Ciências</h3>
                    </div>
                    <div class="subject-card" data-subject="ingles">
                        <div class="subject-icon">🔠</div>
                        <h3>Inglês</h3>
                    </div>
                </div>

                <!-- Painel de Acessibilidade Expandido -->
                <div class="accessibility-features">
                    <div class="accessibility-title">👁️ Configurações de Acessibilidade Visual</div>
                    
                    <div class="font-size-controls">
                        <span style="margin-right: 10px; font-weight: 600;">Tamanho do texto:</span>
                        <button class="font-btn" data-size="small">A-</button>
                        <button class="font-btn active" data-size="medium">A</button>
                        <button class="font-btn" data-size="large">A+</button>
                        <button class="font-btn" data-size="xlarge">A++</button>
                    </div>
                    
                    <div class="contrast-controls">
                        <div class="contrast-option active" data-contrast="normal">
                            <div class="contrast-preview preview-normal"></div>
                            <div class="contrast-label">Normal</div>
                            <div class="contrast-desc">Cores originais do site</div>
                        </div>
                        
                        <div class="contrast-option" data-contrast="black-white">
                            <div class="contrast-preview preview-black-white"></div>
                            <div class="contrast-label">Preto/Branco</div>
                            <div class="contrast-desc">Para baixa visão severa</div>
                        </div>
                        
                        <div class="contrast-option" data-contrast="yellow-black">
                            <div class="contrast-preview preview-yellow-black"></div>
                            <div class="contrast-label">Amarelo/Preto</div>
                            <div class="contrast-desc">Para fotossensibilidade</div>
                        </div>
                        
                        <div class="contrast-option" data-contrast="blue-white">
                            <div class="contrast-preview preview-blue-white"></div>
                            <div class="contrast-label">Azul/Branco</div>
                            <div class="contrast-desc">Para daltonismo (Tritanopia)</div>
                        </div>
                        
                        <div class="contrast-option" data-contrast="dark-mode">
                            <div class="contrast-preview preview-dark"></div>
                            <div class="contrast-label">Modo Escuro</div>
                            <div class="contrast-desc">Para sensibilidade à luz</div>
                        </div>
                    </div>
                </div>
                
            </div>
            
            <!-- Tela de seleção de nível -->
            <div id="level-screen" class="screen">
                <h2>Escolha o Nível de Dificuldade</h2>
                <p>Selecione o nível que combina com você:</p>
                
                <div class="level-selector">
                    <div class="level-card level-1" data-level="1">
                        <h3 class="level-title">Nível 1</h3>
                        <p class="level-desc">Para quem está começando</p>
                    </div>
                    <div class="level-card level-2" data-level="2">
                        <h3 class="level-title">Nível 2</h3>
                        <p class="level-desc">Para quem já tem alguma prática</p>
                    </div>
                    <div class="level-card level-3" data-level="3">
                        <h3 class="level-title">Nível 3</h3>
                        <p class="level-desc">Para quem quer um desafio maior</p>
                    </div>
                </div>
                
                <button id="back-to-subjects" class="btn btn-back">← Voltar</button>
            </div>
            
            <!-- Tela de perguntas -->
            <div id="question-screen" class="screen">
                <div class="question-header">
                    <div>
                        <span id="current-subject">Matemática</span> - Nível <span id="current-level">1</span>
                    </div>
                    <div class="timer" id="timer">
                        1:30
                    </div>
                </div>
                
                <div class="progress-bar">
                    <div class="progress" id="progress-bar"></div>
                </div>
                
                <div class="question-container">
                    <h3 class="question-text" id="question-text">Pergunta aparecerá aqui</h3>

                    
                    <div class="options-container" id="options-container">
                        <!-- As opções serão inseridas aqui via JavaScript -->
                    </div>
                </div>
                
                <div class="encouragement-message">
                    <p>💪 Você tem 1 minuto e 30 segundos! Use o tempo com sabedoria.</p>
                    <p>⏰ Dica: Leia com calma e revise sua resposta antes de confirmar</p>
                    <p id="argument-question"></p>
                </div>
                
                <button id="back-to-levels" class="btn btn-back">← Voltar</button>
                <button id="next-question" class="btn btn-next">Continuar</button>
            </div>
            
            <!-- Tela de resultados -->
            <div id="result-screen" class="screen">
                <div class="result-container">
                    <h2>Parabéns! Você completou o quiz! 🎉</h2>
                    
                    <div class="score-circle" id="score-circle">
                        0%
                    </div>
                    
                    <p class="result-message" id="result-message">Mensagem de resultado</p>
                    
                    <div class="result-details">
                        <p>Respostas corretas: <span id="correct-answers" class="correct">0</span>/<span id="total-questions">15</span></p>
                        <p>Respostas para revisar: <span id="wrong-answers" class="wrong">0</span></p>
                    </div>
                    
                    <div class="inclusive-celebration">
                        <p>🌟 <strong>Seu esforço é o que importa!</strong> Cada tentativa é uma vitória.</p>
                        <p>⏰ Agora com mais tempo para pensar e aprender!</p>
                    </div>
                    
                    <button id="back-to-subjects-final" class="btn btn-back">← Voltar ao Início</button>
                    <button id="restart-quiz" class="btn">Fazer Outro Quiz</button>
                </div>
            </div>
        </div>
        
    </div>

    <script>
    // Estado do quiz
let currentState = {
    subject: null,
    level: null,
    currentQuestion: 0,
    score: 0,
    selectedOption: null,
    timer: null,
    timeLeft: 90,
    showFeedback: false,
    perguntas: [] // Agora as perguntas vêm do banco
};

// Elementos da DOM
const screens = {
    subject: document.getElementById('subject-screen'),
    level: document.getElementById('level-screen'),
    question: document.getElementById('question-screen'),
    result: document.getElementById('result-screen')
};

// Sistema de Acessibilidade (mantido do original)
class AccessibilityManager {
    constructor() {
        this.currentFontSize = 'medium';
        this.currentContrast = 'normal';
        this.init();
    }

    init() {
        this.setupFontSizeControls();
        this.setupContrastControls();
    }

    setupFontSizeControls() {
        const fontButtons = document.querySelectorAll('.font-btn');
        fontButtons.forEach(btn => {
            btn.addEventListener('click', (e) => {
                const size = e.target.getAttribute('data-size');
                this.setFontSize(size);
                fontButtons.forEach(b => b.classList.remove('active'));
                e.target.classList.add('active');
            });
        });
    }

    setupContrastControls() {
        const contrastOptions = document.querySelectorAll('.contrast-option');
        contrastOptions.forEach(option => {
            option.addEventListener('click', (e) => {
                const contrast = e.currentTarget.getAttribute('data-contrast');
                this.setContrast(contrast);
                contrastOptions.forEach(opt => opt.classList.remove('active'));
                e.currentTarget.classList.add('active');
            });
        });
    }

    setFontSize(size) {
        document.body.classList.remove('font-small', 'font-medium', 'font-large', 'font-xlarge');
        document.body.classList.add(`font-${size}`);
        this.currentFontSize = size;
    }

    setContrast(contrast) {
        ['normal', 'black-white', 'yellow-black', 'blue-white', 'dark-mode'].forEach(scheme => {
            document.body.classList.remove(`contrast-${scheme}`);
        });
        if (contrast !== 'normal') {
            document.body.classList.add(`contrast-${contrast}`);
        }
        this.currentContrast = contrast;
    }
}

// Inicializar acessibilidade
const accessibility = new AccessibilityManager();

// Funções do Quiz
function showScreen(screen) {
    Object.values(screens).forEach(s => s.classList.remove('active'));
    screen.classList.add('active');
}

// Carregar perguntas do banco
// Função de carregamento com debug mais robusto
async function carregarPerguntas(materia, nivel) {
    try {
        const url = `perguntas_api.php?materia=${encodeURIComponent(materia)}&nivel=${encodeURIComponent(nivel)}`;
        const response = await fetch(url, { cache: "no-store" });

        // Se o servidor retornou erro HTTP, mostrar o corpo pra debugar
        if (!response.ok) {
            const txt = await response.text();
            console.error('Resposta HTTP não OK:', response.status, response.statusText);
            console.error('Corpo da resposta (HTML/erro):', txt);
            alert(`Erro ao carregar perguntas: servidor retornou ${response.status}. Ver console para detalhes.`);
            return false;
        }

        // Tenta analisar como JSON, mas se falhar mostra o corpo (provavelmente HTML)
        const text = await response.text();
        try {
            const data = JSON.parse(text);
            currentState.perguntas = data;
            if (!Array.isArray(currentState.perguntas) || currentState.perguntas.length === 0) {
                alert('Nenhuma pergunta encontrada para esta matéria e nível.');
                return false;
            }
            return true;
        } catch (jsonErr) {
            console.error('Falha ao parsear JSON recebido:', jsonErr);
            console.error('Corpo recebido do servidor (provavelmente HTML):', text);
            alert('Erro ao carregar perguntas: resposta do servidor não é JSON válido. Ver console para detalhes.');
            return false;
        }
    } catch (error) {
        console.error('Erro fetch:', error);
        alert('Erro ao carregar perguntas. Tente novamente.');
        return false;
    }
}

     async function carregarPerguntas(materia, nivel) {
        try {
        const response = await fetch(`perguntas_api.php?materia=${materia}&nivel=${nivel}`);

        currentState.perguntas = await response.json();
        
         if (currentState.perguntas.length === 0) {
             alert('Nenhuma pergunta encontrada para esta matéria e nível.');
             return false;
         }
        
        return true;
     } catch (error) {
         console.error('Erro ao carregar perguntas:', error);
        alert('Erro ao carregar perguntas. Tente novamente.');
        return false;
    }
 }

function formatTime(seconds) {
    const minutes = Math.floor(seconds / 60);
    const remainingSeconds = seconds % 60;
    return `${minutes}:${remainingSeconds.toString().padStart(2, '0')}`;
}

function updateTimerDisplay() {
    const timerElement = document.getElementById('timer');
    timerElement.textContent = formatTime(currentState.timeLeft);
    
    timerElement.classList.remove('warning', 'danger');
    if (currentState.timeLeft <= 30) {
        timerElement.classList.add('danger');
    } else if (currentState.timeLeft <= 60) {
        timerElement.classList.add('warning');
    }
}

function resetTimer() {
    clearInterval(currentState.timer);
    currentState.timeLeft = 90;
    updateTimerDisplay();
    
    currentState.timer = setInterval(function() {
        currentState.timeLeft--;
        updateTimerDisplay();
        
        if (currentState.timeLeft <= 0) {
            clearInterval(currentState.timer);
            if (!currentState.showFeedback) {
                showAnswerFeedback();
            }
            setTimeout(nextQuestion, 2000);
        }
    }, 1000);
}

async function startQuiz() {
    currentState.currentQuestion = 0;
    currentState.score = 0;
    currentState.showFeedback = false;
    
    const carregou = await carregarPerguntas(currentState.subject, currentState.level);
    if (carregou) {
        showScreen(screens.question);
        loadQuestion();
    }
}

function loadQuestion() {
    if (currentState.currentQuestion >= currentState.perguntas.length) {
        showResults();
        return;
    }

    const pergunta = currentState.perguntas[currentState.currentQuestion];
    const progresso = ((currentState.currentQuestion + 1) / currentState.perguntas.length) * 100;

    // Atualiza a barra de progresso
    document.getElementById('progress-bar').style.width = `${progresso}%`;

    // Exibe a pergunta
    document.getElementById('question-text').textContent = pergunta.pergunta;

    // Preenche as opções
    const optionsContainer = document.getElementById('options-container');
    optionsContainer.innerHTML = ''; // Limpa as opções anteriores
    
    pergunta.opcoes.forEach((opcao, index) => {
        const optionElement = document.createElement('div');
        optionElement.className = 'option';
        optionElement.textContent = opcao;
        optionElement.dataset.indice = index;
        optionElement.addEventListener('click', () => selectOption(optionElement));
        optionsContainer.appendChild(optionElement);
    });
    
    // Resetar estado
    currentState.selectedOption = null;
    currentState.showFeedback = false;
    document.getElementById('argument-question').textContent = '';
    document.getElementById('argument-question').style.display = 'none';
    
    resetTimer(); // Reinicia o timer para a pergunta
}


function selectOption(optionElement) {
    if (currentState.showFeedback) return;
    
    document.querySelectorAll('.option').forEach(opt => {
        opt.classList.remove('selected');
    });
    
    optionElement.classList.add('selected');
    currentState.selectedOption = parseInt(optionElement.dataset.indice);
    
    // Mostrar feedback imediatamente
    showAnswerFeedback();
}


function showAnswerFeedback() {
    currentState.showFeedback = true;
    clearInterval(currentState.timer);
    
    const pergunta = currentState.perguntas[currentState.currentQuestion];
    const options = document.querySelectorAll('.option');
    const respostaCorreta = parseInt(pergunta.resposta_correta);

    
    options.forEach((option, index) => {
        if (index === respostaCorreta) {
            option.classList.add('correct');
        } else if (index === currentState.selectedOption && index !== respostaCorreta) {
            option.classList.add('incorrect');
        }
    });
    
    if (currentState.selectedOption === respostaCorreta) {
        currentState.score++;
    } else {
        // MOSTRAR JUSTIFICATIVA DO BANCO
        document.getElementById('argument-question').textContent = pergunta.justificativa;
        document.getElementById('argument-question').style.display = 'block';
    }
    
    document.getElementById('next-question').disabled = false;
}

function nextQuestion() {
    currentState.currentQuestion++;
    loadQuestion();
    document.getElementById('next-question').disabled = true;
}

function showResults() {
    const percentual = (currentState.score / currentState.perguntas.length) * 100;
    
    document.getElementById('score-circle').textContent = `${percentual.toFixed(0)}%`;
    document.getElementById('correct-answers').textContent = currentState.score;
    document.getElementById('wrong-answers').textContent = currentState.perguntas.length - currentState.score;
    document.getElementById('total-questions').textContent = currentState.perguntas.length;
    
    let message = "";
    if (percentual >= 90) message = "Incrível! Seu conhecimento está brilhando! 🌟";
    else if (percentual >= 70) message = "Muito bem! Você está no caminho certo! 💪";
    else if (percentual >= 50) message = "Bom trabalho! Continue se dedicando! 📚";
    else message = "Toda jornada começa com um passo! Continue praticando! 🚀";
    
    document.getElementById('result-message').textContent = message;
    showScreen(screens.result);
}

// Event Listeners
document.addEventListener('DOMContentLoaded', function() {
    // Seleção de matéria
    document.querySelectorAll('.subject-card').forEach(card => {
        card.addEventListener('click', function() {
            currentState.subject = this.getAttribute('data-subject');
            document.getElementById('current-subject').textContent = 
                this.querySelector('h3').textContent;
            showScreen(screens.level);
        });
    });

    // Seleção de nível
    document.querySelectorAll('.level-card').forEach(card => {
        card.addEventListener('click', function() {
            currentState.level = parseInt(this.getAttribute('data-level'));
            document.getElementById('current-level').textContent = currentState.level;
            startQuiz();
        });
    });

    // Botões de navegação
    document.getElementById('back-to-subjects').addEventListener('click', () => showScreen(screens.subject));
    document.getElementById('back-to-levels').addEventListener('click', () => {
        clearInterval(currentState.timer);
        showScreen(screens.level);
    });
    document.getElementById('back-to-subjects-final').addEventListener('click', () => showScreen(screens.subject));
    document.getElementById('restart-quiz').addEventListener('click', () => startQuiz());
    
    // Botão próxima pergunta
    document.getElementById('next-question').addEventListener('click', nextQuestion);
});
    </script>
</body>
</html>