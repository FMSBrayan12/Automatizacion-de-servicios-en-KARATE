package fakeRestApi;

import com.intuit.karate.junit5.Karate;

public class RunnerTest {

    @Karate.Test
    Karate testAll() {
        return Karate.run().relativeTo(getClass());
    }

    // Método main alternativo (como el del instructor)
    public static void main(String[] args) {
        com.intuit.karate.Runner.path("src/test/java/fakeRestApi")
                .outputCucumberJson(true)
                .parallel(1);
    }
}
