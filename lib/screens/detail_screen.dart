import 'package:flutter/material.dart';
import '../models/item_model.dart';

class DetailScreen extends StatelessWidget {
  final ItemModel item;
  final bool isSaved;
  final VoidCallback onSave;
  final VoidCallback onRemove;

  const DetailScreen({
    super.key,
    required this.item,
    required this.isSaved,
    required this.onSave,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    // Example mock details for demonstration
    final details = _getDetails(item.name, item.type);
    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Type: ${item.type}', style: TextStyle(fontSize: 18)),
              SizedBox(height: 20),
              if (details['map'] != null)
                Container(
                  height: 180,
                  color: Colors.grey[300],
                  child: Center(child: Text('Map of ${item.name} (mock)')),
                ),
              SizedBox(height: 20),
              if (details['publicPlaces'] != null)
                Text(
                  'Public Places:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              if (details['publicPlaces'] != null)
                ...details['publicPlaces'].map<Widget>(
                  (place) =>
                      ListTile(leading: Icon(Icons.place), title: Text(place)),
                ),
              if (details['companies'] != null)
                Text(
                  'Corporate Companies:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              if (details['companies'] != null)
                ...details['companies'].map<Widget>(
                  (company) => ListTile(
                    leading: Icon(Icons.business),
                    title: Text(company),
                  ),
                ),
              if (details['malls'] != null)
                Text(
                  'Shopping Malls:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              if (details['malls'] != null)
                ...details['malls'].map<Widget>(
                  (mall) => ListTile(
                    leading: Icon(Icons.shopping_cart),
                    title: Text(mall),
                  ),
                ),
              if (details['schools'] != null)
                Text('Schools:', style: TextStyle(fontWeight: FontWeight.bold)),
              if (details['schools'] != null)
                ...details['schools'].map<Widget>(
                  (school) => ListTile(
                    leading: Icon(Icons.school),
                    title: Text(school),
                  ),
                ),
              if (details['colleges'] != null)
                Text(
                  'Colleges:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              if (details['colleges'] != null)
                ...details['colleges'].map<Widget>(
                  (college) => ListTile(
                    leading: Icon(Icons.account_balance),
                    title: Text(college),
                  ),
                ),
              SizedBox(height: 20),
              isSaved
                  ? ElevatedButton.icon(
                      icon: Icon(Icons.delete),
                      label: Text('Remove from Saved'),
                      onPressed: onRemove,
                    )
                  : ElevatedButton.icon(
                      icon: Icon(Icons.save),
                      label: Text('Save'),
                      onPressed: onSave,
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Map<String, dynamic> _getDetails(String name, String type) {
    // Example mock data for demonstration
    if (type == 'location') {
      if (name.toLowerCase() == 'chennai') {
        return {
          'map': true,
          'publicPlaces': [
            'Marina Beach',
            'Fort St. George',
            'Valluvar Kottam',
          ],
          'companies': ['TCS', 'Infosys', 'Cognizant'],
          'malls': ['Express Avenue', 'Phoenix Marketcity', 'Spencer Plaza'],
          'schools': ['DAV School', 'PSBB School'],
          'colleges': ['IIT Madras', 'Loyola College'],
        };
      } else if (name.toLowerCase() == 'bangalore') {
        return {
          'map': true,
          'publicPlaces': ['Lalbagh', 'Cubbon Park', 'Bannerghatta Zoo'],
          'companies': ['Wipro', 'Infosys', 'Flipkart'],
          'malls': ['Orion Mall', 'Phoenix Marketcity'],
          'schools': ['Bishop Cotton', 'National Public School'],
          'colleges': ['IISc', 'Christ University'],
        };
      } else if (name.toLowerCase() == 'hyderabad') {
        return {
          'map': true,
          'publicPlaces': ['Charminar', 'Hussain Sagar', 'Golconda Fort'],
          'companies': ['Microsoft', 'Google', 'Amazon'],
          'malls': ['GVK One', 'Forum Sujana'],
          'schools': ['Chirec', 'Delhi Public School'],
          'colleges': ['Osmania University', 'IIIT Hyderabad'],
        };
      } else if (name.toLowerCase() == 'mumbai') {
        return {
          'map': true,
          'publicPlaces': ['Gateway of India', 'Marine Drive'],
          'companies': ['Reliance', 'Tata', 'L&T'],
          'malls': ['Palladium', 'Phoenix Marketcity'],
          'schools': ['Bombay Scottish', 'Dhirubhai Ambani School'],
          'colleges': ['IIT Bombay', 'St. Xavier’s College'],
        };
      }
      // Default for other locations
      return {
        'map': true,
        'publicPlaces': ['Central Park', 'City Museum'],
        'companies': ['ABC Corp', 'XYZ Ltd'],
        'malls': ['City Mall'],
        'schools': ['City School'],
        'colleges': ['City College'],
      };
    }
    // For job roles, show generic details
    if (type == 'job role') {
      return {
        'companies': ['Company A', 'Company B'],
        'publicPlaces': ['Tech Park'],
        'schools': ['Tech School'],
        'colleges': ['Tech College'],
      };
    }
    return {};
  }
}
