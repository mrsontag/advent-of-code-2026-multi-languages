import java.nio.file.*;
import java.util.List;

public class Main {
    public static void main(String[] args) throws Exception {
        Path path = Files.exists(Path.of("input.txt")) ? Path.of("input.txt") : Path.of("example.txt");
        List<String> lines = Files.readAllLines(path);
        System.out.println("Java: read " + lines.size() + " lines from " + path);
        System.out.println("Part 1: TODO");
        System.out.println("Part 2: TODO");
    }
}
