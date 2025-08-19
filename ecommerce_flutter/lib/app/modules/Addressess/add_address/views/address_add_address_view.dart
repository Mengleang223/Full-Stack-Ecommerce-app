import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../data/model/address_req.model.dart' as req;
import '../controllers/address_add_address_controller.dart';

// import '../../../../data/models/addresses.req.model.dart' as req;
// import '../controllers/addresses_add_address_controller.dart';

class AddressesAddAddressView extends StatefulWidget {
  const AddressesAddAddressView({Key? key}) : super(key: key);

  @override
  State<AddressesAddAddressView> createState() => _AddNewAddressScreenState();
}

class _AddNewAddressScreenState extends State<AddressesAddAddressView> {
  final TextEditingController addressController = TextEditingController();
  late GoogleMapController mapController;
  String _currentAddress = '';
  bool _isLocationSelected = false;
  final controller = Get.put(AddressAddAddressController());
  late req.AddressRequest addresses;

  LatLng _currentPosition =
  const LatLng(11.562108, 104.888535); // Default position

  @override
  void initState() {
    super.initState();
    // _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Location services are disabled.')),
      );
      return;
    }

    // Check for location permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location permissions are denied.')),
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Location permissions are permanently denied.')),
      );
      return;
    }

    // Get the current position
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      setState(() {
        _currentPosition = LatLng(position.latitude, position.longitude);
        print("Current Position: $_currentPosition");
      });

      // Move the map camera to the current location
      mapController.animateCamera(CameraUpdate.newLatLng(_currentPosition));
      _isLocationSelected = true;
      // Fetch addresses from coordinates
      _getAddressFromLatLng(
          _currentPosition.latitude, _currentPosition.longitude);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to get current location: $e')),
      );
    }
  }

  Future<void> _getAddressFromLatLng(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
      await placemarkFromCoordinates(latitude, longitude);
      Placemark place = placemarks[0];

      setState(() {
        _currentAddress =
        " ${place.street}, ${place.subLocality}, ${place.locality}, ${place.country} , ${place.postalCode}";
        addressController.text = _currentAddress;
      });

      print("line 2 addresses ${place.subLocality}");
      //line 1
      print("line 1 addresses ${place.street}");
      addresses = req.AddressRequest(


        line1: place.street ?? "",
        latitude: _currentPosition.latitude,
        longitude: _currentPosition.longitude,
        city: place.locality ?? "Phnom Penh",
        state: place.administrativeArea ?? "Phnom Penh",
        country: place.country ?? "",
        postalCode: 12000,
        isDefault: true,
        recipientName: 'Mengleang',
        phone: '+855123456781',
         // Replace with the actual place ID
         // or from Google Places API if available
      );

    } catch (e) {
      setState(() {
        _currentAddress = "Failed to get addresses: $e";
      });
    }
  }

  void confirmAddress() {
    if (_isLocationSelected) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Save Address?'),
            content: const Text('Do you want to save this addresses?'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text('Yes'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text('No'),
              ),
            ],
          );
        },
      );
    } else {
      Navigator.pop(context);
    }
  }

//_updateAddressFromMap
  Future<void> _updateAddressFromMap(LatLng newPosition) async {
    try {
      // Update the current position
      setState(() {
        _currentPosition = newPosition;
      });

      // Fetch addresses from new coordinates
      List<Placemark> placemarks = await placemarkFromCoordinates(
          newPosition.latitude, newPosition.longitude);
      Placemark place = placemarks[0];

      setState(() {
        _currentAddress =
        "${place.street}, ${place.subLocality}, ${place.locality}, ${place.country}, ${place.postalCode}";
        addressController.text = _currentAddress;
      });
      print("line 2 addresses ${place.subLocality}");
      //line 1
      print("line 1 addresses ${place.street}");
      addresses = req.AddressRequest(
        line1: place.street ?? "",
        latitude: _currentPosition.latitude,
        longitude: _currentPosition.longitude,
        city: place.locality ?? "Phnom Penh",
        state: place.administrativeArea ?? "Phnom Penh",
        country: place.country ?? "",
        postalCode: 12000,
        isDefault: true,
        recipientName: 'Mengleang',
        phone: '+855123456781',
      );
    } catch (e) {
      //mounted
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to get addresses: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            confirmAddress();
          },
        ),
        title: const Text('Address'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.save_alt),
            onPressed: () {
              print(addresses.toJson());

              controller.saveAddress(addresses);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Google Map
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: _currentPosition,
                    zoom: 15,
                  ),
                  onMapCreated: (controller) {
                    mapController = controller;
                  },
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  onCameraMove: (position) {
                    // Update address as the user moves the map
                    _updateAddressFromMap(position.target);
                  },
                ),
                const Center(
                  child: Icon(Icons.location_pin, size: 40, color: Colors.pink),
                ),
              ],
            ),
          ),

          // Address Input Field
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextFormField(
              controller: addressController,
              decoration: InputDecoration(
                hintText: 'Enter your addresses',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    addressController.clear();
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          // Illustration and Instructions
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/images.png',
                  // Replace with your image path
                  height: 120,
                ),
                const SizedBox(height: 16.0),
                const Text(
                  'Enter an addresses or move the pin to the correct location on the map.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.0, color: Colors.black87),
                ),
              ],
            ),
          ),

          // "Use My Current Location" Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextButton(
              onPressed: _getCurrentLocation,
              child: const Text(
                'Use my current location',
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.pink,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

