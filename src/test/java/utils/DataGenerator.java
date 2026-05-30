package utils;

import java.util.UUID;

public class DataGenerator {

    public static String randomName() {
        return "user-" + UUID.randomUUID();
    }
}
