import React, { useState } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from './ui/card';
import { Button } from './ui/button';
import { Input } from './ui/input';
import { Textarea } from './ui/textarea';
import { Avatar, AvatarFallback, AvatarImage } from './ui/avatar';
import { Badge } from './ui/badge';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from './ui/dialog';
import { Label } from './ui/label';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from './ui/select';
import { ScrollArea } from './ui/scroll-area';
import { Search, Send, Plus, Paperclip, MoreVertical } from 'lucide-react';

interface MessagesProps {
  userRole: string;
}

export function Messages({ userRole }: MessagesProps) {
  const [selectedConversation, setSelectedConversation] = useState<number | null>(1);
  const [newMessage, setNewMessage] = useState('');
  const [isComposeOpen, setIsComposeOpen] = useState(false);

  const mockConversations = [
    {
      id: 1,
      name: 'Dr. Sarah Johnson',
      role: 'Teacher',
      avatar: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=100&h=100&fit=crop&crop=face',
      lastMessage: 'The assignment deadline has been extended to Friday.',
      timestamp: '2 hours ago',
      unread: 2,
      messages: [
        {
          id: 1,
          sender: 'Dr. Sarah Johnson',
          content: 'Hi John, I wanted to discuss your recent physics assignment.',
          timestamp: '2024-03-15 09:30 AM',
          isOwn: false
        },
        {
          id: 2,
          sender: 'You',
          content: 'Thank you for reaching out. I had some questions about the quantum mechanics section.',
          timestamp: '2024-03-15 09:45 AM',
          isOwn: true
        },
        {
          id: 3,
          sender: 'Dr. Sarah Johnson',
          content: 'Of course! The quantum mechanics problems require understanding of wave functions. Would you like to schedule office hours?',
          timestamp: '2024-03-15 10:15 AM',
          isOwn: false
        },
        {
          id: 4,
          sender: 'Dr. Sarah Johnson',
          content: 'The assignment deadline has been extended to Friday.',
          timestamp: '2024-03-15 11:30 AM',
          isOwn: false
        }
      ]
    },
    {
      id: 2,
      name: 'Math Study Group',
      role: 'Group',
      avatar: 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=100&h=100&fit=crop&crop=face',
      lastMessage: 'Anyone available for study session tomorrow?',
      timestamp: '1 day ago',
      unread: 0,
      messages: [
        {
          id: 1,
          sender: 'Alex Chen',
          content: 'Hey everyone, did anyone understand problem 15 from the homework?',
          timestamp: '2024-03-14 03:20 PM',
          isOwn: false
        },
        {
          id: 2,
          sender: 'You',
          content: 'I think it\'s about applying the chain rule. Let me work through it.',
          timestamp: '2024-03-14 03:25 PM',
          isOwn: true
        },
        {
          id: 3,
          sender: 'Sarah Kim',
          content: 'Anyone available for study session tomorrow?',
          timestamp: '2024-03-14 04:10 PM',
          isOwn: false
        }
      ]
    },
    {
      id: 3,
      name: 'Admin Office',
      role: 'Administration',
      avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face',
      lastMessage: 'Your transcript request has been processed.',
      timestamp: '3 days ago',
      unread: 0,
      messages: [
        {
          id: 1,
          sender: 'Admin Office',
          content: 'Your transcript request has been processed and is ready for pickup.',
          timestamp: '2024-03-12 02:15 PM',
          isOwn: false
        }
      ]
    }
  ];

  const getCurrentConversation = () => {
    return mockConversations.find(conv => conv.id === selectedConversation);
  };

  const handleSendMessage = () => {
    if (newMessage.trim() && selectedConversation) {
      // In a real app, this would send the message to the backend
      console.log('Sending message:', newMessage);
      setNewMessage('');
    }
  };

  const getRoleColor = (role: string) => {
    switch (role) {
      case 'Teacher':
        return 'bg-green-100 text-green-800';
      case 'Student':
        return 'bg-blue-100 text-blue-800';
      case 'Administration':
        return 'bg-purple-100 text-purple-800';
      case 'Group':
        return 'bg-orange-100 text-orange-800';
      default:
        return 'bg-gray-100 text-gray-800';
    }
  };

  return (
    <div className="p-6 h-full">
      <div className="space-y-6 h-full">
        {/* Header */}
        <div className="flex justify-between items-center">
          <div>
            <h1 className="text-3xl font-bold">Messages</h1>
            <p className="text-muted-foreground">
              {userRole === 'student' ? 'Communicate with teachers and classmates' : 
               userRole === 'teacher' ? 'Stay connected with students and colleagues' : 
               'System-wide communication hub'}
            </p>
          </div>
          <Dialog open={isComposeOpen} onOpenChange={setIsComposeOpen}>
            <DialogTrigger asChild>
              <Button>
                <Plus className="w-4 h-4 mr-2" />
                New Message
              </Button>
            </DialogTrigger>
            <DialogContent>
              <DialogHeader>
                <DialogTitle>Compose New Message</DialogTitle>
              </DialogHeader>
              <div className="space-y-4">
                <div className="space-y-2">
                  <Label htmlFor="recipient">To</Label>
                  <Select>
                    <SelectTrigger>
                      <SelectValue placeholder="Select recipient" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="teacher1">Dr. Sarah Johnson</SelectItem>
                      <SelectItem value="student1">Alex Chen</SelectItem>
                      <SelectItem value="admin">Admin Office</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
                
                <div className="space-y-2">
                  <Label htmlFor="subject">Subject</Label>
                  <Input id="subject" placeholder="Message subject" />
                </div>
                
                <div className="space-y-2">
                  <Label htmlFor="message">Message</Label>
                  <Textarea id="message" placeholder="Type your message here..." rows={5} />
                </div>
                
                <div className="flex justify-end gap-2">
                  <Button variant="outline" onClick={() => setIsComposeOpen(false)}>
                    Cancel
                  </Button>
                  <Button onClick={() => setIsComposeOpen(false)}>
                    Send Message
                  </Button>
                </div>
              </div>
            </DialogContent>
          </Dialog>
        </div>

        {/* Messages Interface */}
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-6 h-[calc(100vh-200px)]">
          {/* Conversations List */}
          <Card className="lg:col-span-1">
            <CardHeader>
              <div className="flex items-center justify-between">
                <CardTitle className="text-lg">Conversations</CardTitle>
              </div>
              <div className="relative">
                <Search className="absolute left-3 top-3 h-4 w-4 text-muted-foreground" />
                <Input placeholder="Search conversations..." className="pl-10" />
              </div>
            </CardHeader>
            <CardContent className="p-0">
              <ScrollArea className="h-[500px]">
                <div className="space-y-1 p-4">
                  {mockConversations.map((conversation) => (
                    <div
                      key={conversation.id}
                      className={`p-3 rounded-lg cursor-pointer transition-colors ${
                        selectedConversation === conversation.id 
                          ? 'bg-primary/10 border border-primary/20' 
                          : 'hover:bg-muted'
                      }`}
                      onClick={() => setSelectedConversation(conversation.id)}
                    >
                      <div className="flex items-start gap-3">
                        <Avatar className="w-10 h-10">
                          <AvatarImage src={conversation.avatar} />
                          <AvatarFallback>{conversation.name.charAt(0)}</AvatarFallback>
                        </Avatar>
                        <div className="flex-1 min-w-0">
                          <div className="flex items-center justify-between">
                            <p className="font-medium truncate">{conversation.name}</p>
                            {conversation.unread > 0 && (
                              <Badge className="ml-2 bg-primary text-primary-foreground">
                                {conversation.unread}
                              </Badge>
                            )}
                          </div>
                          <Badge className={`text-xs mt-1 ${getRoleColor(conversation.role)}`}>
                            {conversation.role}
                          </Badge>
                          <p className="text-sm text-muted-foreground truncate mt-1">
                            {conversation.lastMessage}
                          </p>
                          <p className="text-xs text-muted-foreground mt-1">
                            {conversation.timestamp}
                          </p>
                        </div>
                      </div>
                    </div>
                  ))}
                </div>
              </ScrollArea>
            </CardContent>
          </Card>

          {/* Message Thread */}
          <Card className="lg:col-span-2">
            {selectedConversation ? (
              <>
                <CardHeader className="border-b">
                  <div className="flex items-center justify-between">
                    <div className="flex items-center gap-3">
                      <Avatar>
                        <AvatarImage src={getCurrentConversation()?.avatar} />
                        <AvatarFallback>{getCurrentConversation()?.name?.charAt(0)}</AvatarFallback>
                      </Avatar>
                      <div>
                        <h3 className="font-semibold">{getCurrentConversation()?.name}</h3>
                        <Badge className={`text-xs ${getRoleColor(getCurrentConversation()?.role || '')}`}>
                          {getCurrentConversation()?.role}
                        </Badge>
                      </div>
                    </div>
                    <Button variant="ghost" size="sm">
                      <MoreVertical className="w-4 h-4" />
                    </Button>
                  </div>
                </CardHeader>
                
                <CardContent className="p-0">
                  <ScrollArea className="h-[400px] p-4">
                    <div className="space-y-4">
                      {getCurrentConversation()?.messages.map((message) => (
                        <div
                          key={message.id}
                          className={`flex ${message.isOwn ? 'justify-end' : 'justify-start'}`}
                        >
                          <div
                            className={`max-w-[70%] p-3 rounded-lg ${
                              message.isOwn
                                ? 'bg-primary text-primary-foreground'
                                : 'bg-muted'
                            }`}
                          >
                            <p className="text-sm">{message.content}</p>
                            <p className={`text-xs mt-1 ${
                              message.isOwn ? 'text-primary-foreground/70' : 'text-muted-foreground'
                            }`}>
                              {message.timestamp}
                            </p>
                          </div>
                        </div>
                      ))}
                    </div>
                  </ScrollArea>
                  
                  {/* Message Input */}
                  <div className="border-t p-4">
                    <div className="flex items-center gap-2">
                      <Button variant="ghost" size="sm">
                        <Paperclip className="w-4 h-4" />
                      </Button>
                      <Input
                        placeholder="Type a message..."
                        value={newMessage}
                        onChange={(e) => setNewMessage(e.target.value)}
                        onKeyPress={(e) => e.key === 'Enter' && handleSendMessage()}
                        className="flex-1"
                      />
                      <Button size="sm" onClick={handleSendMessage}>
                        <Send className="w-4 h-4" />
                      </Button>
                    </div>
                  </div>
                </CardContent>
              </>
            ) : (
              <CardContent className="flex items-center justify-center h-full">
                <div className="text-center">
                  <p className="text-muted-foreground">Select a conversation to start messaging</p>
                </div>
              </CardContent>
            )}
          </Card>
        </div>
      </div>
    </div>
  );
}