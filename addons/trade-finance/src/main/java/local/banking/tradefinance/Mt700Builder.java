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
import com.prowidesoftware.swift.model.mt.mt7xx.MT700;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.regex.Pattern;

/**
 * Construit un MT700 (émission de crédit documentaire) à partir d'une {@link LcRequest}.
 *
 * Contrôles faits ici, car Prowide Core ne les fait pas à la construction :
 * jeu de caractères SWIFT « X », longueur de ligne (35 pour les parties, 65 pour les textes libres),
 * nombre de lignes et format du montant.
 */
public final class Mt700Builder {
    private static final DateTimeFormatter YYMMDD = DateTimeFormatter.ofPattern("yyMMdd");
    private static final Pattern SWIFT_X = Pattern.compile("[A-Za-z0-9/\\-?:().,'+ \\n]*");
    private static final Pattern BIC = Pattern.compile("[A-Z]{4}[A-Z]{2}[A-Z0-9]{2}([A-Z0-9]{3})?");

    private Mt700Builder() {}

    public static MT700 build(LcRequest r) {
        require(r.reference != null && r.reference.matches("[A-Za-z0-9]{1,16}"), "reference : 1 à 16 caractères alphanumériques");
        require(r.issuingBic != null && BIC.matcher(r.issuingBic).matches(), "issuingBic invalide");
        require(r.advisingBic != null && BIC.matcher(r.advisingBic).matches(), "advisingBic invalide");
        require(r.currency != null && r.currency.matches("[A-Z]{3}"), "currency : code ISO sur 3 lettres");

        LocalDate issue = date(r.issueDate, "issueDate");
        LocalDate expiry = date(r.expiryDate, "expiryDate");
        require(expiry.isAfter(issue), "expiryDate doit suivre issueDate");
        require(r.expiryPlace != null && !r.expiryPlace.isBlank() && r.expiryPlace.length() <= 29, "expiryPlace : 1 à 29 caractères");

        BigDecimal amount = new BigDecimal(required(r.amount, "amount"));
        require(amount.signum() > 0, "amount doit être positif");
        require(amount.scale() <= 2, "amount : 2 décimales au maximum");

        MT700 mt = new MT700();
        mt.setSender(r.issuingBic);
        mt.setReceiver(r.advisingBic);
        mt.append(new Field27("1/1"));
        mt.append(new Field40A("IRREVOCABLE"));
        mt.append(new Field20(r.reference));
        mt.append(new Field31C(issue.format(YYMMDD)));
        mt.append(new Field40E(text(r.applicableRules, "applicableRules", 1, 30)));
        mt.append(new Field31D(expiry.format(YYMMDD) + text(r.expiryPlace, "expiryPlace", 1, 29)));
        mt.append(new Field50(lines(r.applicant, "applicant", 4, 35)));
        mt.append(new Field59(lines(r.beneficiary, "beneficiary", 5, 35)));
        mt.append(new Field32B(r.currency + swiftAmount(amount)));
        String availableWith = r.availableWithBic != null ? r.availableWithBic : r.advisingBic;
        require(BIC.matcher(availableWith).matches(), "availableWithBic invalide");
        mt.append(new Field41A(availableWith + "\n" + text(r.availableBy, "availableBy", 1, 35)));
        mt.append(new Field43P(text(r.partialShipments, "partialShipments", 1, 11)));
        mt.append(new Field43T(text(r.transshipment, "transshipment", 1, 11)));
        mt.append(new Field44E(text(r.portLoading, "portLoading", 1, 65)));
        mt.append(new Field44F(text(r.portDischarge, "portDischarge", 1, 65)));
        mt.append(new Field44C(date(r.latestShipment, "latestShipment").format(YYMMDD)));
        mt.append(new Field45A(lines(r.goods, "goods", 100, 65)));
        mt.append(new Field46A(lines(prefix(r.documents), "documents", 100, 65)));
        if (r.additional != null && !r.additional.isEmpty()) {
            mt.append(new Field47A(lines(prefix(r.additional), "additional", 100, 65)));
        }
        if (r.charges != null && !r.charges.isEmpty()) {
            mt.append(new Field71D(lines(r.charges, "charges", 6, 35)));
        }
        mt.append(new Field48(text(r.presentationPeriod, "presentationPeriod", 1, 35)));
        mt.append(new Field49(text(r.confirmation, "confirmation", 1, 7)));
        return mt;
    }

    /** Montant SWIFT : virgule décimale obligatoire (« 1250000, » ou « 1250000,50 »), sans séparateur de milliers. */
    static String swiftAmount(BigDecimal amount) {
        String plain = amount.stripTrailingZeros().toPlainString();
        if (plain.contains(".")) {
            return plain.replace('.', ',');
        }
        return amount.toBigInteger() + ",";
    }

    private static List<String> prefix(List<String> items) {
        return items == null ? null : items.stream().map(s -> s.startsWith("+") ? s : "+" + s).toList();
    }

    private static String lines(List<String> items, String name, int maxLines, int maxWidth) {
        require(items != null && !items.isEmpty(), name + " : au moins une ligne");
        require(items.size() <= maxLines, name + " : " + maxLines + " lignes au maximum");
        for (String line : items) {
            require(line.length() <= maxWidth, name + " : ligne de plus de " + maxWidth + " caractères : « " + line + " »");
        }
        return text(String.join("\n", items), name, 1, Integer.MAX_VALUE);
    }

    private static String text(String value, String name, int min, int max) {
        String v = required(value, name);
        require(v.length() >= min && v.length() <= max, name + " : longueur " + min + " à " + max);
        require(SWIFT_X.matcher(v).matches(), name + " : caractère hors jeu SWIFT (accents et symboles interdits) : « " + v + " »");
        return v;
    }

    private static String required(String value, String name) {
        require(value != null && !value.isBlank(), name + " : obligatoire");
        return value;
    }

    private static LocalDate date(String iso, String name) {
        try {
            return LocalDate.parse(required(iso, name));
        } catch (java.time.format.DateTimeParseException e) {
            throw new IllegalArgumentException(name + " : date ISO attendue (yyyy-MM-dd)");
        }
    }

    private static void require(boolean ok, String message) {
        if (!ok) {
            throw new IllegalArgumentException(message);
        }
    }
}
