const timestamp = new Date().toISOString();

const client = {
  id: 42,
  firstName: "Jordan",
  lastName: "Fixture",
  fullName: "Jordan Fixture",
  email: "jordan.fixture@example.test",
  status: "active",
  statusLabel: "Active",
  sessionsCompleted: 1,
  concerns: ["Stress"],
};

const notification = {
  id: "qa-notification",
  type: "general",
  title: "Fixture appointment reminder",
  body: "Review the upcoming appointment details.",
  message: "Review the upcoming appointment details.",
  data: null,
  metadata: null,
  isRead: false,
  readAt: null,
  createdAt: timestamp,
  updatedAt: timestamp,
};

const feedback = {
  id: "qa-feedback",
  appointmentId: null,
  rating: 5,
  comment: "I felt heard during the appointment.",
  tags: [],
  tagLabels: [],
  hidden: false,
  createdAt: timestamp,
  reply: null,
  adminReply: null,
  session: null,
  client: { id: 42, name: client.fullName },
};

function upcomingSession() {
  const starts = Date.now() + 60 * 60_000;
  return {
    id: "32111111-1111-4111-8111-111111111111",
    sessionCode: "QA-101",
    startsAt: new Date(starts).toISOString(),
    endsAt: new Date(starts + 50 * 60_000).toISOString(),
    mode: "video",
    modeLabel: "Video",
    status: "scheduled",
    preparation: "Bring the completed grounding worksheet.",
    concernTags: [],
    client,
    actions: { canJoin: true },
  };
}

function conversation() {
  return {
    id: "qa-chat",
    type: "direct",
    myUnreadCount: 0,
    participants: [
      {
        id: "qa-participant",
        userId: String(client.id),
        user: client,
        conversationId: "qa-chat",
        unreadCount: 0,
      },
    ],
    createdAt: timestamp,
    updatedAt: timestamp,
    lastMessage: null,
  };
}

export function workspaceData(populated) {
  return structuredClone({
    clients: populated ? [client] : [],
    notifications: populated ? [notification] : [],
    feedback: populated ? [feedback] : [],
    upcoming: populated ? [upcomingSession()] : [],
    sessionNote: populated
      ? {
          appointmentId: "32111111-1111-4111-8111-222222222222",
          notes: null,
          status: "pending",
          canChangeStatus: true,
          sessionStatus: "completed",
          publishedAt: null,
          updatedAt: timestamp,
        }
      : null,
    conversations: populated ? [conversation()] : [],
    messages: [],
  });
}

export async function workspaceResponse(request, url, state, readBody) {
  const { pathname, searchParams } = url;
  const unread = state.notifications.filter((item) => !item.isRead);
  if (request.method === "GET") {
    switch (pathname) {
      case "/api/v1/therapist/sessions/upcoming":
        return [200, { data: state.upcoming, total: state.upcoming.length }];
      case "/api/v1/chat/conversations":
        return [200, state.conversations];
      case "/api/v1/chat/conversations/qa-chat/messages":
        return [200, [...state.messages].reverse()];
      case "/api/v1/therapist/clients": {
        const query = (
          searchParams.get("q") ??
          searchParams.get("search") ??
          ""
        ).toLowerCase();
        const data = state.clients.filter(({ fullName }) =>
          fullName.toLowerCase().includes(query)
        );
        return [200, { data, total: data.length, page: 1, totalPages: 1 }];
      }
      case "/api/v1/therapist/clients/42": {
        const selected = state.clients.find(({ id }) => id === 42);
        return selected
          ? [
              200,
              {
                ...selected,
                personal: {},
                contactInfo: {},
                clinicalBackground: {},
                healthAndHabits: {},
                presentingConcerns: {},
                riskAndSafety: {},
              },
            ]
          : [404, { message: "Client not found" }];
      }
      case "/api/v1/therapist/clients/42/clinical-notes":
      case "/api/v1/therapist/clients/42/sessions":
      case "/api/v1/therapist/clients/42/session-history":
        return [200, { data: [], total: 0 }];
      case "/api/v1/therapist/sessions/32111111-1111-4111-8111-222222222222/notes":
        return state.sessionNote ? [200, state.sessionNote] : [404];
      case "/api/v1/notifications":
        return [
          200,
          {
            data:
              searchParams.get("isRead") === "false"
                ? unread
                : state.notifications,
            hasNextPage: false,
          },
        ];
      case "/api/v1/notifications/unread-count":
        return [200, { unreadCount: unread.length }];
      case "/api/v1/therapist/feedback":
        return [
          200,
          {
            data: state.feedback,
            total: state.feedback.length,
            page: 1,
            limit: 10,
            totalPages: 1,
            summary: {
              count: state.feedback.length,
              averageRating: state.feedback[0]?.rating ?? null,
              ratingCounts: {},
              tagCounts: {},
              lowCount: 0,
              hiddenCount: 0,
              recentAverage: null,
              earlierAverage: null,
              unrepliedCount: state.feedback.filter(({ reply }) => !reply)
                .length,
            },
          },
        ];
    }
  }
  if (
    request.method === "PUT" &&
    pathname ===
      "/api/v1/therapist/sessions/32111111-1111-4111-8111-222222222222/notes"
  ) {
    if (!state.sessionNote) return [404];
    const { notes, status } = await readBody(request);
    state.sessionNote = {
      ...state.sessionNote,
      notes,
      status,
      updatedAt: new Date().toISOString(),
    };
    return [200, state.sessionNote];
  }
  if (
    request.method === "PATCH" &&
    pathname === "/api/v1/notifications/read-all"
  ) {
    for (const item of unread) {
      item.isRead = true;
      item.readAt = new Date().toISOString();
    }
    return [204];
  }
  if (
    request.method === "PATCH" &&
    pathname === "/api/v1/chat/conversations/qa-chat/read"
  ) {
    return [204];
  }
  if (
    request.method === "POST" &&
    pathname === "/api/v1/chat/conversations/qa-chat/messages"
  ) {
    const body = await readBody(request);
    const message = {
      ...body,
      id: "qa-message-" + (state.messages.length + 1),
      conversationId: "qa-chat",
      senderId: state.user.id,
      createdAt: new Date().toISOString(),
    };
    state.messages.push(message);
    state.conversations[0].lastMessage = message;
    return [201, message];
  }
  if (
    request.method === "POST" &&
    pathname === "/api/v1/therapist/feedback/qa-feedback/reply"
  ) {
    const row = state.feedback[0];
    if (!row) return [404];
    const { text } = await readBody(request);
    row.reply = { text, repliedAt: new Date().toISOString() };
    return [200, row];
  }
  return undefined;
}
