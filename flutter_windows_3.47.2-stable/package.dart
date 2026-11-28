import 'package:xml/xml.dart' as xml;

void main() {
    final xmlString = '''
    <?xml version="1.0"?>
    <bookshelf>
      <book>
        <title lang="english">Growing a Language</title>
        <price>29.99</price>
      </book>
      <book>
        <title lang="english">Learning XML</title>
        <price>39.95</price>
      </book>
      <price>132.00</price>
    </bookshelf>
    ''';
    
    final document = xml.XmlDocument.parse(xmlString);
    print('Root Element: ${document.rootElement.name}');
}
