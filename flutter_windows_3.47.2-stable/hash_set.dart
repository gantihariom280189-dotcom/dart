import 'dart:collection';

void main() {
    // Create a new HashSet
    var set = HashSet<String>();
    
    // Add some elements to the set
    set.add('apple');
    set.add('banana');
    set.add('cherry');
    
    // Check if an element is in the set
    print(set.contains('apple')); // Output: true
    print(set.contains('pear')); // Output: false
    
    // Iterate over the set
    set.forEach((element) {
        print(element);
    });
}
