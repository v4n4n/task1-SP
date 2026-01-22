<?php
include 'database.php';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Pokedex</title>
</head>
<body>
    <h1>Pokedex</h1>
    <hr>
    <h3>Nhap id de xem thong tin pokemon </h3>
    <form method="GET" action="pokedex.php">
        <input type="text" name="id" placeholder="id: 1-10 ">
        <button type="submit">Check</button>
    </form>

  <?php
$idpkm = $_GET['id'] ?? '';
function getPokemonByIdPDO($id) {
    global $pdo;
    
    try {
        $stmt = $pdo->prepare("CALL Get_pkm(:id)");
        $stmt->bindParam(':id', $id, PDO::PARAM_STR);
        $stmt->execute();
        
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    } catch(PDOException $e) {
        die("Lỗi truy vấn: " . $e->getMessage());
    }
}

// Test
$pokemonData = getPokemonByIdPDO($idpkm);
?>
    <h3>Pokemon Information:</h3>
    <strong>results</strong> <?php print_r($pokemonData); ?><br>
    <img src="https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/<?php echo htmlspecialchars($idpkm); ?>.png" width="200"><br>
    <strong>Name:</strong> <?php echo htmlspecialchars($pokemonData[0]['name']); ?><br>
    <strong>Type:</strong> <?php echo htmlspecialchars($pokemonData[0]['type']); ?><br>
    <strong>Stat</strong> <?php echo htmlspecialchars($pokemonData[0]['total_stat']); ?><br>
    <br>
    <a href="login.php">Back to Login</a>
</body>
</html>