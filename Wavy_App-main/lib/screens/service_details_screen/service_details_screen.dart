import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:wavy_app/components/elevated_button_component/elevated_button_component.dart';
import 'package:wavy_app/models/service_model.dart';
import 'package:wavy_app/screens/service_details_screen/bloc/service_bloc.dart';
import 'package:intl/intl.dart';

class ServiceDetailsScreen extends StatefulWidget {
  const ServiceDetailsScreen({
    super.key,
    required this.services,
  });
  final ServiceModel services;

  @override
  State<ServiceDetailsScreen> createState() => _ServiceDetailsScreenState();
}

class _ServiceDetailsScreenState extends State<ServiceDetailsScreen> {
  String _selectedDate = '';
  void _onSelectionChanged(DateRangePickerSelectionChangedArgs args) {
    setState(() {
      if (args.value is DateTime) {
        DateTime selectedDate = args.value;

        _selectedDate = DateFormat("yyyy-MM-dd HH:mm:ss").format(selectedDate);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ServiceBloc(),
      child: Builder(builder: (context) {
        final bloc = context.read<ServiceBloc>();
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            automaticallyImplyLeading: true,
            foregroundColor: Colors.grey,
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    // Service Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade300)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // Service Name & Rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Rating
                              Row(
                                children: List.generate(5, (index) {
                                  return Icon(
                                    index < double.parse(widget.services.rating)
                                        ? Icons.star
                                        : Icons.star_border,
                                    color: Colors.black87,
                                    size: 14,
                                  );
                                }),
                              ),
                              Text(
                                widget.services.serviceName,
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),

                          // Description Box
                          Text(
                            widget.services.description,
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'ر.س ${widget.services.servicePrice}',
                                style: const TextStyle(color: Colors.orange),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          _buildSelectableField("معالج بروتين"),
                          const SizedBox(height: 8),
                          _buildSelectableField(" الأخصائية هدى"),
                          const SizedBox(height: 20),
                          TextField(
                            controller: TextEditingController(),
                            autofocus: true,
                            cursorHeight: 20,
                            maxLines: 4,
                            textAlign: TextAlign.center,
                            decoration: InputDecoration(
                              hintText: "هل لديك اي ملاحظة؟",
                              alignLabelWithHint: true,
                              hintStyle: TextStyle(color: Colors.grey.shade500),
                              filled: true,
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.grey.shade300,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              fillColor: Colors.white,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          )
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Time Selection Grid
                    SfDateRangePicker(
                      backgroundColor: Colors.white,
                      todayHighlightColor: const Color(0xff897AFB),
                      selectionColor: const Color(0xff897AFB),
                      showNavigationArrow: true,
                      showActionButtons: true,
                      confirmText: 'تم',
                      cancelText: 'الغاء',
                      headerStyle: const DateRangePickerHeaderStyle(
                          textStyle: TextStyle(color: Colors.black),
                          backgroundColor: Colors.white),
                      onSelectionChanged: _onSelectionChanged,
                      selectionMode: DateRangePickerSelectionMode.single,
                    ),
                    const SizedBox(height: 20),
                    // Booking Button
                    Center(
                      child: BlocBuilder<ServiceBloc, ServiceState>(
                        builder: (context, state) {
                          return CustomElevatedButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  barrierDismissible: true,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                            color: Colors.black),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      contentPadding: const EdgeInsets.all(20),
                                      content: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const SizedBox(height: 20),

                                          // Payment Options
                                          Row(
                                            spacing: 10,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Image.asset(
                                                'assets/png/mada.png',
                                                width: 70,
                                              ),
                                              Image.asset(
                                                'assets/png/visa.png',
                                                width: 70,
                                              ),
                                              Image.asset(
                                                'assets/png/cash.png',
                                                width: 70,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 60),

                                          // Confirm Booking Button
                                          CustomElevatedButton(
                                              onPressed: () {
                                                bloc.add(BookServiceEvent(
                                                    serviceId: widget
                                                        .services.serviceId,
                                                    salonId:
                                                        widget.services.salonId,
                                                    bookingTime:
                                                        _selectedDate));
                                                Navigator.of(context).pop();
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        100)),
                                                    content: const Text(
                                                      'تم حجز الخدمة بنجاح',
                                                      style: TextStyle(
                                                          color: Colors.black),
                                                      textAlign:
                                                          TextAlign.right,
                                                    ),
                                                    backgroundColor:
                                                        const Color(0xff25B6DC),
                                                    duration: const Duration(
                                                        seconds: 2),
                                                  ),
                                                );
                                              },
                                              backgroundColor:
                                                  const Color(0xff897AFB),
                                              text: 'حجز',
                                              textColor: Colors.white),
                                          const SizedBox(
                                            height: 20,
                                          )
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              backgroundColor: const Color(0xff897AFB),
                              text: 'حجز',
                              textColor: Colors.white);
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSelectableField(String text) {
    return Material(
      color: Colors.white,
      shadowColor: Colors.grey,
      elevation: 1,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 40,
        width: 200,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
          ),
        ),
      ),
    );
  }
}
