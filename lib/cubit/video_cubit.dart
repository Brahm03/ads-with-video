part of 'video_state.dart';

class VideoCubit extends Cubit<VideoState> {
  VideoCubit() : super(VideoState());

  Future<void> pickVideo() async {
    emit(VideoState(status: VideoStatus.loading));
    final result = await FilePicker.platform
        .pickFiles(type: FileType.video, allowMultiple: false);

    if (result != null) {
      emit(VideoState(
          status: VideoStatus.success,
          videoFile: File(result.files.first.path!)));
    }
  }
}
