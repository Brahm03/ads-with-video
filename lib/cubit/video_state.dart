import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';

part 'video_cubit.dart';

class VideoState {
  VideoStatus status;
  File? videoFile;
  VideoState({
    this.videoFile,
    this.status = VideoStatus.initial,
  });
}

enum VideoStatus { error, initial, loading, success }
