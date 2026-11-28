void main(){
  
    var uri = 'https://example.org/api?foo=some message';
    
    var encoded = Uri.encodeFull(uri);
    assert(encoded == 'https://example.org/api?foo=some%20message');
    
    var decoded = Uri.decodeFull(encoded);
    print(uri == decoded);
}
