import 'package:logger/web.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

final logger = Logger();

final base_url = dotenv.env['url'];
