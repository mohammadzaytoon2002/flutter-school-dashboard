import { CheckCircle, XCircle, Clock } from 'lucide-react';

export const getStatusIcon = (status: string) => {
  switch (status) {
    case 'present':
      return CheckCircle;
    case 'absent':
      return XCircle;
    case 'late':
      return Clock;
    default:
      return Clock;
  }
};

export const getStatusColor = (status: string) => {
  switch (status) {
    case 'present':
      return 'bg-green-100 text-green-800';
    case 'absent':
      return 'bg-red-100 text-red-800';
    case 'late':
      return 'bg-yellow-100 text-yellow-800';
    default:
      return 'bg-gray-100 text-gray-800';
  }
};

export const getAttendanceColor = (percentage: number) => {
  if (percentage >= 95) return 'text-green-600';
  if (percentage >= 85) return 'text-blue-600';
  if (percentage >= 75) return 'text-yellow-600';
  return 'text-red-600';
};

export const getIconColor = (status: string) => {
  switch (status) {
    case 'present':
      return 'text-green-600';
    case 'absent':
      return 'text-red-600';
    case 'late':
      return 'text-yellow-600';
    default:
      return 'text-gray-600';
  }
};