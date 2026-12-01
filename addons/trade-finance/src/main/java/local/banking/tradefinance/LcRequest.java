package local.banking.tradefinance;

import java.util.List;

/** Données d'une lettre de crédit à émettre (JSON en entrée de {@link Mt700Cli}). */
public final class LcRequest {
    public String reference;
    public String issuingBic;
    public String advisingBic;
    public String issueDate; // yyyy-MM-dd
    public String expiryDate; // yyyy-MM-dd
    public String expiryPlace;
    public String currency;
    public String amount; // décimal avec point, ex. 1250000.00
    public List<String> applicant;
    public List<String> beneficiary;
    public List<String> goods;
    public List<String> documents;
    public List<String> additional;
    public List<String> charges;
    public String portLoading;
    public String portDischarge;
    public String latestShipment; // yyyy-MM-dd
    public String presentationPeriod = "21 DAYS AFTER SHIPMENT DATE";
    public String availableWithBic; // défaut : advisingBic
    public String availableBy = "BY PAYMENT";
    public String partialShipments = "NOT ALLOWED";
    public String transshipment = "NOT ALLOWED";
    public String confirmation = "WITHOUT";
    public String applicableRules = "UCP LATEST VERSION";
}
