import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/collection_entry/presentation/providers/bmc_dcs_collection_providers.dart';
import 'package:saras_pro/features/collection_entry/presentation/utils/bmc_dcs_day_sheet_pdf.dart';

void main() {
  test('BmcDcsDaySheetPdf.build returns non-empty PDF bytes', () async {
    final state = BmcDcsCollectionState(
      isLoading: false,
      selectedDate: '15-Oct-2026',
      truckSheetSNo: 'TS-1',
      arriveTime: '06:00',
      dispatchTime: '08:00',
      lastBmcSealNo: 'SEAL1',
      driverName: 'Ramesh',
      trips: [
        EditableTrip(
          vehicleNo: 'RJ14AB1234',
          tripNo: '1',
          gazeReading: '12.5',
          qty: '1000',
          fat: '4.1',
          snf: '8.2',
          temp: '5',
        ),
      ],
    );

    final bytes = await BmcDcsDaySheetPdf.build(
      state: state,
      mccName: 'Demo MCC',
      userName: 'Operator',
    );

    expect(bytes.length, greaterThan(100));
    // PDF magic header
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });
}
