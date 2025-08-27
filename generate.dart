import 'dart:io';

void main(List<String> args) {
  if (args.isEmpty) {
    print("Usage:");
    print("  dart run tool/generate.dart init");
    print("  dart run tool/generate.dart feature <name>");
    return;
  }

  switch (args[0]) {
    case 'init':
      _createBaseStructure();
      break;
    case 'feature':
      if (args.length < 2) {
        print("Please provide a feature name.");
        return;
      }
      _createFeature(args[1]);
      break;
    default:
      print("Unknown command.");
  }
}

void _createBaseStructure() {
  final dirs = [
    'lib/app/router',
    'lib/core/constants',
    'lib/core/error',
    'lib/core/network',
    'lib/core/usecases',
    'lib/core/utils',
    'lib/features',
  ];

  for (var dir in dirs) {
    Directory(dir).createSync(recursive: true);
  }

  File('lib/main.dart').createSync();
  File('lib/app/app.dart').createSync();
  File('lib/app/router/app_router.dart').createSync();
  File('lib/core/constants/api_constants.dart').createSync();
  File('lib/core/error/exceptions.dart').createSync();
  File('lib/core/error/failures.dart').createSync();
  File('lib/core/network/network_info.dart').createSync();
  File('lib/core/usecases/usecase.dart').createSync();
  File('lib/core/utils/injection_container.dart').createSync();

  print("✅ Base clean architecture structure created.");
}

void _createFeature(String name) {
  final base = 'lib/features/$name';
  final dirs = [
    '$base/data/datasources',
    '$base/data/models',
    '$base/data/repositories',
    '$base/domain/entities',
    '$base/domain/repositories',
    '$base/domain/usecases',
    '$base/presentation/bloc',
    '$base/presentation/pages',
    '$base/presentation/widgets',
  ];

  for (var dir in dirs) {
    Directory(dir).createSync(recursive: true);
  }

  // minimal starter files
  File('$base/domain/entities/${name}.dart').createSync();
  File('$base/domain/repositories/${name}_repository.dart').createSync();
  File('$base/data/repositories/${name}_repository_impl.dart').createSync();
  File('$base/presentation/bloc/${name}_bloc.dart').createSync();
  File('$base/presentation/bloc/${name}_event.dart').createSync();
  File('$base/presentation/bloc/${name}_state.dart').createSync();
  File('$base/presentation/pages/${name}_page.dart').createSync();

  print("✅ Feature '$name' structure created.");
}
