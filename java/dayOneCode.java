import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

public class dayOneCode {
    public static int productOf3MostCommon(String[] numbers) throws Exception {
        Map<Integer, Integer> values = new HashMap<>();

        for (String stringValue : numbers) {
            int value = Integer.parseInt(stringValue);
            values.merge(value, 1, Integer::sum);
        }

        Integer[][] mostCommon = values.entrySet()
                .stream()
                .map(entry -> new Integer[] { entry.getKey(), entry.getValue() })
                .toArray(Integer[][]::new);

        Arrays.sort(mostCommon, (a, b) -> a[1] > b[1] ? -1 : (a[1] == b[1] ? 0 : 1));

        // int[][] mostCommon = { { 0, 0 }, { 0, 0 }, { 0, 0 } };

        // for (Map.Entry<Integer, Integer> entry : values.entrySet()) {
        // int count = entry.getValue();
        // int value = entry.getKey();
        // System.out.print(value + " - " + count + "\n");

        // for (int x = 0; x <= 2; x++) {
        // if (count > mostCommon[x][1]) {
        // System.out.print("Found - " + count + " is more than " + mostCommon[x][1] + "
        // for " + value + "\n");
        // mostCommon[x][1] = count;
        // mostCommon[x][0] = entry.getKey();
        // break;
        // }
        // }
        // }
        System.out.print(mostCommon[0][0] + " - " + mostCommon[1][0] + " - " + mostCommon[2][0] + "\n");

        return mostCommon[0][0] * mostCommon[1][0] * mostCommon[2][0];

    }
}