 package Karate_Runner;

import org.testng.annotations.Test;

import com.intuit.karate.Runner;



public class KarateTestRunner {
	   @Test
	    public void runKarateTests() {
	        // Run all feature files in the package
	        Runner.path("classpath:features").tags("@playlist").parallel(1);
	    }
}