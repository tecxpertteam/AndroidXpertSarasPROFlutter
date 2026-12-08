/// `TSPL_FILE_INFO.File_Name` is 50 characters. Image picker names such as
/// `scaled_<uuid><timestamp>.jpg` are longer and the upload API rejects them.
const int kServerFileNameMaxLength = 50;

String serverUploadFileName(String rawName, {String fallback = 'photo.jpg'}) {
  var name = rawName.trim();
  if (name.isEmpty) name = fallback;
  if (name.length <= kServerFileNameMaxLength) return name;

  final dot = name.lastIndexOf('.');
  final hasExt = dot > 0 && name.length - dot <= 5;
  final ext = hasExt ? name.substring(dot) : '';
  final stem = hasExt ? name.substring(0, dot) : name;
  final budget = kServerFileNameMaxLength - ext.length;
  if (budget <= 0) return name.substring(0, kServerFileNameMaxLength);

  final shortStem = stem.length <= budget
      ? stem
      : stem.substring(stem.length - budget);
  return '$shortStem$ext';
}
