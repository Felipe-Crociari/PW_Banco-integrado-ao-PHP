<?php 

include('inc/conexao.php');

$sql = "SELECT * FROM alunos";

$resultado = $conexao->query($sql);
/*
if($resultado->num_rows>0){
    while($aluno = $resultado->fetch_assoc()){
        echo "<br>RM: " . $aluno['ds_matricula'];
        echo " Nome: " . $aluno['nm_aluno'];
        echo " E-mail: " . $aluno['ds_email'];
        echo "<br>";
    }
}else{
    echo "Nenhum aluno encontrado!";
}
*/

?>


<!DOCTYPE html>
<html lang="en">
<head>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    
    <div class="container">
        <div class="row">
            <div class="col-sm-12">
                <table class="table table-striped">
                    <!-- HEADER -->
                    <tr>
                        <th>RM</th>
                        <th>NOME</th>
                        <th>E-MAIL</th>
                    </tr>
                    <!-- VALORES -->
                    <?php 
                        if($resultado->num_rows>0){
                            while($aluno = $resultado->fetch_assoc()){
                                echo "<tr>";
                                    echo "<td>" . $aluno['ds_matricula'] ."</td>";
                                    echo "<td>" . $aluno['nm_aluno'] ."</td>";
                                    echo "<td>" . $aluno['ds_email'] ."</td>";
                                echo "</tr>";
                            }
                        }
                    ?>  
                </table>
            </div>
        </div>
    </div>



    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js" integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.min.js" integrity="sha384-G/EV+4j2dNv+tEPo3++6LCgdCROaejBqfUeNjuKAiuXbjrxilcCdDz6ZAVfHWe1Y" crossorigin="anonymous"></script>
</body>
</html>

<?php
include("inc/conexao.php");
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema ETEC</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        
        <!-- SEÇÃO ALUNOS -->
        <div class="row mb-5">
            <div class="col-sm-12">
                <h3>Alunos</h3>
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>RM</th>
                            <th>NOME</th>
                            <th>E-MAIL</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        $sql_alunos = "SELECT * FROM ALUNOS";
                        $resultado_alunos = $conexao->query($sql_alunos);
                        
                        if($resultado_alunos->num_rows > 0){
                            while($aluno = $resultado_alunos->fetch_assoc()){
                                echo "<tr>";
                                echo "<td>" . $aluno['ds_matricula'] . "</td>";
                                echo "<td>" . $aluno['nm_aluno'] . "</td>";
                                echo "<td>" . $aluno['ds_email'] . "</td>";
                                echo "</tr>";
                            }
                        } else {
                            echo "<tr><td colspan='3'>Nenhum aluno encontrado.</td></tr>";
                        }
                        ?>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- SEÇÃO PROFESSORES -->
        <div class="row mb-5">
            <div class="col-sm-12">
                <h3>Professores</h3>
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>NOME</th>
                            <th>E-MAIL</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        $sql_prof = "SELECT * FROM PROFESSORES";
                        $resultado_prof = $conexao->query($sql_prof);
                        
                        if($resultado_prof->num_rows > 0){
                            while($prof = $resultado_prof->fetch_assoc()){
                                echo "<tr>";
                                echo "<td>" . $prof['cd_professor'] . "</td>";
                                echo "<td>" . $prof['nm_professor'] . "</td>";
                                echo "<td>" . $prof['ds_email'] . "</td>";
                                echo "</tr>";
                            }
                        } else {
                            echo "<tr><td colspan='3'>Nenhum professor encontrado.</td></tr>";
                        }
                        ?>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- SEÇÃO DISCIPLINAS -->
        <div class="row mb-5">
            <div class="col-sm-12">
                <h3>Disciplinas</h3>
                <table class="table table-striped">
                    <thead>
                        <tr>
                            <th>ID Disciplina</th>
                            <th>NOME DA DISCIPLINA</th>
                            <th>PROFESSOR RESPONSÁVEL</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        // Utilizando INNER JOIN para buscar o nome do professor em vez de apenas o ID
                        $sql_disc = "SELECT d.cd_disciplina, d.nm_disciplina, p.nm_professor 
                                     FROM DISCIPLINAS d 
                                     INNER JOIN PROFESSORES p ON d.cd_professor = p.cd_professor";
                        $resultado_disc = $conexao->query($sql_disc);
                        
                        if($resultado_disc->num_rows > 0){
                            while($disc = $resultado_disc->fetch_assoc()){
                                echo "<tr>";
                                echo "<td>" . $disc['cd_disciplina'] . "</td>";
                                echo "<td>" . $disc['nm_disciplina'] . "</td>";
                                echo "<td>" . $disc['nm_professor'] . "</td>";
                                echo "</tr>";
                            }
                        } else {
                            echo "<tr><td colspan='3'>Nenhuma disciplina encontrada.</td></tr>";
                        }
                        ?>
                    </tbody>
                </table>
            </div>
        </div>

    </div>
</body>
</html>