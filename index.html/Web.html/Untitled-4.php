<?php
$host = "localhost";
$dbname = "m_money_app";
$user = "root";
$pass = "";

try {
    $db = new PDO("mysql:host=$host;dbname=$dbname", $user, $pass);
    
    // Récupération des données envoyées par l'application
    if(isset($_POST['envoyer'])) {
        $operateur = $_POST['operateur'];
        $num = $_POST['numero'];
        $montant = $_POST['montant'];
        
        // Requête pour enregistrer la transaction
        $sql = "INSERT INTO transactions (type_op, service, montant, destinataire) 
                VALUES (:op, 'TRANSFERT', :mnt, :dest)";
        $stmt = $db->prepare($sql);
        $stmt->execute(['op' => $operateur, 'mnt' => $montant, 'dest' => $num]);
        
        echo "Transaction enregistrée avec succès !";
    }
} catch(PDOException $e) {
    echo "Erreur : " + $e->getMessage();
}
?>