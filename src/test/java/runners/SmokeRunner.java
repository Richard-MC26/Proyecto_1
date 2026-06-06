
package runners;

import com.intuit.karate.junit5.Karate;

class smokeRunner {
@Karate.Test
Karate smoke() {
    return Karate.run("classpath:features")
            .tags("@smoke");
}}