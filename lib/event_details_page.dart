// lib/event_details_page.dart

import 'package:flutter/material.dart';
import 'package:add_2_calendar/add_2_calendar.dart' as CalendarEventPackage; // Import with an alias

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// --- Event Data Model ---
class Event {
  final String id; // Unique ID for the event
  final String title;
  final String description;
  final String brief; // ADDED: Brief description for list view
  final DateTime date;
  final String time;
  final String location;
  final String? imageUrl; // Optional image URL for the event
  final bool isLimitedSeats;
  final int? maxSeats;
  int bookedSeats; // Mutable for demonstration of booking

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.brief, // ADDED to constructor
    required this.date,
    required this.time,
    required this.location,
    this.imageUrl,
    this.isLimitedSeats = false,
    this.maxSeats,
    this.bookedSeats = 0,
  });

  // Helper to calculate remaining seats
  int? get remainingSeats => isLimitedSeats && maxSeats != null ? maxSeats! - bookedSeats : null;

  // Helper to check if event is full
  bool get isFull => isLimitedSeats && remainingSeats != null && remainingSeats! <= 0;
}

class EventDetailsPage extends StatefulWidget {
  final Event event;

  const EventDetailsPage({super.key, required this.event});

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
  late Event _currentEvent;
  bool _isAttendingConfirmed = false; // State to track if attendance is confirmed/booked
  bool _isAddedToCalendar = false; // New state to track if event is added to calendar

  @override
  void initState() {
    super.initState();
    _currentEvent = widget.event;
    // In a real app, you would load these states from user preferences or a backend
    // For now, they default to false.
  }

  // Function to handle event booking for limited seats
  void _bookEvent() {
    // Step 1: Show confirmation popup with penalty warning
    showDialog(
      context: context,
      barrierDismissible: false, // User must tap a button to close
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text(
            'Confirm Booking',
            style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Are you sure you want to book a seat for "${_currentEvent.title}"?',
                style: const TextStyle(color: kTextColor, fontSize: 16),
              ),
              const SizedBox(height: 15),
              Text(
                '⚠️ Important: If you book a seat for a limited-capacity event and do not attend without a valid reason, your account will be banned for a full semester from attending all future limited-seat events.',
                style: TextStyle(
                  color: Colors.red.shade700,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Please ensure your availability before confirming.',
                style: TextStyle(color: kTextColor.withOpacity(0.7), fontSize: 14),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Dismiss dialog
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Dismiss dialog
                // Simulate booking success
                setState(() {
                  _currentEvent.bookedSeats++; // Increment booked seats
                  _isAttendingConfirmed = true; // Mark as confirmed
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Successfully booked a seat for "${_currentEvent.title}"!',
                      style: TextStyle(color: kBackgroundColor),
                    ),
                    backgroundColor: kPrimaryPink,
                  ),
                );
                // In a real app, you would send this booking to your backend
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryPink,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Confirm Booking', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    );
  }

  // Function to add the event to the user's calendar
  void _addEventToCalendar() {
    int startHour = 0;
    int startMinute = 0;
    try {
      final timeParts = _currentEvent.time.split(' ')[0].split(':');
      startHour = int.parse(timeParts[0]);
      startMinute = int.parse(timeParts[1]);

      if (_currentEvent.time.contains('PM') && startHour < 12) {
        startHour += 12;
      }
      if (_currentEvent.time.contains('AM') && startHour == 12) {
        startHour = 0;
      }
    } catch (e) {
      print("Error parsing event time: $e. Using default 00:00");
      startHour = 0;
      startMinute = 0;
    }

    final DateTime eventStartDateTime = DateTime(
      _currentEvent.date.year,
      _currentEvent.date.month,
      _currentEvent.date.day,
      startHour,
      startMinute,
    );

    final DateTime eventEndDateTime = eventStartDateTime.add(const Duration(hours: 2)); // Default 2-hour duration


    final CalendarEventPackage.Event calendarEvent = CalendarEventPackage.Event(
      title: _currentEvent.title,
      description: _currentEvent.description,
      location: _currentEvent.location,
      startDate: eventStartDateTime,
      endDate: eventEndDateTime,
      allDay: false,
    );

    CalendarEventPackage.Add2Calendar.addEvent2Cal(calendarEvent);
    setState(() {
      _isAddedToCalendar = true; // Mark as added to calendar
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Attempting to add "${_currentEvent.title}" to calendar...',
          style: TextStyle(color: kBackgroundColor),
        ),
        backgroundColor: Colors.blueGrey,
      ),
    );
  }

  // Function to handle "I will attend" for non-limited events
  void _confirmAttendance() {
    print('User confirmed attendance for: ${_currentEvent.title}');
    // In a real app, send attendance notification to backend

    setState(() {
      _isAttendingConfirmed = true; // Mark as confirmed
    });

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text(
            'Attendance Confirmed!',
            style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Great! Excited to see you at "${_currentEvent.title}"!',
                style: const TextStyle(color: kTextColor, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Removed "Add to Calendar" button from this popup, it's now on the main page
              TextButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop(); // Just dismiss
                },
                child: const Text('Close', style: TextStyle(color: kPrimaryPink)),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine if the primary action button (Book/Attend) should be enabled
    bool isPrimaryButtonDisabled = _isAttendingConfirmed || (_currentEvent.isLimitedSeats && _currentEvent.isFull);
    // Determine if the Add to Calendar button should be enabled
    bool isAddToCalendarButtonDisabled = !_isAttendingConfirmed || _isAddedToCalendar;


    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(
          _currentEvent.title,
          style: const TextStyle(
            color: kTextColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: kBackgroundColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: kTextColor),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Event Image (if available)
              if (_currentEvent.imageUrl != null && _currentEvent.imageUrl!.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    _currentEvent.imageUrl!,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        width: double.infinity,
                        color: kPrimaryPink.withOpacity(0.2),
                        child: const Center(
                          child: Icon(Icons.image_not_supported, size: 80, color: kPrimaryPink),
                        ),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 24),

              // Event Title (repeated for prominence below image)
              Text(
                _currentEvent.title,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 16),

              // Event Description
              Text(
                _currentEvent.description,
                style: TextStyle(
                  fontSize: 16,
                  color: kTextColor.withOpacity(0.8),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 30),

              // Event Details (Date, Time, Location)
              _buildDetailRow(Icons.calendar_today, 'Date:', '${_currentEvent.date.day}/${_currentEvent.date.month}/${_currentEvent.date.year}'),
              _buildDetailRow(Icons.access_time, 'Time:', _currentEvent.time),
              _buildDetailRow(Icons.location_on, 'Location:', _currentEvent.location),
              const SizedBox(height: 30),

              // Action Buttons Row
              Center(
                child: Wrap( // Use Wrap to allow buttons to wrap to next line if space is limited
                  spacing: 16.0, // Horizontal space between buttons
                  runSpacing: 16.0, // Vertical space between wrapped lines
                  alignment: WrapAlignment.center,
                  children: [
                    // Primary Action Button (Book My Seat / I Will Attend)
                    if (_currentEvent.isLimitedSeats)
                      ElevatedButton(
                        onPressed: isPrimaryButtonDisabled ? null : _bookEvent,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryPink,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 5,
                          disabledBackgroundColor: Colors.grey.shade300,
                          disabledForegroundColor: Colors.grey.shade600,
                        ),
                        child: Text(
                          _currentEvent.isFull
                              ? 'Event Full'
                              : (_isAttendingConfirmed ? 'Seat Booked!' : 'Book My Seat'),
                          style: TextStyle(
                            color: isPrimaryButtonDisabled ? Colors.grey.shade600 : kBackgroundColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    else // Not limited seats
                      ElevatedButton(
                        onPressed: isPrimaryButtonDisabled ? null : _confirmAttendance,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryPink,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 5,
                          disabledBackgroundColor: Colors.grey.shade300,
                          disabledForegroundColor: Colors.grey.shade600,
                        ),
                        child: Text(
                          _isAttendingConfirmed ? 'Attendance Confirmed!' : 'I Will Attend',
                          style: TextStyle(
                            color: isPrimaryButtonDisabled ? Colors.grey.shade600 : kBackgroundColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                    // Add to Calendar Button (appears after primary action, if not already added)
                    if (_isAttendingConfirmed) // Only show if attendance is confirmed
                      ElevatedButton.icon(
                        onPressed: isAddToCalendarButtonDisabled ? null : _addEventToCalendar,
                        icon: Icon(Icons.calendar_month, color: isAddToCalendarButtonDisabled ? Colors.grey.shade600 : kBackgroundColor),
                        label: Text(
                          _isAddedToCalendar ? 'Added to Calendar' : 'Add to Calendar',
                          style: TextStyle(
                            color: isAddToCalendarButtonDisabled ? Colors.grey.shade600 : kBackgroundColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryPink,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 5,
                          disabledBackgroundColor: Colors.grey.shade300,
                          disabledForegroundColor: Colors.grey.shade600,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20), // Extra space at bottom
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for consistent detail rows
  Widget _buildDetailRow(IconData icon, String title, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: kPrimaryPink, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: kTextColor,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    color: valueColor ?? kTextColor.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
