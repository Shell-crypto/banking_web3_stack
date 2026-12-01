package local.banking.tradefinance;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.prowidesoftware.swift.model.mt.AbstractMT;
import com.prowidesoftware.swift.model.mt.mt7xx.MT700;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Lit une {@link LcRequest} JSON sur l'entrée standard, écrit sur la sortie standard un JSON
 * {@code {"swift": "...", "fields": {...}, "roundTrip": true}}. Code retour 2 et {@code {"error": "..."}} si la demande est invalide.
 */
public final class Mt700Cli {
    private static final Gson GSON = new GsonBuilder().disableHtmlEscaping().create();

    private Mt700Cli() {}

    public static void main(String[] args) throws IOException {
        String input = new String(System.in.readAllBytes(), StandardCharsets.UTF_8);
        try {
            LcRequest request = GSON.fromJson(input, LcRequest.class);
            if (request == null) {
                throw new IllegalArgumentException("entrée JSON vide");
            }
            MT700 mt = Mt700Builder.build(request);
            String swift = mt.message();

            // Relecture : le message produit doit se parser à l'identique.
            AbstractMT parsed = AbstractMT.parse(swift);
            if (!(parsed instanceof MT700 back)
                    || !back.getField20().getValue().equals(request.reference)
                    || back.getSwiftMessage().getBlock4().getTags().size() != mt.getSwiftMessage().getBlock4().getTags().size()) {
                throw new IllegalStateException("aller-retour SWIFT incohérent");
            }

            Map<String, Object> fields = new LinkedHashMap<>();
            fields.put("20", back.getField20().getValue());
            fields.put("32B", back.getField32B().getCurrency() + back.getField32B().getAmount());
            fields.put("31D", back.getField31D().getValue());
            fields.put("tagCount", back.getSwiftMessage().getBlock4().getTags().size());

            Map<String, Object> out = new LinkedHashMap<>();
            out.put("messageType", "MT700");
            out.put("swift", swift);
            out.put("fields", fields);
            out.put("roundTrip", true);
            System.out.println(GSON.toJson(out));
        } catch (IllegalArgumentException | com.google.gson.JsonParseException e) {
            System.out.println(GSON.toJson(Map.of("error", String.valueOf(e.getMessage()))));
            System.exit(2);
        } catch (Exception e) {
            System.out.println(GSON.toJson(Map.of("error", e.getClass().getSimpleName() + " : " + e.getMessage())));
            System.exit(3);
        }
    }
}
