import org.springframework.security.crypto.bcrypt.BCrypt;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;

class HashPasswords {
    public static void main(String[] args) throws Exception {
        try (var reader = new BufferedReader(new InputStreamReader(System.in, StandardCharsets.UTF_8))) {
            String value;
            while ((value = reader.readLine()) != null) {
                System.out.println(BCrypt.hashpw(value, BCrypt.gensalt(12)));
            }
        }
    }
}
