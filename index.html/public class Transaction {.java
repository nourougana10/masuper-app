public class Transaction {
    private String operateur; // Orange, MTN, etc.
    private String numeroDestinataire;
    private double montant;
    private String typeService; // "Depot", "Achat Forfait"

    // Constructeur
    public Transaction(String operateur, String numero, double montant, String type) {
        this.operateur = operateur;
        this.numeroDestinataire = numero;
        this.montant = montant;
        this.typeService = type;
    }

    // Méthode pour vérifier si le solde est suffisant
    public boolean verifierSolde(double soldeUtilisateur) {
        return soldeUtilisateur >= this.montant;
    }

    // Simulation de l'exécution du code USSD
    public void executerUSSD() {
        String code = "";
        if(operateur.equals("Orange")) {
            code = "#144*1*1*" + numeroDestinataire + "*" + montant + "#";
        } else if(operateur.equals("MTN")) {
            code = "*133#" ;
        }
        System.out.println("Exécution du code réseau : " + code);
    }
}