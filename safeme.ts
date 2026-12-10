export interface TrustedContact {
  id: string;
  user_id: string;
  name: string;
  phone_number: string;
  relationship: string;
  is_primary: boolean;
}

export interface EmergencyAlert {
  id: string;
  user_id: string;
  latitude: number | null;
  longitude: number | null;
  status: 'demo_logged' | 'pending' | 'delivered' | 'failed';
  triggered_at: string;
}

export interface SafeJourney {
  id: string;
  user_id: string;
  start_location: string;
  destination: string;
  expected_arrival: string;
  status: 'active' | 'completed' | 'overdue' | 'cancelled';
}
