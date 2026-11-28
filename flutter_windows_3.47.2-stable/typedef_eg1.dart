// Dart program to show the usage of typedef
// Defining alias name
typedef GeeksForGeeks(int a, int b);

// Defining Geek1 function
Geek1(int a, int b) {
    print("This is Geek1");
    print("$a and $b are lucky geek numbers !!");
}

// Defining Geek2 function
Geek2(int a, int b) {
    print("This is Geek2");
    print("$a + $b is equal to ${a + b}.");
}

// Main Function
void main() {
    // Using alias name to define
    // number with Geek1 function
    GeeksForGeeks number = Geek1;
    // Calling number
    number(1, 2);
    
    // Redefining number
    // with Geek2 function
    number = Geek2;
    // Calling number
    number(3, 4);
}
