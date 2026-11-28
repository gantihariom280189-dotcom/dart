void main() {
  
  // Declaring value
  // of the variable
  int gfg = 2;
  switch ( gfg ){
    case 1:{
      print("GeeksforGeeks number 1");
    } break;
      
    // Empty case causes fall through
    case 2: 
    case 3:{
      print("GeeksforGeeks number 3");
    } break;
    default :{
      print("This is default case");
    } break;
  }
}
