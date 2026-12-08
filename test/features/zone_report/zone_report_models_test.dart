import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/zone_report/data/models/zone_report_models.dart';

void main() {
  test('ZoneReportListResponse.summary parses register trip rows', () {
    final response = ZoneReportListResponse.summary({
      'MilkcollectionBMCDCSGetRegisterTrip': [
        {
          'SNO': '1',
          'Route_Code': 'R1',
          'Zone_Name': 'Zone A',
          'MCC_NAME': 'BMC One',
          'Mcc_Code_VLC_Uploader': 'U1',
          'Dispatch': 'Y',
          'OPBal': '10',
          'DCSQty': '20',
          'DispatchQty': '15',
          'LocalSaleQty': '2',
          'BalanceQty': '3',
          'PK_ID': '99',
        },
      ],
    });
    expect(response.rows, hasLength(1));
    final row = response.rows!.first;
    expect(row.routeCode, 'R1');
    expect(row.isDispatched, isTrue);
    expect(row.pkId, '99');
    expect(row.balanceQty, '3');
  });

  test('ZoneReportListResponse.routeWise parses route-wise rows', () {
    final response = ZoneReportListResponse.routeWise({
      'MilkcollectionBMCDCSGetZoneReportRouteWise': [
        {
          'SNO': '2',
          'Route_Code': 'R2',
          'OPBal': '1',
          'DCSQty': '2',
          'DispatchQty': '3',
          'LocalSaleQty': '0',
          'BalanceQty': '0',
        },
      ],
    });
    expect(response.rows, hasLength(1));
    expect(response.rows!.first.routeCode, 'R2');
    expect(response.rows!.first.isDispatched, isFalse);
  });
}
