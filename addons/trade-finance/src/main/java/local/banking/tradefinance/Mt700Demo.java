package local.banking.tradefinance;

import com.prowidesoftware.swift.model.field.Field20;
import com.prowidesoftware.swift.model.field.Field27;
import com.prowidesoftware.swift.model.field.Field31C;
import com.prowidesoftware.swift.model.field.Field31D;
import com.prowidesoftware.swift.model.field.Field32B;
import com.prowidesoftware.swift.model.field.Field40A;
import com.prowidesoftware.swift.model.field.Field40E;
import com.prowidesoftware.swift.model.field.Field41A;
import com.prowidesoftware.swift.model.field.Field43P;
import com.prowidesoftware.swift.model.field.Field43T;
import com.prowidesoftware.swift.model.field.Field44C;
import com.prowidesoftware.swift.model.field.Field44E;
import com.prowidesoftware.swift.model.field.Field44F;
import com.prowidesoftware.swift.model.field.Field45A;
import com.prowidesoftware.swift.model.field.Field46A;
import com.prowidesoftware.swift.model.field.Field47A;
import com.prowidesoftware.swift.model.field.Field48;
import com.prowidesoftware.swift.model.field.Field49;
import com.prowidesoftware.swift.model.field.Field50;
import com.prowidesoftware.swift.model.field.Field59;
import com.prowidesoftware.swift.model.field.Field71D;
import com.prowidesoftware.swift.model.mt.AbstractMT;
import com.prowidesoftware.swift.model.mt.mt7xx.MT700;

/**
 * Génère une lettre de crédit documentaire (SWIFT MT700 – « Issue of a Documentary Credit »),
 * la sérialise au format SWIFT, la relit avec le parseur et vérifie l'aller-retour.
 *
 * Étiquettes utilisées (norme MT700) :
 *   27 séquence · 40A forme · 20 référence · 31C date d'émission · 40E règles applicables ·
 *   31D échéance et lieu · 50 donneur d'ordre · 59 bénéficiaire · 32B devise/montant ·
 *   41A banque désignée pour le paiement · 43P/43T expéditions partielles/transbordement ·
 *   44E port de chargement · 44F port de déchargement · 44C date limite d'embarquement ·
 *   45A marchandises · 46A documents exigés · 47A conditions additionnelles · 71D frais ·
 *   48 délai de présentation · 49 instructions de confirmation.
 *
 * Prowide Core contrôle la syntaxe des champs ; les règles de validation réseau SWIFT complètes
 * (et le contrôle de conformité UCP 600) restent à la charge de la banque.
 */
public final class Mt700Demo {

    private Mt700Demo() {}

    static MT700 build() {
        MT700 mt = new MT700();
        mt.setSender("BNPAFRPPXXX"); // banque émettrice
        mt.setReceiver("BKCHCNBJXXX"); // banque notificatrice / désignée

        mt.append(new Field27("1/1"));
        mt.append(new Field40A("IRREVOCABLE"));
        mt.append(new Field20("LCFR20261128001"));
        mt.append(new Field31C("261128"));
        mt.append(new Field40E("UCP LATEST VERSION"));
        mt.append(new Field31D("270228PARIS"));
        mt.append(new Field50("IMPORTATEUR SARL\n12 RUE DE LA PAIX\n75002 PARIS FR"));
        mt.append(new Field59("EXPORTATEUR LTD\n88 NANJING ROAD\nSHANGHAI CN"));
        mt.append(new Field32B("EUR1250000,"));
        mt.append(new Field41A("BKCHCNBJXXX\nBY PAYMENT"));
        mt.append(new Field43P("NOT ALLOWED"));
        mt.append(new Field43T("NOT ALLOWED"));
        mt.append(new Field44E("SHANGHAI PORT, CHINA"));
        mt.append(new Field44F("LE HAVRE PORT, FRANCE"));
        mt.append(new Field44C("270115"));
        mt.append(new Field45A("50000 MT OF INDUSTRIAL GRADE WHEAT\nCIF LE HAVRE (INCOTERMS 2020)\nAS PER CONTRACT 2026/A"));
        mt.append(new Field46A(
                "+SIGNED COMMERCIAL INVOICE IN 3 ORIGINALS\n"
                        + "+FULL SET OF CLEAN ON BOARD BILLS OF LADING\n"
                        + "+CERTIFICATE OF ORIGIN ISSUED BY CHAMBER OF COMMERCE\n"
                        + "+PHYTOSANITARY CERTIFICATE"));
        mt.append(new Field47A("+ALL DOCUMENTS MUST STATE LC NUMBER LCFR20261128001"));
        mt.append(new Field71D("ALL BANK CHARGES OUTSIDE FRANCE\nARE FOR BENEFICIARY ACCOUNT"));
        mt.append(new Field48("21 DAYS AFTER SHIPMENT DATE"));
        mt.append(new Field49("WITHOUT"));
        return mt;
    }

    public static void main(String[] args) throws java.io.IOException {
        MT700 original = build();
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
                mt.getField20().getValue(),
                mt.getField32B().getCurrency(),
                mt.getField32B().getAmount(),
                mt.getSwiftMessage().getBlock4().getTags().size());
    }

    private static void check(String what, Object expected, Object actual) {
        if (!expected.equals(actual)) {
            throw new IllegalStateException(what + " : attendu <" + expected + "> mais lu <" + actual + ">");
        }
    }
}
