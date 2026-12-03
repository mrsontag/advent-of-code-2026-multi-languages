// The class name matches the file name, as in the other languages.

public class test_hello {
    static String greeting() {
        return "Hello World!";
    }

    public static void main(String[] args) {
        if (!greeting().equals("Hello World!")) {
            System.err.println("FAIL: unexpected greeting: " + greeting());
            System.exit(1);
        }
        System.out.println("ok");
    }
}
