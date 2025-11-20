import 'package:flutter/material.dart';

class Case {
  final String title;
  final IconData icon;
  final String image;
  final List<String> steps;
  Case({required this.title, required this.icon, required this.image, required this.steps});

  @override
  String toString() {
    return title;
  }
}
List<Case> cases = [
  Case(
    title: 'Burns',
    icon: Icons.local_fire_department,
    image: 'assets/burns.png',
    steps: [
      "Cool Immediately: Run the burn under cool or lukewarm running water for 10-20 minutes. Do NOT use ice.",
      "Remove Items: Gently remove rings, watches, and tight clothing before swelling begins.",
      "Cover Gently: Cover the burn with a sterile, non-adhesive dressing or a clean, dry cloth.",
      "No Blisters Popping: Do NOT pop blisters; they protect against infection.",
    ],
  ),
  Case(
    title: 'Choking',
    icon: Icons.warning,
    image: 'assets/choking.png',
    steps: [
      "Check & Call: Encourage coughing. If the person cannot breathe or speak, call emergency services (911/Local).",
      "5 Back Blows:Deliver 5 sharp blows between the shoulder blades with the heel of your hand.",
      "5 Abdominal Thrusts: Perform 5 quick, upward thrusts (Heimlich Maneuver) just above the navel.",
      "Repeat: Alternate between 5 back blows and 5 abdominal thrusts until the object is dislodged or help arrives.",
    ],
  ),
  Case(
    title: 'Cuts & Bleeding',
    icon: Icons.bloodtype,
    image: 'assets/cuts.png',
    steps: [
      "Direct Pressure: Use a clean cloth or gauze to apply firm, direct pressure on the wound.",
      "Elevate: Raise the injured limb above the level of the heart, if possible (unless a fracture is suspected).",
      "Secure Dressing: If blood soaks through,do not remove the first dressing. Place another on top.",
      "Bandage:Secure the dressings with a snug bandage once bleeding stops.",
    ],
  ),
  Case(
    title: 'Fractures',
    icon: Icons.accessibility_new,
    image: 'assets/fractures.png',
    steps: [
      "Call for Help: Call emergency services immediately. Keep the person still and warm.",
      "Stop Bleeding: If open, apply gentle pressure to control bleeding without disturbing the bone fragments.",
      "Immobilize (Splint):Do not try to realign. Gently immobilize the area above and below the fracture site.",
      "Ice (Indirect): Apply ice packs wrapped in cloth to reduce swelling and pain.",
    ],
  ),
];
