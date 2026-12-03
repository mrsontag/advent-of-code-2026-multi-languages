import java.nio.file.*;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class Main {
    public static void main(String[] args) throws Exception {
        Path path = Files.exists(Path.of("input.txt")) ? Path.of("input.txt") : Path.of("example.txt");
        List<String> lines = Files.readAllLines(path);
        System.out.println("Java: read " + lines.size() + " lines from " + path);
        Integer product = dayOneCode.productOf3MostCommon(lines.toArray(new String[0]));
        System.out.print("Product of three most common is:" + product);
        System.out.println("Part 2: TODO");
    }
}