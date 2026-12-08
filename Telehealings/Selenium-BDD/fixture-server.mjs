import { createServer } from "node:http";
import { workspaceData, workspaceResponse } from "./workspace-fixtures.mjs";

const apiPort = 4317;
const user = {
  id: "qa-therapist",
  email: "qa.therapist@example.test",
  firstName: "QA",
  lastName: "Tester",
  role: { id: 3, name: "Therapist" },
  phoneNumber: "+919876543210",
  dateOfBirth: "1990-05-15",
  specialization: "clinical_psychology",
  photo: null,
};
const therapistProfile = {
  status: "approved",
  user,
  profile: {
    verificationStatus: "approved",
    createdAt: "2024-01-01T00:00:00Z",
    bio: "QA therapist biography",
    approach: "Collaborative QA approach",
    licenseBody: "rci_registration_india",
    licenseNumber: "A12345",
    highestDegree: "MSc Clinical Psychology",
    yearsOfExperience: 5,
    languages: ["English"],
    specialities: [{ id: 1, name: "Anxiety", isActive: true }],
    maxSessionsPerDay: 6,
    sessionBreakMinutes: 10,
    sessionDurationMinutes: 50,
  },
  pricing: {
    sessionFee: 1000,
    isStandardFee: false,
    standardFee: 1200,
    platformFeePercent: 20,
    min: 500,
    max: 3000,
    currency: "INR",
  },
};
const intervals = [{ startTime: "09:00", endTime: "17:00" }];
const availability = {
  defaultIntervals: intervals,
  days: Array.from({ length: 7 }, (_, dayOfWeek) => ({
    dayOfWeek,
    dayName: String(dayOfWeek),
    isEnabled: dayOfWeek >= 1 && dayOfWeek <= 5,
    useDefault: true,
    intervals,
  })),
};

function post(id, title, mine) {
  return {
    id,
    title,
    mine,
    type: "article",
    status: "published",
    summary: "QA summary",
    body: "A grounding exercise can help you notice the present moment.",
    topics: [mine ? "stress" : "sleep"],
    publishedAt: "2026-10-01T10:00:00Z",
    createdAt: "2026-10-01T10:00:00Z",
    updatedAt: "2026-10-01T10:00:00Z",
    author: { id: 1, name: "QA Tester", role: "therapist", photo: null },
    viewCount: 10,
    openReports: 0,
    likeCount: 0,
    saveCount: 0,
    liked: false,
    saved: false,
  };
}

const posts = [
  post("mine-live", "Breathing exercise", true),
  post("other-0", "Sleep guide", false),
];
const initialState = {
  user,
  therapistProfile,
  availability,
  vacations: [],
  blockedTimes: [],
  posts,
};
let state = { ...structuredClone(initialState), ...workspaceData(false) };
let nextId = 1;

async function readBody(request) {
  let body = "";
  for await (const chunk of request) {
    body += chunk.toString();
  }
  return JSON.parse(body);
}

const reads = new Map([
  ["/api/v1/therapist/sessions/completed", { data: [], total: 0 }],
  ["/api/v1/specialities", therapistProfile.profile.specialities],
  ["/api/v1/therapist/feedback/tags", []],
]);

async function handleRequest(request, response) {
  const origin = request.headers.origin;
  if (origin && /^http:\/\/(localhost|127\.0\.0\.1)(:\d+)?$/.test(origin)) {
    response.setHeader("Access-Control-Allow-Origin", origin);
    response.setHeader("Access-Control-Allow-Credentials", "true");
    response.setHeader(
      "Access-Control-Allow-Headers",
      request.headers["access-control-request-headers"] ??
        "content-type, authorization"
    );
    response.setHeader(
      "Access-Control-Allow-Methods",
      "GET, POST, PATCH, PUT, DELETE, OPTIONS"
    );
    response.setHeader("Vary", "Origin");
  }

  function send(status, body) {
    response.writeHead(status, { "Content-Type": "application/json" });
    response.end(body === undefined ? undefined : JSON.stringify(body));
  }

  const url = new URL(request.url, "http://localhost");
  const { pathname, searchParams } = url;
  if (
    request.method === "POST" &&
    pathname === "/__selenium/reset" &&
    !origin
  ) {
    const populated = searchParams.get("dataset") === "populated";
    state = { ...structuredClone(initialState), ...workspaceData(populated) };
    if (searchParams.get("dataset") === "unverified") {
      state.therapistProfile.status = "draft";
      state.therapistProfile.profile.verificationStatus = "draft";
    }
    nextId = 1;
    return send(204);
  }
  if (request.method === "OPTIONS") {
    return send(204);
  }
  const workspace = await workspaceResponse(request, url, state, readBody);
  if (workspace) return send(...workspace);
  const contentItem = pathname.match(
    /^\/api\/v1\/contents\/manage\/(qa-created-\d+)(\/publish)?$/
  );
  if (contentItem) {
    const [, id, publish] = contentItem;
    const entry = state.posts.find((item) => item.id === id);
    if (!entry) return send(404, { message: "Post not found" });
    if (request.method === "GET" && !publish) return send(200, entry);
    if (request.method === "PATCH" && !publish) {
      Object.assign(entry, await readBody(request));
      return send(200, entry);
    }
    if (request.method === "POST" && publish) {
      entry.status = "published";
      entry.publishedAt = new Date().toISOString();
      return send(200, entry);
    }
    if (request.method === "DELETE" && !publish) {
      state.posts = state.posts.filter((item) => item.id !== id);
      return send(200, {});
    }
  }
  if (request.method === "GET") {
    if (pathname === "/api/v1/auth/me") return send(200, state.user);
    if (pathname === "/api/v1/therapist/verification") {
      return send(200, { ...state.therapistProfile, user: state.user });
    }
    if (pathname === "/api/v1/therapist/availability")
      return send(200, state.availability);
    if (pathname === "/api/v1/therapist/vacations")
      return send(200, state.vacations);
    if (pathname === "/api/v1/therapist/calendar")
      return send(200, { appointments: [], blockedTimes: state.blockedTimes });
    if (
      pathname === "/api/v1/therapist/clients/missing-client" ||
      pathname === "/api/v1/appointments/missing-session" ||
      pathname === "/api/v1/therapist/sessions/missing-session/notes"
    ) {
      return send(404, { message: "Not found" });
    }
    if (pathname === "/api/v1/auth/email/available") {
      return send(200, { available: searchParams.get("email") !== user.email });
    }
    if (pathname === "/api/v1/contents/manage") {
      const query = (searchParams.get("q") ?? "").toLowerCase();
      const status = searchParams.get("status");
      const data = state.posts.filter((entry) => {
        const visible =
          searchParams.get("scope") === "platform"
            ? entry.status === "published"
            : entry.mine;
        return (
          visible &&
          (!status || entry.status === status) &&
          entry.title.toLowerCase().includes(query)
        );
      });
      return send(200, {
        data,
        total: data.length,
        page: 1,
        limit: 6,
        totalPages: data.length ? 1 : 0,
        counts: {
          all: state.posts.filter((entry) => entry.mine).length,
          platform: state.posts.filter((entry) => entry.status === "published")
            .length,
          draft: state.posts.filter((entry) => entry.status === "draft").length,
          published: state.posts.filter(
            (entry) => entry.mine && entry.status === "published"
          ).length,
          under_review: 0,
          unpublished: 0,
        },
      });
    }
    if (pathname === "/api/v1/contents/manage/duplicate-title")
      return send(200, { duplicates: [] });
    if (reads.has(pathname)) {
      return send(200, reads.get(pathname));
    }
  }
  if (
    request.method === "POST" &&
    pathname === "/api/v1/therapist/auth/email/login"
  ) {
    const { email, password } = await readBody(request);
    if (email === user.email && password === "Therapy1!") {
      return send(200, {
        token: "qa-token",
        refreshToken: "qa-refresh",
        tokenExpires: Date.now() + 3_600_000,
        user: state.user,
      });
    }
    return send(401, { message: "Invalid credentials" });
  }
  if (
    request.method === "POST" &&
    pathname === "/api/v1/therapist/auth/email/register"
  ) {
    return send(204);
  }
  if (request.method === "POST" && pathname === "/api/v1/contents/manage") {
    const body = await readBody(request);
    const entry = {
      ...post("qa-created-" + nextId++, body.title, true),
      ...body,
      status: body.publish ? "published" : "draft",
      publishedAt: body.publish ? new Date().toISOString() : null,
    };
    state.posts.unshift(entry);
    return send(201, entry);
  }
  if (
    request.method === "POST" &&
    pathname === "/api/v1/therapist/blocked-times"
  ) {
    const block = { ...(await readBody(request)), id: "qa-block-" + nextId++ };
    state.blockedTimes.push(block);
    return send(201, block);
  }
  if (
    request.method === "DELETE" &&
    pathname.startsWith("/api/v1/therapist/blocked-times/")
  ) {
    state.blockedTimes = state.blockedTimes.filter(
      ({ id }) => id !== pathname.split("/").at(-1)
    );
    return send(204);
  }
  if (
    request.method === "POST" &&
    [
      "/api/v1/auth/forgot/password",
      "/api/v1/auth/reset/password",
      "/api/v1/auth/logout",
      "/api/v1/auth/email/confirm/new",
      "/api/v1/therapist/auth/email/confirm",
    ].includes(pathname)
  ) {
    return send(204);
  }
  if (request.method === "PATCH" && pathname === "/api/v1/auth/me") {
    Object.assign(state.user, await readBody(request));
    return send(200, state.user);
  }
  if (
    request.method === "PATCH" &&
    pathname === "/api/v1/therapist/verification/profile"
  ) {
    Object.assign(state.therapistProfile.profile, await readBody(request));
    return send(200, { ...state.therapistProfile, user: state.user });
  }
  const day = pathname.match(
    /^\/api\/v1\/therapist\/availability\/days\/([0-6])$/
  );
  if (request.method === "PUT" && day) {
    Object.assign(
      state.availability.days[Number(day[1])],
      await readBody(request)
    );
    return send(200, state.availability);
  }
  if (request.method === "POST" && pathname === "/api/v1/therapist/vacations") {
    const vacation = {
      ...(await readBody(request)),
      id: "qa-vacation-" + nextId++,
    };
    state.vacations.push(vacation);
    return send(201, vacation);
  }
  if (
    request.method === "DELETE" &&
    pathname.startsWith("/api/v1/therapist/vacations/")
  ) {
    state.vacations = state.vacations.filter(
      ({ id }) => id !== pathname.split("/").at(-1)
    );
    return send(204);
  }
  return send(503, { message: "Endpoint outside the Selenium fixtures" });
}

const server = createServer((request, response) => {
  handleRequest(request, response).catch(() => {
    response.writeHead(400).end();
  });
});

server.listen(apiPort, "127.0.0.1", () => {
  console.log(
    `Selenium fixture API listening on http://127.0.0.1:${apiPort}/api`
  );
});
