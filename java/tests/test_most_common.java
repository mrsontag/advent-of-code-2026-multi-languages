
// The class name matches the file name, as in the other languages.
import java.util.Arrays;

public class test_most_common {

    public static void main(String[] args) throws Exception {

        int[] testDataInt = { 1, 2, 3, 3, 3, 4, 4, 5, 6, 7, 9, 9, 9, 9, 9, 11, 11, 15, 15, 15 };
        String[] testData = Arrays.stream(testDataInt)
                .mapToObj(String::valueOf)
                .toArray(String[]::new);
        int expected = 3 * 9 * 15;
        int result = dayOneCode.productOf3MostCommon(testData);

        if (expected != result) {
            System.err.println("FAIL: incorrect most common product: Expected " + expected + " but got " + result);
            System.exit(1);
        }
        System.out.println("ok");
    }
}
