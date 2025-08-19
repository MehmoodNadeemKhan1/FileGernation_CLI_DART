import 'dart:io';
import 'package:args/args.dart';
String content(String FileNames){
  var fileName = FileNames.replaceAll(".dart", "").capitalize();
  return '''
class $fileName {
  $fileName(){
  print("$fileName Created!");
       }
  }
  void main(List<String> arguments){
  $fileName();
  }
  ''';
}
void main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption(
      'feature',
      abbr: 'f',
      help: 'Specify an input feature.',
    );
  try {
    final results = parser.parse(arguments);
    var Directories = ["Data","Presentation"];
    var Datafiles =["api.dart","repository.dart","controller.dart"];
    var Presentationfiles = ["ui.dart","widgets.dart"];
   var basepath = '${Directory.current.path}${Platform.pathSeparator}bin${Platform.pathSeparator}src${Platform.pathSeparator}feature${Platform.pathSeparator}';
    for(var dirNames in Directories){
      var directory = Directory(basepath+results['feature']+Platform.pathSeparator+dirNames);
      if (results.wasParsed('feature')) {
        directory.createSync(recursive: true);
        if(dirNames=="Data") {
          for (var DatafileNames in Datafiles) {
            var files = File(
                basepath + results['feature']+ Platform.pathSeparator  + dirNames + Platform.pathSeparator + DatafileNames);
             files.parent.createSync(recursive: false);
            files.writeAsStringSync(content(DatafileNames),mode:FileMode.append );

          }
        }
          if(dirNames=="Presentation"){
          for(var PresentationfileNames in Presentationfiles) {
            var files = File(basepath +results['feature']+ Platform.pathSeparator + dirNames + Platform.pathSeparator +
                PresentationfileNames);
            files.parent.createSync(recursive: false);

            files.writeAsStringSync(content(PresentationfileNames),mode:FileMode.append );


          }
        }
      } else {
        print('No featured name entered');
      }

    }
  } on FormatException catch (e) {
    print('Error: ${e.message}');
  }
}
extension StringExtensions on String{
  String capitalize()=> this[0].toUpperCase()+substring(1);
}
