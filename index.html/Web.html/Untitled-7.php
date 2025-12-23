<?php
// Connexion à la base de données
$host = "localhost";
$user = "root";
$pass = "";
$dbname = "super_app_pay";

$conn = new mysqli($host, $user, $pass, $dbname);

if (isset($_POST['envoyer'])) {
    $operateur = $_POST['operateur'];
    $numero = $_POST['numero'];
    $montant = $_POST['montant'];
    $user_id = 1; // Simulation d'un utilisateur connecté

    $sql = "INSERT INTO transactions (user_id, type_transaction, operateur, montant, numero_destinataire, statut) 
            VALUES ('$user_id', 'TRANSFERT', '$operateur', '$montant', '$numero', 'REUSSI')";

    if ($conn->query($sql) === TRUE) {
        echo "Paiement réussi !";
    } else {
        echo "Erreur : " . $conn->error;
    }
}
?>