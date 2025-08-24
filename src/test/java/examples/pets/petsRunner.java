package examples.pets;

import com.intuit.karate.junit5.Karate;

public class petsRunner {
    @Karate.Test
    Karate getPets(){
        return Karate.run("pets").relativeTo(getClass());
    }
}
