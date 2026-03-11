import 'package:ecommerceapp/shared/colors.dart';
import 'package:ecommerceapp/shared/appbar.dart';
import 'package:flutter/material.dart';

class Details extends StatefulWidget {
  final String imgPath;
  final double price;
  final String location;

  const Details(this.imgPath, this.price, this.location, {super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Details screen"),
        backgroundColor: appBarGreen,
        elevation: 5,
        actions: [Appbar()],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Image.asset(widget.imgPath)),

              const SizedBox(height: 10),

              Text(
                "${widget.price} \$",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: Colors.pinkAccent.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      "New",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  Row(
                    children: List.generate(
                      5,
                      (index) =>
                          const Icon(Icons.star, color: Colors.amber, size: 25),
                    ),
                  ),

                  Row(
                    children: [
                      const Icon(Icons.location_pin, size: 25),
                      const SizedBox(width: 4),
                      Text(widget.location),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),

              Text("Details : ", style: TextStyle(fontSize: 18)),
              Text(
                '''
Apple iPhone Air, 256GB, Sky Blue

Brand: APPLE
Capacity: 256GB
Screen Size: 6.5 Inch
Ram: 12GB
Network: 5G
Main Camera: 48MP
Operating System: IOS26
Color: Sky Blue

More Features

Display & Design:

6.50-inch Super Retina XDR OLED display, resolution 2736×1260, ~460 ppi.
Always-On display + Dynamic Island.
Pro Motion with adaptive refresh rate up to 120Hz.
HDR support (for photos/videos) and True Tone + Wide color (P3).
Very high outdoor brightness (~3000 nits) plus typical brightness ~1000 nits.
Materials: Titanium frame; Ceramic Shield 2 front.

Cameras & Imaging:

Rear cameras:
• 48 MP “Fusion” main camera, f/1.6 with sensor-shift OIS.
• 48 MP 2× Telephoto lens with sensor-shift OIS.
Front camera: 18 MP with autofocus.
Advanced photo features: Night Mode, Deep Fusion, Smart HDR 5.

Video capabilities:
• 4K Dolby Vision up to 60fps.
• 1080p Dolby Vision up to 60fps.
• Slow-motion 1080p at 120fps & 240fps.

Performance & Hardware:

Chipset: Apple A19 Pro.
6-core CPU (2 performance + 4 efficiency cores).
5-core GPU + Neural Engine.
''',
                maxLines: isExpanded ? null : 5,
                overflow: TextOverflow.fade,
                style: TextStyle(fontSize: 14, height: 1.5),
              ),

              Center(
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      isExpanded = !isExpanded;
                    });
                  },
                  child: Text(
                    isExpanded ? "Show less" : "Show more",
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
