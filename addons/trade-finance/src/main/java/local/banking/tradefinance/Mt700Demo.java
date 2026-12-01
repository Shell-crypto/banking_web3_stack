package local.banking.tradefinance;

import com.prowidesoftware.swift.model.mt.AbstractMT;
import com.prowidesoftware.swift.model.mt.mt7xx.MT700;
import java.io.IOException;
import java.util.List;

/**
 * Exemple : génère une lettre de crédit documentaire (SWIFT MT700), la relit avec le parseur
 * et vérifie l'aller-retour. Le même constructeur sert au CLI JSON ({@link Mt700Cli}).
 *
 * Étiquettes MT700 : 27 séquence · 40A forme · 20 référence · 31C date d'émission · 40E règles ·
 * 31D échéance et lieu · 50 donneur d'ordre · 59 bénéficiaire · 32B devise/montant ·
 * 41A banque désignée · 43P/43T expéditions partielles/transbordement · 44E port de chargement ·
 * 44F port de déchargement · 44C date limite d'embarquement · 45A marchandises · 46A documents ·
 * 47A conditions additionnelles · 71D frais · 48 délai de présentation · 49 confirmation.
 *
 * Prowide Core contrôle la syntaxe des champs ; les règles réseau SWIFT complètes et la conformité
 * UCP 600 restent à la charge de la banque.
 */
public final class Mt700Demo {

    private Mt700Demo() {}

    static LcRequest sample() {
        LcRequest r = new LcRequest();
        r.reference = "LCFR20261128001";
        r.issuingBic = "BNPAFRPPXXX";
        r.advisingBic = "BKCHCNBJXXX";
        r.issueDate = "2026-11-28";
        r.expiryDate = "2027-02-28";
        r.expiryPlace = "PARIS";
        r.currency = "EUR";
        r.amount = "1250000.00";
        r.applicant = List.of("IMPORTATEUR SARL", "12 RUE DE LA PAIX", "75002 PARIS FR");
        r.beneficiary = List.of("EXPORTATEUR LTD", "88 NANJING ROAD", "SHANGHAI CN");
        r.goods = List.of("50000 MT OF INDUSTRIAL GRADE WHEAT", "CIF LE HAVRE (INCOTERMS 2020)", "AS PER CONTRACT 2026/A");
        r.documents = List.of(
                "SIGNED COMMERCIAL INVOICE IN 3 ORIGINALS",
                "FULL SET OF CLEAN ON BOARD BILLS OF LADING",
                "CERTIFICATE OF ORIGIN ISSUED BY CHAMBER OF COMMERCE",
                "PHYTOSANITARY CERTIFICATE");
        r.additional = List.of("ALL DOCUMENTS MUST STATE LC NUMBER LCFR20261128001");
        r.charges = List.of("ALL BANK CHARGES OUTSIDE FRANCE", "ARE FOR BENEFICIARY ACCOUNT");
        r.portLoading = "SHANGHAI PORT, CHINA";
        r.portDischarge = "LE HAVRE PORT, FRANCE";
        r.latestShipment = "2027-01-15";
        return r;
    }

    public static void main(String[] args) throws IOException {
        MT700 original = Mt700Builder.build(sample());
        String swift = original.message();
        System.out.println(swift);
        System.out.println();

        AbstractMT parsed = AbstractMT.parse(swift);
        if (!(parsed instanceof MT700 mt)) {
            throw new IllegalStateException("type inattendu : " + parsed.getClass().getSimpleName());
        }
        check("20", "LCFR20261128001", mt.getField20().getValue());
        check("32B devise", "EUR", mt.getField32B().getCurrency());
        check("32B montant", "1250000,", mt.getField32B().getAmount());
        check("44E", "SHANGHAI PORT, CHINA", mt.getField44E().getValue());
        check("44F", "LE HAVRE PORT, FRANCE", mt.getField44F().getValue());
        check("tags", original.getSwiftMessage().getBlock4().getTags().size(), mt.getSwiftMessage().getBlock4().getTags().size());

        System.out.printf("OK : MT700 %s, %s %s, %d champs, aller-retour validé%n",
                mt.getField20().getValue(), mt.getField32B().getCurrency(), mt.getField32B().getAmount(),
                mt.getSwiftMessage().getBlock4().getTags().size());
    }

    private static void check(String what, Object expected, Object actual) {
        if (!expected.equals(actual)) {
            throw new IllegalStateException(what + " : attendu <" + expected + "> mais lu <" + actual + ">");
        }
    }
}
