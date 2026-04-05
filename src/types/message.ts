export type MessageRole = 'user' | 'assistant' | 'system';
export type SystemMessage = { role: 'system'; content: string; type?: string };
export type UserMessage = { role: 'user'; content: unknown };
export type AssistantMessage = { role: 'assistant'; content: unknown; stop_reason?: string };
export type AttachmentMessage = { role: 'user'; type: 'attachment'; content: unknown };
export type ProgressMessage = { role: 'assistant'; type: 'progress'; content: unknown };
export type SystemLocalCommandMessage = { role: 'system'; type: 'local_command'; content: unknown };
export type Message = SystemMessage | UserMessage | AssistantMessage | AttachmentMessage | ProgressMessage | SystemLocalCommandMessage;
export {};
