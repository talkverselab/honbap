import 'package:flutter/foundation.dart';

/// 다른 화면에서 "이 말로 찾기"를 부탁하는 길. 값이 들어오면 찾기 탭으로 옮겨 그 말로 검색한다.
final ValueNotifier<String?> findRequest = ValueNotifier<String?>(null);
