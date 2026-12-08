import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/vlc_zone_list/data/models/vlc_zone_list_models.dart';

void main() {
  test('VlcZoneListResponse parses VLCData rows', () {
    final response = VlcZoneListResponse.fromJson({
      'VLCData': [
        {
          'VLC_Code_VLC_Uploader': 'U100',
          'VLC_Code': 'C100',
          'VLC_Name': 'Society One',
          'MCC_NAME': 'BMC A',
          'Zone_Name': 'North',
        },
      ],
    });
    expect(response.items, hasLength(1));
    expect(response.items!.first.vlcCodeUploader, 'U100');
    expect(response.items!.first.vlcName, 'Society One');
    expect(response.items!.first.mccName, 'BMC A');
    expect(response.items!.first.zoneName, 'North');
  });
}
