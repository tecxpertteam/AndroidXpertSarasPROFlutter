import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/rp_vlc_list/data/models/rp_vlc_models.dart';

void main() {
  test('RpVlcListResponse parses GetRPVLCList rows', () {
    final response = RpVlcListResponse.fromJson({
      'GetRPVLCList': [
        {
          'VLC_Code_VLC_Uploader': 'V001',
          'VLC_Code': 'C1',
          'VLC_Name': 'Society A',
          'Qty': '10',
          'RecoQty': '9',
          'DiffQty': '1',
          'NoOFFarmer': '5',
        },
      ],
    });
    expect(response.items, hasLength(1));
    expect(response.items!.first.vlcCodeUploader, 'V001');
    expect(response.items!.first.vlcName, 'Society A');
    expect(response.items!.first.diffQty, '1');
  });
}
