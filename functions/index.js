const {
  onDocumentCreated,
  onDocumentUpdated,
} = require("firebase-functions/v2/firestore");
const {onSchedule} = require("firebase-functions/v2/scheduler");
const {onCall, HttpsError} = require("firebase-functions/v2/https");
const {getFirestore} = require("firebase-admin/firestore");
const {getMessaging} = require("firebase-admin/messaging");
const {getStorage} = require("firebase-admin/storage");
const admin = require("firebase-admin");

admin.initializeApp();

const db = getFirestore();

// ─────────────────────────────────────────────────────
// LOCALIZED NOTIFICATION STRINGS
// Add more languages here as the app grows
// ─────────────────────────────────────────────────────
const strings = {
  es: {
    matchRequestTitle: "🎾 Nueva solicitud de partido",
    matchRequestBody: (name) =>
      `${name} quiere jugar un partido contigo!`,
    matchAcceptedTitle: "🎾 ¡Solicitud de partido aceptada!",
    matchAcceptedBody: (name) =>
      `${name} aceptó tu solicitud de partido. ¡Ya puedes chatear!`,
    matchReminderTitle: "🎾 Recordatorio de partido",
    matchReminder24hBody: (name) =>
      `¡Tu partido con ${name} es mañana!`,
    matchReminder1hBody: (name) =>
      `¡Tu partido con ${name} comienza en 1 hora!`,
    requestExpiredTitle: "🎾 Solicitud de partido expirada",
    requestExpiredBody: (name) =>
      `Tu solicitud de partido a ${name} expiró después de 2 días`,
    rateOpponentTitle: "🎾 ¡Partido finalizado!",
    rateOpponentBody: "Califica a tu rival antes de que se te olvide",
    matchStalePromptTitle: "🎾 ¿Jugaste tu partido?",
    matchStalePromptBody: (name) =>
      `¿Ya jugaste con ${name}? Registra el resultado o cancela el partido. Si no, se cancelará automáticamente por inactividad.`,
    matchAutoCancelledTitle: "🎾 Partido cancelado",
    matchAutoCancelledBody: (name) =>
      `Tu partido con ${name} se canceló por inactividad.`,
    doublesLinkedTitle: "🎾 Partido de dobles agregado",
    doublesLinkedBody: (name) =>
      `${name} te agregó a un partido de dobles. Míralo en tu historial.`,
    linkedMatchTitle: "🎾 Confirma tu partido",
    linkedMatchBody: (name) =>
      `${name} registró un partido contigo. Confírmalo o recházalo; si no respondes, se confirma solo en 2 días.`,
    linkedReminderTitle: "⏰ Partido por confirmar",
    linkedReminderBody: (name) =>
      `El partido que ${name} registró contigo se confirmará automáticamente en 24 horas. Revísalo ahora.`,
    linkedConfirmedTitle: "🎾 Partido confirmado",
    linkedConfirmedBody: (name) =>
      `${name} confirmó el partido que registraste.`,
    linkedAutoConfirmedBody: (name) =>
      `El partido que registraste con ${name} se confirmó automáticamente.`,
    linkedRejectedTitle: "🎾 Partido rechazado",
    linkedRejectedBody: (name) =>
      `${name} rechazó el partido que registraste.`,
    deletionRequestTitle: "🗑️ Solicitud para eliminar un partido",
    deletionRequestBody: (name) =>
      `${name} pidió eliminar el partido que jugaron. Revísalo y acepta o rechaza.`,
    deletionResultTitle: "🗑️ Respuesta a tu solicitud",
    deletionAcceptedBody: (name) =>
      `${name} aceptó eliminar el partido. Ya puedes borrarlo.`,
    deletionRejectedBody: (name) =>
      `${name} rechazó eliminar el partido.`,
    levelUpdateTitle: "🎾 Elige tu nuevo nivel",
    levelUpdateBody:
      "Los niveles ahora son más precisos. Elige el tuyo para encontrar rivales parecidos a ti.",
  },
  en: {
    matchRequestTitle: "🎾 New Match Request",
    matchRequestBody: (name) =>
      `${name} wants to play a match with you!`,
    matchAcceptedTitle: "🎾 Match Request Accepted!",
    matchAcceptedBody: (name) =>
      `${name} accepted your match request. You can now chat!`,
    matchReminderTitle: "🎾 Match Reminder",
    matchReminder24hBody: (name) =>
      `Your match with ${name} is tomorrow!`,
    matchReminder1hBody: (name) =>
      `Your match with ${name} starts in 1 hour!`,
    requestExpiredTitle: "🎾 Match Request Expired",
    requestExpiredBody: (name) =>
      `Your match request to ${name} has expired after 2 days`,
    rateOpponentTitle: "🎾 Match complete!",
    rateOpponentBody: "Rate your opponent before you forget",
    matchStalePromptTitle: "🎾 Did you play your match?",
    matchStalePromptBody: (name) =>
      `Did you play with ${name}? Log the result or cancel the match. Otherwise it will be cancelled automatically for inactivity.`,
    matchAutoCancelledTitle: "🎾 Match cancelled",
    matchAutoCancelledBody: (name) =>
      `Your match with ${name} was cancelled due to inactivity.`,
    doublesLinkedTitle: "🎾 Doubles match added",
    doublesLinkedBody: (name) =>
      `${name} added you to a doubles match. Check your history.`,
    linkedMatchTitle: "🎾 Confirm your match",
    linkedMatchBody: (name) =>
      `${name} logged a match with you. Confirm or reject it; if you don't answer, it confirms automatically in 2 days.`,
    linkedReminderTitle: "⏰ Match waiting for you",
    linkedReminderBody: (name) =>
      `The match ${name} logged with you will be confirmed automatically in 24 hours. Review it now.`,
    linkedConfirmedTitle: "🎾 Match confirmed",
    linkedConfirmedBody: (name) =>
      `${name} confirmed the match you logged.`,
    linkedAutoConfirmedBody: (name) =>
      `The match you logged with ${name} was confirmed automatically.`,
    linkedRejectedTitle: "🎾 Match rejected",
    linkedRejectedBody: (name) =>
      `${name} rejected the match you logged.`,
    deletionRequestTitle: "🗑️ Request to delete a match",
    deletionRequestBody: (name) =>
      `${name} asked to delete the match you played together. Review it and accept or reject.`,
    deletionResultTitle: "🗑️ Answer to your request",
    deletionAcceptedBody: (name) =>
      `${name} accepted deleting the match. You can now delete it.`,
    deletionRejectedBody: (name) =>
      `${name} rejected deleting the match.`,
    levelUpdateTitle: "🎾 Choose your new level",
    levelUpdateBody:
      "Levels are now more accurate. Pick yours to find players like you.",
  },
};

/**
 * Returns the localized strings for the given locale,
 * falling back to English if the locale is not supported.
 *
 * @param {string} locale - The user's locale (e.g. "es", "en").
 * @return {object} The strings object for the given locale.
 */
function getStrings(locale) {
  return strings[locale] || strings["en"];
}

/**
 * Sends an FCM push notification to all tokens of a given user.
 * Automatically cleans up any invalid tokens found during sending.
 *
 * @param {string} recipientUid - The UID of the user to notify.
 * @param {object} payload - The FCM message payload to send.
 * @return {Promise<void>}
 */
async function sendPushToUser(recipientUid, payload) {
  const userSnap = await db
      .collection("users")
      .doc(recipientUid)
      .get();

  if (!userSnap.exists) return;

  const tokensMap = userSnap.data().fcmTokens || {};
  const tokens = Object.keys(tokensMap);

  if (tokens.length === 0) {
    console.log("❌ No FCM tokens for user", recipientUid);
    return;
  }

  const response = await getMessaging().sendEachForMulticast({
    tokens,
    // iOS: play the default sound. Android tokens ignore this block, and
    // a payload that sets its own `apns` still wins (spread below).
    apns: {payload: {aps: {sound: "default"}}},
    ...payload,
  });

  console.log(
      `✅ Push sent to ${recipientUid}:`,
      `${response.successCount} success,`,
      `${response.failureCount} failed`,
  );

  // Clean up invalid tokens
  for (let i = 0; i < response.responses.length; i++) {
    const resp = response.responses[i];
    if (!resp.success) {
      const errorCode = resp.error && resp.error.code;
      const errorMsg = resp.error && resp.error.message;
      console.log("❌ Failed token:", tokens[i],
          "Code:", errorCode, "Message:", errorMsg);

      if (
        errorCode === "messaging/registration-token-not-registered" ||
        errorCode === "messaging/invalid-registration-token"
      ) {
        await db
            .collection("users")
            .doc(recipientUid)
            .update({
              [`fcmTokens.${tokens[i]}`]:
                admin.firestore.FieldValue.delete(),
            });
        console.log("🧹 Removed invalid token:", tokens[i]);
      }
    }
  }
}

// ─────────────────────────────────────────────────────
// 1. NEW CHAT MESSAGE
//    Notifies the opponent when a new message is sent
// ─────────────────────────────────────────────────────
exports.onNewChatMessage = onDocumentCreated(
    "matches/{matchId}/messages/{messageId}",
    async (event) => {
      const messageSnap = event.data;
      if (!messageSnap) return;

      const message = messageSnap.data();
      const senderUid = message.senderUid;
      const matchId = event.params.matchId;

      // Get sender info
      const senderSnap = await db
          .collection("users")
          .doc(senderUid)
          .get();

      let senderName = "Player";
      let senderPhotoUrl = "";

      if (senderSnap.exists) {
        const senderData = senderSnap.data();
        senderName = senderData.name || "Player";
        senderPhotoUrl = senderData.photoUrl || "";
      }

      // Get match to find recipient
      const matchSnap = await db
          .collection("matches")
          .doc(matchId)
          .get();

      if (!matchSnap.exists) return;

      const match = matchSnap.data();
      const recipientUid =
        match.player1Uid === senderUid ?
          match.player2Uid :
          match.player1Uid;

      if (!recipientUid) {
        console.log("❌ recipientUid is undefined");
        return;
      }

      // Skip if recipient is actively in the chat
      const activeChatUsers = match.activeChatUsers || {};
      if (activeChatUsers[recipientUid] === true) {
        console.log("🔕 User is inside chat. Skipping push.");
        return;
      }

      // Chat notifications use sender name + message text —
      // no localization needed as the content is always user-written
      const androidNotification = {
        channelId: "default",
      };

      // Only include imageUrl if it's a non-empty string
      if (senderPhotoUrl && senderPhotoUrl.length > 0) {
        androidNotification.imageUrl = senderPhotoUrl;
      }

      await sendPushToUser(recipientUid, {
        notification: {
          title: senderName,
          body: message.text,
        },
        android: {
          notification: {
            ...androidNotification,
            // Use matchId as tag so messages in the same chat
            // replace each other instead of stacking
            tag: `chat_${matchId}`,
          },
        },
        data: {
          type: "chat_message",
          matchId: matchId,
          senderUid: senderUid,
        },
      });
    },
);

// ─────────────────────────────────────────────────────
// 2. NEW MATCH REQUEST RECEIVED
//    Notifies User B when User A sends a match request
// ─────────────────────────────────────────────────────
exports.onMatchRequestReceived = onDocumentCreated(
    "match_requests/{requestId}",
    async (event) => {
      const snap = event.data;
      if (!snap) return;

      const request = snap.data();
      const fromUid = request.fromUid;
      const toUid = request.toUid;

      if (!fromUid || !toUid) return;

      // Get sender's name
      const fromSnap = await db
          .collection("users")
          .doc(fromUid)
          .get();

      const fromName = fromSnap.exists ?
        (fromSnap.data().name || "A player") :
        "A player";

      // Get recipient's locale for localized notification
      const toSnap = await db
          .collection("users")
          .doc(toUid)
          .get();

      const locale = toSnap.exists ?
        (toSnap.data().locale || "en") :
        "en";

      const t = getStrings(locale);

      await sendPushToUser(toUid, {
        notification: {
          title: t.matchRequestTitle,
          body: t.matchRequestBody(fromName),
        },
        android: {
          notification: {
            channelId: "default",
          },
        },
        data: {
          type: "match_request",
          requestId: event.params.requestId,
          fromUid: fromUid,
        },
      });
    },
);

// ─────────────────────────────────────────────────────
// 3. MATCH REQUEST ACCEPTED
//    Notifies User A when User B accepts their request
// ─────────────────────────────────────────────────────
exports.onMatchRequestAccepted = onDocumentUpdated(
    "match_requests/{requestId}",
    async (event) => {
      const before = event.data.before.data();
      const after = event.data.after.data();

      if (!before || !after) return;

      // Only fire when status transitions to 'accepted'
      if (before.status === after.status) return;
      if (after.status !== "accepted") return;

      const fromUid = after.fromUid; // original sender
      const toUid = after.toUid; // the one who accepted

      if (!fromUid || !toUid) return;

      // Get acceptor's name
      const toSnap = await db
          .collection("users")
          .doc(toUid)
          .get();

      const toName = toSnap.exists ?
        (toSnap.data().name || "Your opponent") :
        "Your opponent";

      // Get original sender's locale for localized notification
      const fromSnap = await db
          .collection("users")
          .doc(fromUid)
          .get();

      const locale = fromSnap.exists ?
        (fromSnap.data().locale || "en") :
        "en";

      const t = getStrings(locale);

      await sendPushToUser(fromUid, {
        notification: {
          title: t.matchAcceptedTitle,
          body: t.matchAcceptedBody(toName),
        },
        android: {
          notification: {
            channelId: "default",
          },
        },
        data: {
          type: "match_accepted",
          requestId: event.params.requestId,
          toUid: toUid,
        },
      });
    },
);

// ─────────────────────────────────────────────────────
// 4. MATCH SCHEDULE REMINDERS
//    Runs every 30 minutes. Sends push notifications to
//    both players when a match is scheduled within the
//    next 24 hours (24h reminder) or next hour (1h reminder).
// ─────────────────────────────────────────────────────
exports.onMatchScheduleReminder = onSchedule("every 30 minutes", async () => {
  const now = new Date();

  // Window boundaries
  const in23h = new Date(now.getTime() + 23 * 60 * 60 * 1000);
  const in25h = new Date(now.getTime() + 25 * 60 * 60 * 1000);
  const in30min = new Date(now.getTime() + 30 * 60 * 1000);
  const in90min = new Date(now.getTime() + 90 * 60 * 1000);

  // Fetch all confirmed matches with a scheduledDate
  const snapshot = await db.collection("matches")
      .where("status", "==", "confirmed")
      .where("scheduledDate", ">=", in30min)
      .where("scheduledDate", "<=", in25h)
      .get();

  if (snapshot.empty) {
    console.log("No scheduled matches found in reminder window.");
    return;
  }

  console.log(`Found ${snapshot.docs.length} matches in reminder window.`);

  for (const doc of snapshot.docs) {
    const match = doc.data();
    const scheduledDate = match.scheduledDate.toDate();
    const matchId = doc.id;
    const players = match.players || [];

    if (players.length < 2) continue;

    const player1Uid = match.player1Uid || players[0];
    const player2Uid = match.player2Uid || players[1];

    // Determine which reminder type based on scheduled time
    const is24hWindow = scheduledDate >= in23h && scheduledDate <= in25h;
    const is1hWindow = scheduledDate >= in30min && scheduledDate <= in90min;

    if (!is24hWindow && !is1hWindow) continue;

    // Get both players' names
    const [p1Snap, p2Snap] = await Promise.all([
      db.collection("users").doc(player1Uid).get(),
      db.collection("users").doc(player2Uid).get(),
    ]);

    const p1Name = p1Snap.exists ?
        (p1Snap.data().name || "Your opponent") : "Your opponent";
    const p2Name = p2Snap.exists ?
        (p2Snap.data().name || "Your opponent") : "Your opponent";

    // Send to player 1 — opponent is player 2
    const p1Locale = p1Snap.exists ?
        (p1Snap.data().locale || "en") : "en";
    const t1 = getStrings(p1Locale);
    const body1 = is24hWindow ?
        t1.matchReminder24hBody(p2Name) :
        t1.matchReminder1hBody(p2Name);

    await sendPushToUser(player1Uid, {
      notification: {title: t1.matchReminderTitle, body: body1},
      android: {notification: {channelId: "default",
        tag: `reminder_${matchId}`}},
      data: {type: "match_reminder", matchId: matchId},
    });

    // Send to player 2 — opponent is player 1
    const p2Locale = p2Snap.exists ?
        (p2Snap.data().locale || "en") : "en";
    const t2 = getStrings(p2Locale);
    const body2 = is24hWindow ?
        t2.matchReminder24hBody(p1Name) :
        t2.matchReminder1hBody(p1Name);

    await sendPushToUser(player2Uid, {
      notification: {title: t2.matchReminderTitle, body: body2},
      android: {notification: {channelId: "default",
        tag: `reminder_${matchId}`}},
      data: {type: "match_reminder", matchId: matchId},
    });

    console.log(
        `✅ Reminder sent for match ${matchId}`,
        `(${is24hWindow ? "24h" : "1h"} window)`,
    );
  }
});

// ─────────────────────────────────────────────────────
// 5. MATCH REQUEST AUTO-EXPIRY
//    Runs daily. Finds pending requests older than 2 days
//    and marks them expired, then notifies the sender.
// ─────────────────────────────────────────────────────
exports.onMatchRequestExpiry = onSchedule("every 60 minutes", async () => {
  const twoDaysAgo = new Date(Date.now() - 2 * 24 * 60 * 60 * 1000);

  const snapshot = await db.collection("match_requests")
      .where("status", "==", "pending")
      .where("createdAt", "<", twoDaysAgo)
      .get();

  if (snapshot.empty) {
    console.log("No expired match requests found.");
    return;
  }

  console.log(`Found ${snapshot.docs.length} expired request(s).`);

  for (const doc of snapshot.docs) {
    const request = doc.data();
    const fromUid = request.fromUid;
    const toUid = request.toUid;

    // Mark as expired
    await doc.ref.update({status: "expired"});

    // Get both user names for the notification
    const [fromSnap, toSnap] = await Promise.all([
      db.collection("users").doc(fromUid).get(),
      db.collection("users").doc(toUid).get(),
    ]);

    const toName = toSnap.exists ?
        (toSnap.data().name || "your opponent") : "your opponent";

    // Notify the sender in their language
    const fromLocale = fromSnap.exists ?
        (fromSnap.data().locale || "en") : "en";
    const t = getStrings(fromLocale);

    await sendPushToUser(fromUid, {
      notification: {
        title: t.requestExpiredTitle,
        body: t.requestExpiredBody(toName),
      },
      android: {
        notification: {
          channelId: "default",
          tag: `expired_${doc.id}`,
        },
      },
      data: {
        type: "request_expired",
        requestId: doc.id,
      },
    });

    console.log(`✅ Expired request ${doc.id} (from ${fromUid} to ${toUid})`);
  }
});

// ─────────────────────────────────────────────────────
// 6. MATCH COMPLETION STATS UPDATE
//    Updates matchesPlayed/wins/losses/totalDuration for BOTH players
//    symmetrically whenever a match becomes completed. Runs server-side
//    via the Admin SDK so it bypasses client security rules safely —
//    no client ever writes to another user's stats fields directly.
// ─────────────────────────────────────────────────────

/**
 * Which team (1 or 2) a registered player was on in a doubles match. The
 * creator is team 1; linked players are looked up in match.linkedPlayers
 * (slot names team1Player2 / team2Player1 / team2Player2). Mirrors
 * lib/utils/doubles_utils.dart's doublesViewerTeam().
 * @param {object} match The match document data.
 * @param {string} uid The player's UID.
 * @return {number} 1 or 2.
 */
function doublesTeamForUid(match, uid) {
  if (match.createdBy === uid) return 1;
  const linked = match.linkedPlayers || {};
  for (const slot of Object.keys(linked)) {
    if (linked[slot] === uid) return slot.startsWith("team2") ? 2 : 1;
  }
  return 1;
}

/**
 * Applies stats updates for a completed match to both relevant players.
 * Shared logic used by both the onCreate and onUpdate triggers below.
 * @param {object} match The match document data.
 * @return {Promise<void>}
 */
async function applyMatchStats(match) {
  const type = match.type || "regular";
  const duration = match.result?.durationMinutes || 0;
  const isTie = match.isTie === true;

  if (type === "doubles_guest") {
    // The creator is always registered; the other three slots may be
    // linked registered players (match.linkedPlayers → uid), the rest are
    // plain name strings. Everyone in `players` gets stats from THEIR
    // team's perspective.
    const uids = (match.players && match.players.length > 0) ?
      match.players : (match.createdBy ? [match.createdBy] : []);

    for (const uid of uids) {
      if (!uid) continue;
      const team = doublesTeamForUid(match, uid);
      const won = !isTie && match.winnerTeam === team;
      const lost = !isTie && match.winnerTeam !== team;

      const update = {
        matchesPlayed: admin.firestore.FieldValue.increment(1),
        totalDuration: admin.firestore.FieldValue.increment(duration),
      };
      if (won) update.wins = admin.firestore.FieldValue.increment(1);
      if (lost) update.losses = admin.firestore.FieldValue.increment(1);

      await db.collection("users").doc(uid).update(update);
    }
    return;
  }

  // Regular and guest matches: players array holds 1 (guest) or 2
  // (regular) registered UIDs. winnerUid is null for ties.
  const players = match.players || [];
  const winnerUid = match.winnerUid;

  for (const uid of players) {
    if (!uid || uid === "guest") continue; // skip placeholder guest entries

    const update = {
      matchesPlayed: admin.firestore.FieldValue.increment(1),
      totalDuration: admin.firestore.FieldValue.increment(duration),
    };

    if (!isTie) {
      if (winnerUid === uid) {
        update.wins = admin.firestore.FieldValue.increment(1);
      } else {
        update.losses = admin.firestore.FieldValue.increment(1);
      }
    }

    await db.collection("users").doc(uid).update(update);
  }
}

/**
 * Passively builds a "courts" dataset from the free-text location string
 * every match already records — no UI change, no extra user action.
 * Upserts one doc per (city, location) pair with a running use count, so
 * a real, organic list of frequently-used venues accumulates per city
 * over time. This is intentionally rough: location is free text (typos,
 * casing, "cancha" vs "Cancha"), so the key is just a lowercased/trimmed
 * string, not a cleaned-up canonical name — good enough to later power a
 * location autocomplete or surface popular courts, not a finished courts
 * database on its own. City comes from the match creator's own profile
 * (regular: player1Uid, guest/doubles_guest: createdBy), since matches
 * don't store city directly — same reasoning as ranking_utils.dart /
 * city_activity_utils.dart on the client side.
 * @param {object} match The match document data.
 * @return {Promise<void>}
 */
async function recordLocationUsage(match) {
  const rawLocation = (match.location || "").trim();
  if (!rawLocation) return;

  const type = match.type || "regular";
  const creatorUid = type === "regular" ? match.player1Uid : match.createdBy;
  if (!creatorUid) return;

  const userDoc = await db.collection("users").doc(creatorUid).get();
  const city = (userDoc.data()?.city || "").trim();
  if (!city) return;

  const normalizedCity = city.toLowerCase();
  const normalizedLocation = rawLocation.toLowerCase();
  // Doc ID must avoid '/' (Firestore path separator) — sanitize rather
  // than reject, since a location typed with a slash is still real data.
  const docId = `${normalizedCity}__${normalizedLocation}`
      .replace(/\//g, "-")
      .replace(/\s+/g, " ")
      .trim();
  if (!docId) return;

  await db.collection("courts").doc(docId).set({
    city,
    normalizedCity,
    name: rawLocation,
    normalizedLocation,
    useCount: admin.firestore.FieldValue.increment(1),
    lastUsedAt: admin.firestore.FieldValue.serverTimestamp(),
  }, {merge: true});
}

// ─────────────────────────────────────────────────────
// STALE SCHEDULED MATCHES
//    Runs daily over active (pending/confirmed) matches that were
//    accepted but never played/logged.
//    - With a scheduledDate: prompt "Did you play it?" 1 day after it,
//      auto-cancel 7 days after it.
//    - Without one: prompt 7 days after acceptance (match createdAt),
//      auto-cancel 10 days after acceptance.
//    Cancelled (not deleted): status "cancelled", cancelReason
//    "inactivity", cancelledAt. Matches already overdue by more than
//    STALE_SILENT_DAYS (the first run's backlog) are cancelled silently
//    (cancelSilent: true) so nobody gets a flood of notifications.
//    Keep these numbers in sync with lib/utils/stale_match_utils.dart.
// ─────────────────────────────────────────────────────
const STALE_DAY_MS = 24 * 60 * 60 * 1000;
const STALE_PROMPT_AFTER_SCHEDULE_DAYS = 1;
const STALE_CANCEL_AFTER_SCHEDULE_DAYS = 7;
const STALE_PROMPT_AFTER_ACCEPT_DAYS = 7;
const STALE_CANCEL_AFTER_ACCEPT_DAYS = 10;
const STALE_SILENT_DAYS = 3;

/**
 * Computes when a still-active match should be prompted / cancelled.
 * @param {object} match - The match document data.
 * @return {{promptAt: Date, cancelAt: Date}|null} Null if no reference time.
 */
function staleMatchTimes(match) {
  const scheduled = match.scheduledDate && match.scheduledDate.toDate ?
      match.scheduledDate.toDate() : null;
  const created = match.createdAt && match.createdAt.toDate ?
      match.createdAt.toDate() : null;
  if (scheduled) {
    return {
      promptAt: new Date(scheduled.getTime() +
          STALE_PROMPT_AFTER_SCHEDULE_DAYS * STALE_DAY_MS),
      cancelAt: new Date(scheduled.getTime() +
          STALE_CANCEL_AFTER_SCHEDULE_DAYS * STALE_DAY_MS),
    };
  }
  if (created) {
    return {
      promptAt: new Date(created.getTime() +
          STALE_PROMPT_AFTER_ACCEPT_DAYS * STALE_DAY_MS),
      cancelAt: new Date(created.getTime() +
          STALE_CANCEL_AFTER_ACCEPT_DAYS * STALE_DAY_MS),
    };
  }
  return null;
}

exports.onStaleMatchCleanup = onSchedule("every 24 hours", async () => {
  const now = new Date();
  const snapshot = await db.collection("matches")
      .where("status", "in", ["pending", "confirmed"])
      .get();

  for (const doc of snapshot.docs) {
    const match = doc.data();
    // Regular 1v1 matches only (guest/doubles are created completed).
    if ((match.type || "regular") !== "regular") continue;
    const players = match.players || [];
    if (players.length < 2) continue;

    const times = staleMatchTimes(match);
    if (!times) continue;

    const names = {};
    const locales = {};
    const loadUsers = async () => {
      for (const uid of players) {
        const s = await db.collection("users").doc(uid).get();
        names[uid] = (s.exists && s.data().name) || "your opponent";
        locales[uid] = (s.exists && s.data().locale) || "en";
      }
    };

    if (now >= times.cancelAt) {
      const silent =
          now.getTime() - times.cancelAt.getTime() >
          STALE_SILENT_DAYS * STALE_DAY_MS;
      await doc.ref.update({
        status: "cancelled",
        cancelReason: "inactivity",
        cancelSilent: silent,
        cancelledAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      console.log(`🧹 Auto-cancelled stale match ${doc.id}` +
          `${silent ? " (silent backlog)" : ""}`);
      if (silent) continue;

      await loadUsers();
      for (const uid of players) {
        const other = players.find((u) => u !== uid);
        const t = getStrings(locales[uid]);
        await sendPushToUser(uid, {
          notification: {
            title: t.matchAutoCancelledTitle,
            body: t.matchAutoCancelledBody(names[other]),
          },
          android: {notification: {channelId: "default"}},
          data: {type: "match_auto_cancelled", matchId: doc.id},
        });
      }
      continue;
    }

    if (now >= times.promptAt) {
      const sent = match.stalePromptSentAt && match.stalePromptSentAt.toDate ?
          match.stalePromptSentAt.toDate() : null;
      // Send once per prompt time (re-sends if the match was rescheduled).
      if (sent && sent >= times.promptAt) continue;

      await doc.ref.update({
        stalePromptSentAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      await loadUsers();
      for (const uid of players) {
        const other = players.find((u) => u !== uid);
        const t = getStrings(locales[uid]);
        await sendPushToUser(uid, {
          notification: {
            title: t.matchStalePromptTitle,
            body: t.matchStalePromptBody(names[other]),
          },
          android: {notification: {channelId: "default"}},
          data: {type: "match_stale_prompt", matchId: doc.id},
        });
      }
      console.log(`❓ Stale-match prompt sent for ${doc.id}`);
    }
  }
});

// Case A: match created already completed (guest matches, doubles matches)
exports.onMatchCreatedCompleted = onDocumentCreated(
    "matches/{matchId}",
    async (event) => {
      const match = event.data.data();
      if (match.status !== "completed") return;

      console.log(`Match ${event.params.matchId} created as completed — applying stats.`);
      await applyMatchStats(match);
      await applyEloRatings(match);
      await recordLocationUsage(match);
      await notifyLinkedDoublesPlayers(event.params.matchId, match);
    },
);

// Case B: match updated to completed (regular matches via Add Match Result)
exports.onMatchUpdatedCompleted = onDocumentUpdated(
    "matches/{matchId}",
    async (event) => {
      const before = event.data.before.data();
      const after = event.data.after.data();

      // Only fire on the transition into 'completed'
      if (before.status === "completed") return;
      if (after.status !== "completed") return;

      console.log(`Match ${event.params.matchId} updated to completed — applying stats.`);
      await applyMatchStats(after);
      await applyEloRatings(after);
      await recordLocationUsage(after);
      await notifyPlayersToRate(event.params.matchId, after);
    },
);

/**
 * Pushes a "you were added to a doubles match" notification to every
 * linked registered player (everyone in `players` except the creator).
 * @param {string} matchId
 * @param {object} match
 * @return {Promise<void>}
 */
async function notifyLinkedDoublesPlayers(matchId, match) {
  if ((match.type || "regular") !== "doubles_guest") return;
  const players = match.players || [];
  const creatorUid = match.createdBy;
  const linked = players.filter((u) => u && u !== creatorUid);
  if (linked.length === 0) return;

  const creatorSnap = await db.collection("users").doc(creatorUid).get();
  const creatorName = (creatorSnap.exists && creatorSnap.data().name) ||
    (match.team1 && match.team1.player1) || "Someone";

  for (const uid of linked) {
    const userSnap = await db.collection("users").doc(uid).get();
    if (!userSnap.exists) continue;

    const t = getStrings(userSnap.data().locale || "en");
    await sendPushToUser(uid, {
      notification: {
        title: t.doublesLinkedTitle,
        body: t.doublesLinkedBody(creatorName),
      },
      android: {
        notification: {
          channelId: "default",
        },
      },
      data: {
        type: "doubles_linked",
        matchId: matchId,
      },
    });
  }
}

// A linked player tapped "This wasn't me" (client removes their uid from
// `players`): reverse the stats applyMatchStats credited to them, from
// THEIR team's perspective (looked up in the BEFORE data's linkedPlayers).
exports.onDoublesPlayerRemoved = onDocumentUpdated(
    "matches/{matchId}",
    async (event) => {
      const before = event.data.before.data();
      const after = event.data.after.data();
      if ((before.type || "regular") !== "doubles_guest") return;
      if (before.status !== "completed") return;

      const beforePlayers = before.players || [];
      const afterPlayers = after.players || [];
      const removed = beforePlayers.filter(
          (u) => u && !afterPlayers.includes(u) && u !== before.createdBy,
      );
      if (removed.length === 0) return;

      const duration = (before.result && before.result.durationMinutes) || 0;
      const isTie = before.isTie === true;

      for (const uid of removed) {
        const team = doublesTeamForUid(before, uid);
        const won = !isTie && before.winnerTeam === team;
        const lost = !isTie && before.winnerTeam !== team;
        const update = {
          matchesPlayed: admin.firestore.FieldValue.increment(-1),
          totalDuration: admin.firestore.FieldValue.increment(-duration),
        };
        if (won) update.wins = admin.firestore.FieldValue.increment(-1);
        if (lost) update.losses = admin.firestore.FieldValue.increment(-1);

        console.log(`Reversing doubles stats for ${uid} on ` +
          `${event.params.matchId} (removed themselves).`);
        await db.collection("users").doc(uid).update(update).catch(() => {
          // Profile already gone — nothing to reverse
        });
      }
    },
);

// ─────────────────────────────────────────────────────
// DYNAMIC SKILL RATING (Phase 2, Elo-style)
//    Regular 1v1 matches only — guest opponents aren't full
//    accounts yet and doubles outcomes depend on a partner's
//    skill too, so neither feeds the rating. Runs alongside
//    applyMatchStats via the Admin SDK; eloRating/eloMatchesPlayed
//    are never written by the client, so no rules changes needed
//    (same pattern as the reputation rating aggregates).
// ─────────────────────────────────────────────────────

const ELO_STARTING_RATING = 1200;
const ELO_K_FACTOR_PROVISIONAL = 32; // first ELO_PROVISIONAL_MATCH_COUNT
const ELO_K_FACTOR_ESTABLISHED = 16; // matches, then it settles down
const ELO_PROVISIONAL_MATCH_COUNT = 20;

/**
 * Returns the K-factor (how much a single result moves the rating) for
 * a player based on how many Elo-rated matches they've played so far —
 * larger while their rating is still settling, smaller once established.
 * Mirrors the provisional/established split used by chess federations.
 * @param {number} eloMatchesPlayed
 * @return {number}
 */
function eloKFactor(eloMatchesPlayed) {
  return eloMatchesPlayed < ELO_PROVISIONAL_MATCH_COUNT ?
      ELO_K_FACTOR_PROVISIONAL :
      ELO_K_FACTOR_ESTABLISHED;
}

/**
 * Applies a standard Elo rating update to both players of a completed
 * regular (non-guest, non-doubles) 1v1 match. Runs inside a transaction
 * so two matches completing for the same player around the same time
 * never read a stale rating for them.
 * @param {object} match The match document data.
 * @return {Promise<void>}
 */
async function applyEloRatings(match) {
  const type = match.type || "regular";
  if (type !== "regular") return;

  // Tiebreak-only matches (each "set" is a standalone tiebreak, not a
  // full set) still count toward matchesPlayed/wins/losses via
  // applyMatchStats() above, but are excluded from Elo — a tiebreak is a
  // much smaller, noisier sample of relative skill than a full match, and
  // weighting it the same as a real match would also make the existing
  // collusion risk (two players repeatedly faking results) cheaper to
  // pull off, since a fake tiebreak is quicker to fabricate than fake sets.
  if (match.result && match.result.scoringMode === "tiebreakOnly") return;

  // Since v1.4.39 only Official and Pro-Set matches feed the ranking: Short
  // Set, Open (free scoring) and Tie-break-only are too easy to fabricate or
  // too noisy a sample of skill. A match with no recorded format is Official.
  // Those matches still count toward matchesPlayed/wins/losses. Only applies
  // from now on: existing ratings are not recalculated.
  const eloMode = (match.result && match.result.scoringMode) || "official";
  if (eloMode !== "official" && eloMode !== "proSet") return;

  const players = (match.players || [])
      .filter((uid) => uid && uid !== "guest");
  if (players.length !== 2) return;

  const [uidA, uidB] = players;
  const isTie = match.isTie === true;
  const winnerUid = match.winnerUid;

  let scoreA;
  if (isTie) {
    scoreA = 0.5;
  } else if (winnerUid === uidA) {
    scoreA = 1;
  } else if (winnerUid === uidB) {
    scoreA = 0;
  } else {
    console.log("⚠️ Skipping Elo update — winnerUid didn't match either " +
        "player for match with players", players);
    return;
  }
  const scoreB = 1 - scoreA;

  await db.runTransaction(async (tx) => {
    const refA = db.collection("users").doc(uidA);
    const refB = db.collection("users").doc(uidB);
    const [snapA, snapB] = await Promise.all([tx.get(refA), tx.get(refB)]);

    if (!snapA.exists || !snapB.exists) return;

    const ratingA = snapA.data().eloRating ?? ELO_STARTING_RATING;
    const ratingB = snapB.data().eloRating ?? ELO_STARTING_RATING;
    const matchesA = snapA.data().eloMatchesPlayed ?? 0;
    const matchesB = snapB.data().eloMatchesPlayed ?? 0;

    const expectedA = 1 / (1 + Math.pow(10, (ratingB - ratingA) / 400));
    const expectedB = 1 - expectedA;

    const newRatingA =
        Math.round(ratingA + eloKFactor(matchesA) * (scoreA - expectedA));
    const newRatingB =
        Math.round(ratingB + eloKFactor(matchesB) * (scoreB - expectedB));

    tx.update(refA, {
      eloRating: newRatingA,
      eloMatchesPlayed: admin.firestore.FieldValue.increment(1),
    });
    tx.update(refB, {
      eloRating: newRatingB,
      eloMatchesPlayed: admin.firestore.FieldValue.increment(1),
    });

    console.log(
        `✅ Elo updated: ${uidA} ${ratingA}→${newRatingA}, ` +
        `${uidB} ${ratingB}→${newRatingB}`,
    );
  });
}

/**
 * Notifies both players of a just-completed regular match that they can
 * now rate their opponent. Sent to both regardless of who submitted the
 * result — the submitter already gets an in-app rating prompt immediately
 * after submitting, so this also acts as a safety net for them in case
 * they dismissed it without rating, not just a nudge for the other player.
 * @param {string} matchId
 * @param {object} match
 * @return {Promise<void>}
 */
async function notifyPlayersToRate(matchId, match) {
  const players = match.players || [];
  if (players.length !== 2) return;

  for (const uid of players) {
    const userSnap = await db.collection("users").doc(uid).get();
    if (!userSnap.exists) continue;

    const locale = userSnap.data().locale || "en";
    const t = getStrings(locale);

    await sendPushToUser(uid, {
      notification: {
        title: t.rateOpponentTitle,
        body: t.rateOpponentBody,
      },
      android: {
        notification: {
          channelId: "default",
        },
      },
      data: {
        type: "rate_opponent",
        matchId: matchId,
      },
    });
  }
}

// ─────────────────────────────────────────────────────
// OPPONENT RATINGS (Phase 1, regular matches only)
// ─────────────────────────────────────────────────────

// Rating docs are written client-side (matches/{matchId}/ratings/{raterUid},
// enforced by firestore.rules), but the rolled-up aggregate fields on
// users/{uid} are only ever written here via the Admin SDK — same pattern
// as applyMatchStats for matchesPlayed/wins/losses. A no-show report and
// a star rating are tracked separately so a no-show never drags down the
// sportsmanship average; it's its own distinct signal.
exports.onOpponentRatingCreated = onDocumentCreated(
    "matches/{matchId}/ratings/{raterUid}",
    async (event) => {
      const rating = event.data.data();
      const ratedUid = rating.ratedUid;
      if (!ratedUid) return;

      const update = {};

      if (rating.noShow === true) {
        update.noShowCount = admin.firestore.FieldValue.increment(1);
      } else if (typeof rating.stars === "number" && rating.stars > 0) {
        update.reputationRatingCount = admin.firestore.FieldValue.increment(1);
        update.reputationRatingSum =
            admin.firestore.FieldValue.increment(rating.stars);
      }

      if (Object.keys(update).length === 0) return;

      console.log(`Rating for match ${event.params.matchId} rolled up onto user ${ratedUid}.`);
      await db.collection("users").doc(ratedUid).update(update);
    },
);

// ─────────────────────────────────────────────────────
// ACCOUNT DELETION
//    A callable function the client invokes directly, rather than a
//    Firebase Auth onDelete trigger — auth onDelete triggers have
//    known reliability gaps (they don't fire for batch deletions, and
//    behave inconsistently for SDK-initiated deletes in some cases),
//    so relying on one here would risk silently leaving orphaned data
//    behind. A callable function is one atomic, authoritative flow:
//    everything below runs to completion (or throws) as part of the
//    same request the client is awaiting.
//
//    Deletion order matters: Firestore/Storage cleanup happens FIRST,
//    and the Firebase Auth account is only deleted LAST. If any
//    cleanup step throws, the user's account still exists and they
//    can retry — we never want to destroy their ability to sign back
//    in while cleanup is only partially done.
//
//    Using the Admin SDK for the final auth.deleteUser() call also
//    sidesteps Firebase's "requires recent login" restriction — that
//    restriction only applies to the client SDK's self-service
//    currentUser.delete(), not to a privileged server-side deletion,
//    so the client never needs to re-authenticate before calling this.
// ─────────────────────────────────────────────────────
/**
 * Records a city a user typed that is not in the app's bundled list, so the
 * owner can review it in the Firebase Console (collection `cities`).
 * status: 'pending' -> owner sets 'approved' (then it appears in everyone's
 * suggestions) or 'rejected'. Never overwrites an already approved/rejected
 * decision. Callable (not a users-doc trigger) so it only runs when a user
 * actually saves a custom city, not on every lastActive heartbeat.
 */
exports.reportCustomCity = onCall(async (request) => {
  if (!request.auth) {
    throw new HttpsError("unauthenticated", "You must be signed in.");
  }
  const uid = request.auth.uid;
  const city = String((request.data || {}).city || "").trim();
  const cc = String((request.data || {}).countryCode || "")
      .trim().toUpperCase();
  if (city.length < 2 || city.length > 60 || !/^[A-Z]{2}$/.test(cc) ||
      /https?:|www\.|@|\d{3,}/i.test(city)) {
    throw new HttpsError("invalid-argument", "invalid_city");
  }
  const key = city.normalize("NFD").replace(/[̀-ͯ]/g, "")
      .toLowerCase().replace(/\s+/g, " ");
  const ref = db.collection("cities").doc(`${cc}__${key}`.replace(/\//g, "-"));

  await db.runTransaction(async (tx) => {
    const snap = await tx.get(ref);
    if (!snap.exists) {
      tx.set(ref, {
        name: city,
        countryCode: cc,
        status: "pending",
        reportCount: 1,
        reporters: [uid],
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        lastReportedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      return;
    }
    const data = snap.data();
    if (data.status !== "pending") return;
    if ((data.reporters || []).includes(uid)) return;
    tx.update(ref, {
      reportCount: admin.firestore.FieldValue.increment(1),
      reporters: admin.firestore.FieldValue.arrayUnion(uid),
      lastReportedAt: admin.firestore.FieldValue.serverTimestamp(),
    });
  });
  return {ok: true};
});

exports.deleteMyAccount = onCall(async (request) => {
  if (!request.auth) {
    throw new HttpsError("unauthenticated", "You must be signed in.");
  }
  const uid = request.auth.uid;

  console.log(`🗑️ Starting account deletion for ${uid}`);

  // ── 1. Cancel any match requests involving this user, in either
  // direction. Both Incoming and Outgoing Requests screens do a LIVE
  // lookup of the other participant's profile (unlike matches, which
  // snapshot names at completion time) — leaving a pending request
  // pointing at a deleted profile would break that screen for the
  // other person.
  const [fromReqs, toReqs] = await Promise.all([
    db.collection("match_requests").where("fromUid", "==", uid).get(),
    db.collection("match_requests").where("toUid", "==", uid).get(),
  ]);
  if (!fromReqs.empty || !toReqs.empty) {
    const reqBatch = db.batch();
    fromReqs.docs.forEach((doc) => reqBatch.delete(doc.ref));
    toReqs.docs.forEach((doc) => reqBatch.delete(doc.ref));
    await reqBatch.commit();
    console.log(
        `Cancelled ${fromReqs.size + toReqs.size} match request(s) for ${uid}`,
    );
  }

  // ── 2. Delete guest/doubles matches this user created. Safe to
  // remove entirely — a guest/doubles match only ever has ONE real
  // registered account on it (the creator) until a guest later claims
  // it (or, for doubles, other players are linked — those are skipped
  // below), so this can never remove data another still-active real user
  // depends on. Regular matches, and guest matches this user merely
  // CLAIMED (created by someone else), are deliberately left alone.
  const createdMatchesSnap = await db.collection("matches")
      .where("createdBy", "==", uid)
      .get();

  // Linked singles matches still waiting for confirmation (either side):
  // cancel them so nobody is left with a match that can never be answered
  // (or auto-confirmed against a deleted profile).
  const awaitingAsOpponent = await db.collection("matches")
      .where("player2Uid", "==", uid)
      .where("status", "==", "awaiting_confirmation")
      .get();
  const awaitingDocs = [
    ...createdMatchesSnap.docs.filter(
        (d) => d.data().status === "awaiting_confirmation"),
    ...awaitingAsOpponent.docs,
  ];
  for (const doc of awaitingDocs) {
    await doc.ref.update({
      status: "cancelled",
      cancelReason: "account_deleted",
      cancelSilent: true,
      cancelledAt: admin.firestore.FieldValue.serverTimestamp(),
    });
  }

  for (const doc of createdMatchesSnap.docs) {
    const match = doc.data();
    if (match.type !== "guest" && match.type !== "doubles_guest") continue;

    // A doubles match with linked registered players also lives in THEIR
    // history — leave it alone (it keeps the typed names).
    if (match.type === "doubles_guest" &&
        (match.players || []).some((u) => u && u !== uid)) {
      continue;
    }

    // Clean up the phoneIndex lookup entry so it doesn't dangle
    const phone = match.guestOpponent && match.guestOpponent.phone;
    if (phone) {
      await db.collection("phoneIndex").doc(phone)
          .collection("matches").doc(doc.id).delete().catch(() => {
            // Index entry already gone — nothing to clean up
          });
    }

    // Recursively removes the match doc plus its messages/ratings
    // subcollections
    await db.recursiveDelete(doc.ref);
  }
  console.log(`Removed guest/doubles matches created by ${uid}`);

  // ── 3. Delete the profile photo from Storage, if any ──
  await getStorage().bucket().file(`profile_photos/${uid}.jpg`)
      .delete().catch(() => {
        // No photo on file — nothing to clean up
      });

  // ── 4. Delete the user's own document, including its headToHead
  // subcollection
  await db.recursiveDelete(db.collection("users").doc(uid));

  // ── 5. Finally, delete the Firebase Auth account itself ──
  await admin.auth().deleteUser(uid);

  console.log(`✅ Account ${uid} fully deleted`);
  return {success: true};
});
// ─────────────────────────────────────────────────────
// LINKED SINGLES MATCHES (Batch D)
//    A player logs a singles result against a REGISTERED opponent. The
//    match is saved as type "regular" with status "awaiting_confirmation"
//    and only becomes "completed" (which fires the normal stats / Elo /
//    rating pipeline) when the opponent confirms, or automatically 2 days
//    after submission. All writes go through these functions so the
//    anti-abuse limits can't be bypassed from the client.
//
//    Limits (rolling 24h, tracked in users/{sender}.linkedSubmitLog, a
//    list only the Admin SDK writes). Entry flags: v = frees the
//    per-opponent slot (confirmed, rejected, withdrawn), d = frees the
//    daily slot (confirmed, withdrawn), c = confirmed (feeds the pair cap).
//    Limits: max LINKED_DAILY_MAX submissions still waiting or rejected,
//    max LINKED_PER_OPPONENT_MAX pending per opponent, and max
//    LINKED_PAIR_CONFIRMED_MAX confirmed matches between the same two
//    players (either direction) in the window. Rejected/withdrawn
//    submissions are marked void (v: true): they stop counting toward the
//    per-opponent limit but still count toward the daily one.
// ─────────────────────────────────────────────────────
const LINKED_CONFIRM_MS = 2 * 24 * 60 * 60 * 1000;
const LINKED_REMINDER_BEFORE_MS = 24 * 60 * 60 * 1000;
const LINKED_WINDOW_MS = 24 * 60 * 60 * 1000;
const LINKED_DAILY_MAX = 5;
const LINKED_PAIR_CONFIRMED_MAX = 3;
const LINKED_PER_OPPONENT_MAX = 1;
const LINKED_MAX_SETS = 9;

/**
 * Validates and normalizes the sets sent by the client.
 * @param {any} rawSets
 * @return {Array<object>} Clean sets.
 */
function sanitizeLinkedSets(rawSets) {
  if (!Array.isArray(rawSets) || rawSets.length === 0 ||
      rawSets.length > LINKED_MAX_SETS) {
    throw new HttpsError("invalid-argument", "invalid_sets");
  }
  const isScore = (n) => Number.isInteger(n) && n >= 0 && n <= 99;
  return rawSets.map((s) => {
    if (!s || !isScore(s.p1) || !isScore(s.p2)) {
      throw new HttpsError("invalid-argument", "invalid_sets");
    }
    const out = {p1: s.p1, p2: s.p2};
    if (s.tb1 != null || s.tb2 != null) {
      if (!isScore(s.tb1) || !isScore(s.tb2)) {
        throw new HttpsError("invalid-argument", "invalid_sets");
      }
      out.tb1 = s.tb1;
      out.tb2 = s.tb2;
    }
    return out;
  });
}

/**
 * Creates a singles match awaiting the (registered) opponent's confirmation.
 */
exports.createLinkedSinglesMatch = onCall(async (request) => {
  if (!request.auth) {
    throw new HttpsError("unauthenticated", "You must be signed in.");
  }
  const senderUid = request.auth.uid;
  const d = request.data || {};
  const opponentUid = d.opponentUid;
  if (typeof opponentUid !== "string" || !opponentUid ||
      opponentUid === senderUid) {
    throw new HttpsError("invalid-argument", "invalid_opponent");
  }

  const sets = sanitizeLinkedSets(d.sets);
  let p1Wins = 0;
  let p2Wins = 0;
  for (const s of sets) {
    if (s.p1 > s.p2) p1Wins++;
    if (s.p2 > s.p1) p2Wins++;
  }
  const isTie = p1Wins === p2Wins;
  const winnerUid = isTie ? null : (p1Wins > p2Wins ? senderUid : opponentUid);

  const duration = d.durationMinutes;
  if (!Number.isInteger(duration) || duration <= 0 || duration > 1000) {
    throw new HttpsError("invalid-argument", "invalid_duration");
  }
  const location = typeof d.location === "string" ? d.location.trim() : "";
  if (!location || location.length > 200) {
    throw new HttpsError("invalid-argument", "invalid_location");
  }
  const matchDateMs = d.matchDateMs;
  if (!Number.isFinite(matchDateMs) ||
      matchDateMs > Date.now() + 24 * 60 * 60 * 1000) {
    throw new HttpsError("invalid-argument", "invalid_date");
  }
  const allowedModes =
      ["official", "proSet", "open", "tiebreakOnly", "shortSet"];
  const scoringMode = allowedModes.includes(d.scoringMode) ?
    d.scoringMode : "official";
  const notes = typeof d.notes === "string" ? d.notes.trim().slice(0, 500) : "";

  const senderRef = db.collection("users").doc(senderUid);
  const opponentRef = db.collection("users").doc(opponentUid);
  const matchRef = db.collection("matches").doc();
  const nowMs = Date.now();
  let senderName = "Player";

  await db.runTransaction(async (tx) => {
    const [senderSnap, opponentSnap] =
        await Promise.all([tx.get(senderRef), tx.get(opponentRef)]);
    if (!senderSnap.exists) {
      throw new HttpsError("failed-precondition", "invalid_sender");
    }
    if (!opponentSnap.exists) {
      throw new HttpsError("not-found", "invalid_opponent");
    }

    const log = (senderSnap.data().linkedSubmitLog || [])
        .filter((e) => e && nowMs - e.t < LINKED_WINDOW_MS);
    // Daily: only matches still waiting or rejected count (confirmed and
    // withdrawn ones free the slot).
    if (log.filter((e) => !e.d).length >= LINKED_DAILY_MAX) {
      throw new HttpsError("resource-exhausted", "daily_limit");
    }
    const sameOpponent =
        log.filter((e) => e.o === opponentUid && !e.v).length;
    if (sameOpponent >= LINKED_PER_OPPONENT_MAX) {
      throw new HttpsError("resource-exhausted", "opponent_limit");
    }
    // Pair cap: confirmed matches between these two players in the window,
    // counting both directions (the other player's log has the reverse).
    const otherLog = (opponentSnap.data().linkedSubmitLog || [])
        .filter((e) => e && nowMs - e.t < LINKED_WINDOW_MS);
    const pairConfirmed =
        log.filter((e) => e.o === opponentUid && e.c).length +
        otherLog.filter((e) => e.o === senderUid && e.c).length;
    if (pairConfirmed >= LINKED_PAIR_CONFIRMED_MAX) {
      throw new HttpsError("resource-exhausted", "pair_limit");
    }

    senderName = senderSnap.data().name || "Player";
    const opponentName = opponentSnap.data().name || "Player";

    log.push({t: nowMs, o: opponentUid, m: matchRef.id});
    tx.update(senderRef, {linkedSubmitLog: log});

    const matchDate = admin.firestore.Timestamp.fromMillis(matchDateMs);
    tx.set(matchRef, {
      type: "regular",
      status: "awaiting_confirmation",
      submittedVia: "linked_guest",
      createdBy: senderUid,
      players: [senderUid, opponentUid],
      player1Uid: senderUid,
      player2Uid: opponentUid,
      playerNames: {[senderUid]: senderName, [opponentUid]: opponentName},
      winnerUid: winnerUid,
      isTie: isTie,
      submittedAt: admin.firestore.FieldValue.serverTimestamp(),
      confirmBy: admin.firestore.Timestamp.fromMillis(nowMs + LINKED_CONFIRM_MS),
      reminderSent: false,
      result: {
        sets: sets,
        location: location,
        durationMinutes: duration,
        matchDate: matchDate,
        scoringMode: scoringMode,
        ...(d.superTiebreakDecider === true ?
          {superTiebreakDecider: true} : {}),
        ...(notes ? {notes: notes} : {}),
      },
      summary: {
        p1Name: senderName,
        p2Name: opponentName,
        p1Sets: p1Wins,
        p2Sets: p2Wins,
        matchDate: matchDate,
      },
    });
  });

  // Push to the opponent (outside the transaction)
  const oppSnap = await opponentRef.get();
  const t = getStrings((oppSnap.data() || {}).locale || "en");
  await sendPushToUser(opponentUid, {
    notification: {
      title: t.linkedMatchTitle,
      body: t.linkedMatchBody(senderName),
    },
    android: {notification: {channelId: "default"}},
    data: {type: "linked_match_confirm", matchId: matchRef.id},
  });

  return {matchId: matchRef.id};
});

/**
 * Updates the sender's log entry for a match with outcome flags.
 * @param {object} tx Firestore transaction.
 * @param {string} senderUid
 * @param {string} matchId
 * @param {object} senderSnap Already-read sender snapshot.
 * @param {object} flags e.g. {v: true, d: true, c: true}.
 */
function voidLinkedLogEntry(tx, senderUid, matchId, senderSnap, flags) {
  const log = (senderSnap.data() || {}).linkedSubmitLog || [];
  const updated = log.map((e) => e && e.m === matchId ? {...e, ...flags} : e);
  tx.update(db.collection("users").doc(senderUid), {linkedSubmitLog: updated});
}

/**
 * Sends the outcome push (confirmed / rejected) to the sender.
 * @param {string} senderUid
 * @param {string} otherUid
 * @param {string} matchId
 * @param {string} kind "confirmed" | "autoConfirmed" | "rejected"
 * @return {Promise<void>}
 */
async function notifyLinkedOutcome(senderUid, otherUid, matchId, kind) {
  const [senderSnap, otherSnap] = await Promise.all([
    db.collection("users").doc(senderUid).get(),
    db.collection("users").doc(otherUid).get(),
  ]);
  if (!senderSnap.exists) return;
  const t = getStrings(senderSnap.data().locale || "en");
  const otherName = (otherSnap.data() || {}).name || "Player";
  let title = t.linkedConfirmedTitle;
  let body = t.linkedConfirmedBody(otherName);
  if (kind === "autoConfirmed") body = t.linkedAutoConfirmedBody(otherName);
  if (kind === "rejected") {
    title = t.linkedRejectedTitle;
    body = t.linkedRejectedBody(otherName);
  }
  await sendPushToUser(senderUid, {
    notification: {title, body},
    android: {notification: {channelId: "default"}},
    data: {type: "linked_match_outcome", matchId, outcome: kind},
  });
}

/**
 * Confirm / reject (opponent) or withdraw (sender) an awaiting match.
 */
exports.respondLinkedSinglesMatch = onCall(async (request) => {
  if (!request.auth) {
    throw new HttpsError("unauthenticated", "You must be signed in.");
  }
  const uid = request.auth.uid;
  const {matchId, action} = request.data || {};
  if (typeof matchId !== "string" || !matchId ||
      !["confirm", "reject", "withdraw"].includes(action)) {
    throw new HttpsError("invalid-argument", "invalid_request");
  }

  const matchRef = db.collection("matches").doc(matchId);
  let senderUid;
  let opponentUid;

  await db.runTransaction(async (tx) => {
    const snap = await tx.get(matchRef);
    if (!snap.exists) throw new HttpsError("not-found", "not_found");
    const m = snap.data();
    if (m.status !== "awaiting_confirmation") {
      throw new HttpsError("failed-precondition", "not_awaiting");
    }
    senderUid = m.createdBy;
    opponentUid = m.player2Uid;

    if (action === "withdraw") {
      if (uid !== senderUid) {
        throw new HttpsError("permission-denied", "not_allowed");
      }
    } else if (uid !== opponentUid) {
      throw new HttpsError("permission-denied", "not_allowed");
    }

    if (action === "confirm") {
      // Confirmed: frees the per-opponent and daily slots, and counts
      // toward the pair cap (c).
      const senderSnap = await tx.get(db.collection("users").doc(senderUid));
      tx.update(matchRef, {
        status: "completed",
        completedAt: admin.firestore.FieldValue.serverTimestamp(),
        confirmedAt: admin.firestore.FieldValue.serverTimestamp(),
        confirmedBy: uid,
      });
      if (senderSnap.exists) {
        voidLinkedLogEntry(tx, senderUid, matchId, senderSnap,
            {v: true, d: true, c: true});
      }
    } else {
      const senderSnap = await tx.get(db.collection("users").doc(senderUid));
      tx.update(matchRef, {
        status: action === "reject" ? "rejected" : "withdrawn",
        respondedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
      if (senderSnap.exists) {
        // Rejected: frees the opponent slot only (still counts for the
        // daily limit). Withdrawn: frees both.
        voidLinkedLogEntry(tx, senderUid, matchId, senderSnap,
            action === "withdraw" ? {v: true, d: true} : {v: true});
      }
    }
  });

  if (action === "confirm") {
    await notifyLinkedOutcome(senderUid, opponentUid, matchId, "confirmed");
  } else if (action === "reject") {
    await notifyLinkedOutcome(senderUid, opponentUid, matchId, "rejected");
  }
  return {success: true};
});

// Hourly: remind the opponent 24h before the deadline, and auto-confirm
// matches whose deadline has passed.
exports.onLinkedMatchAutoConfirm = onSchedule("every 60 minutes", async () => {
  const snap = await db.collection("matches")
      .where("status", "==", "awaiting_confirmation")
      .get();
  const nowMs = Date.now();

  for (const doc of snap.docs) {
    try {
      const m = doc.data();
      if (m.submittedVia !== "linked_guest") continue;
      const confirmByMs = m.confirmBy && m.confirmBy.toMillis ?
        m.confirmBy.toMillis() : null;
      if (!confirmByMs) continue;

      if (confirmByMs <= nowMs) {
        // Both accounts must still exist, otherwise cancel quietly.
        const [a, b] = await Promise.all([
          db.collection("users").doc(m.createdBy).get(),
          db.collection("users").doc(m.player2Uid).get(),
        ]);
        if (!a.exists || !b.exists) {
          await doc.ref.update({
            status: "cancelled",
            cancelReason: "account_deleted",
            cancelSilent: true,
            cancelledAt: admin.firestore.FieldValue.serverTimestamp(),
          });
          continue;
        }
        let confirmed = false;
        await db.runTransaction(async (tx) => {
          const fresh = await tx.get(doc.ref);
          if (!fresh.exists ||
              fresh.data().status !== "awaiting_confirmation") return;
          tx.update(doc.ref, {
            status: "completed",
            completedAt: admin.firestore.FieldValue.serverTimestamp(),
            confirmedAt: admin.firestore.FieldValue.serverTimestamp(),
            autoConfirmed: true,
          });
          confirmed = true;
        });
        if (confirmed) {
          await notifyLinkedOutcome(
              m.createdBy, m.player2Uid, doc.id, "autoConfirmed");
        }
      } else if (!m.reminderSent &&
          confirmByMs - nowMs <= LINKED_REMINDER_BEFORE_MS) {
        const [oppSnap, senderSnap] = await Promise.all([
          db.collection("users").doc(m.player2Uid).get(),
          db.collection("users").doc(m.createdBy).get(),
        ]);
        if (!oppSnap.exists) continue;
        const t = getStrings(oppSnap.data().locale || "en");
        await sendPushToUser(m.player2Uid, {
          notification: {
            title: t.linkedReminderTitle,
            body: t.linkedReminderBody(
                (senderSnap.data() || {}).name || "Player"),
          },
          android: {notification: {channelId: "default"}},
          data: {type: "linked_match_confirm", matchId: doc.id},
        });
        await doc.ref.update({reminderSent: true});
      }
    } catch (e) {
      console.log(`⚠️ Linked match ${doc.id} processing failed:`, e);
    }
  }
});

// ─────────────────────────────────────────────────────
// DELETION REQUESTS — PUSH (Batch F)
// Pushes the other player when someone asks to delete a completed regular
// match, and the requester when it is accepted/rejected. A pending request
// that nobody answers expires on the client after 3 days (see
// lib/utils/deletion_request_utils.dart); nothing server-side depends on it.
// ─────────────────────────────────────────────────────

/**
 * Milliseconds of a Firestore Timestamp, or null.
 * @param {object} ts A Firestore Timestamp (or anything else).
 * @return {?number} Milliseconds since epoch.
 */
function tsMillis(ts) {
  return ts && typeof ts.toMillis === "function" ? ts.toMillis() : null;
}

/**
 * Reads a user's display name and locale.
 * @param {string} uid The user id.
 * @return {Promise<{name: string, locale: string}>} Name and locale.
 */
async function getNameAndLocale(uid) {
  const snap = await db.collection("users").doc(uid).get();
  const d = snap.exists ? snap.data() : {};
  return {name: d.name || "", locale: d.locale || "en"};
}

exports.onDeletionRequestChanged = onDocumentUpdated(
    "matches/{matchId}",
    async (event) => {
      const before = event.data.before.data();
      const after = event.data.after.data();
      if (!before || !after) return;
      if ((after.type || "regular") !== "regular") return;

      const bd = before.deletionRequest || null;
      const ad = after.deletionRequest || null;
      if (!ad) return;
      const matchId = event.params.matchId;

      const isNewRequest = ad.status === "pending" && (
        !bd || bd.status !== "pending" ||
        tsMillis(bd.createdAt) !== tsMillis(ad.createdAt)
      );

      if (isNewRequest) {
        const requester = ad.requestedBy;
        if (!requester) return;
        const {name} = await getNameAndLocale(requester);
        const recipients = (after.players || [])
            .filter((u) => u && u !== "guest" && u !== requester);
        for (const uid of recipients) {
          const {locale} = await getNameAndLocale(uid);
          const t = getStrings(locale);
          await sendPushToUser(uid, {
            notification: {
              title: t.deletionRequestTitle,
              body: t.deletionRequestBody(name || "Your opponent"),
            },
            android: {notification: {channelId: "default"}},
            data: {type: "deletion_request", matchId},
          });
        }
        return;
      }

      const answered = bd && bd.status === "pending" &&
        (ad.status === "accepted" || ad.status === "rejected");
      if (answered && ad.requestedBy) {
        const {name} = ad.resolvedBy ?
          await getNameAndLocale(ad.resolvedBy) : {name: ""};
        const {locale} = await getNameAndLocale(ad.requestedBy);
        const t = getStrings(locale);
        const who = name || "Your opponent";
        await sendPushToUser(ad.requestedBy, {
          notification: {
            title: t.deletionResultTitle,
            body: ad.status === "accepted" ?
              t.deletionAcceptedBody(who) : t.deletionRejectedBody(who),
          },
          android: {notification: {channelId: "default"}},
          data: {type: "deletion_result", matchId},
        });
      }
    },
);

// ─────────────────────────────────────────────────────
// LEVEL UPDATE REMINDER (Batch F)
// Existing users who haven't picked a level in the new system for their
// country (Colombian categories / NTRP) get one push a week until they do.
// Runs daily at 18:00 Bogotá; the last send is stored in the admin-only
// `levelPushSentAt` field (not in the client-writable rules allowlist).
// Mirrors SkillLevelPrompt.needsChoice on the client.
// ─────────────────────────────────────────────────────
const LEVEL_PUSH_INTERVAL_MS = 7 * 24 * 60 * 60 * 1000 - 60 * 60 * 1000;

/**
 * True when the user has no level in the system of their country.
 * @param {object} d The user document data.
 * @return {boolean} Whether the user still has to choose a level.
 */
function needsLevelChoice(d) {
  const system = String(d.countryCode || "").toUpperCase() === "CO" ?
    "co" : "ntrp";
  const hasLevel = (d.levelSystem === "co" || d.levelSystem === "ntrp") &&
    typeof d.levelValue === "number";
  return !hasLevel || d.levelSystem !== system;
}

exports.onLevelUpdateReminder = onSchedule(
    {schedule: "0 18 * * *", timeZone: "America/Bogota"},
    async () => {
      const now = Date.now();
      const snap = await db.collection("users").get();
      let sent = 0;
      for (const doc of snap.docs) {
        const d = doc.data();
        // Profile not finished yet → they will pick a level there.
        if (!d.tennisLevel) continue;
        if (!needsLevelChoice(d)) continue;
        if (Object.keys(d.fcmTokens || {}).length === 0) continue;
        const last = tsMillis(d.levelPushSentAt);
        if (last && now - last < LEVEL_PUSH_INTERVAL_MS) continue;

        const t = getStrings(d.locale || "en");
        try {
          await sendPushToUser(doc.id, {
            notification: {title: t.levelUpdateTitle, body: t.levelUpdateBody},
            android: {notification: {channelId: "default"}},
            data: {type: "level_update"},
          });
          await doc.ref.update({
            levelPushSentAt: admin.firestore.FieldValue.serverTimestamp(),
          });
          sent++;
        } catch (e) {
          console.log("Level push failed for", doc.id, e);
        }
      }
      console.log(`Level update reminders sent: ${sent}`);
    },
);
