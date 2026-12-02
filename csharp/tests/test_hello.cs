static string Greeting() => "Hello World!";

if (Greeting() != "Hello World!")
{
    Console.Error.WriteLine($"FAIL: unexpected greeting: {Greeting()}");
    return 1;
}
Console.WriteLine("ok");
return 0;
