Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859244;
	b=haj9AM8PBbqAcZO6FprGHZXlrpggHntsX97e227f04wtsZcXDUy6FWuQK48CPo8Ej5KN
	 Q6hmn8DL2oxQ0C5PL4sAJjv2YsI4izQckQMXOgymXFWFN1o4TOUFP6oO7WoFRdmam5lsq
	 OrhsYBbHdPTnizGIkvwjJjKgBjNCEmrJwk0oUEn3uF1PUxq11+SQBB2OYZQwo6ADoxRyy
	 Gjm+Zlt12o81M92cqwSAZMx0LGe3jzDuoLEjbK5aWetZAGDDB1avbwh+Lc96ZS0J/8z5P
	 zlozoLs0tyI3w30yMCTvj2NYsLK21kuy53+WFKC0CR+OvysvSNgqzTWZEnYmCcx/2FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fUY9fxajIeJ9dCQmOy0TUto3FJZz2SlOCke9SexScsI=;
	b=ijCE7v+hacLWrcK6d2H8D9FTNrXrnGvQ6QQjt9xuPso1qLR+xaB5tvjMbCf1ZkZYWH/S
	 1NrP6IxPcL7bf7vfOeOU4vC1PKen+VnRLVDMLQT/ikLdaWveXPoj7KqLqvvfOZnOwH40/
	 VhKnTJEzXlSrIYCPyf2mwJ4eedn5X0c1r7yZK3Oxup0iaYgKp6v+vvnLC1mDbENtk4dRl
	 c9jmtmLFFTn7czdoQt5Fvp95tyDCLYX2gEW298+TvJiNP8kg7KXOyj/jHwmXt4dSBejP9
	 VqnSnGPZn/J16/nzgKIDtWCDjTov4oX9OjuxuYvDZo3Mh75jDsTIT1uSgu7UH6vuL5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqwwLxxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628A8606A688
	for <ocfs2-devel@lists.linux.dev>; Mon, 21 Dec 2026 13:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqwwLxxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5594B1F000DD;
	Mon, 21 Dec 2026 13:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859244;
	bh=fUY9fxajIeJ9dCQmOy0TUto3FJZz2SlOCke9SexScsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cqwwLxxrYuqXuphmD6oHMMO2d70eeyLekcXZHHmaUnrJEi4hh2/wR0G8VXjbdgtE6
	 GsbTO63OUSAW/0owaS0vrj7bVSmSDaOKpHSHDpFKrC/+WUTMeYb274YorAvhHmCJhy
	 klpHewdPYW2NcnZZCmr/CBGUgupcGiwxiRQpKSCINwOFX4M8zm3c5CtDTFt26pQnHt
	 j/nc04IrGK2VeAwirplA9SmGliaZkt1rmk/IYJUXecssvcw73pQsDOByZOSYMuE5jp
	 OgVJxQVbOJlP9SkMDIDxgGrG2CYx1b6jW0QtJd1RhCRacHynmndpmjjR8MKjrjnIJx
	 gYlqWh2gdwnCQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH 2/2] ocfs2/dlm: do not lose a node death to a quick rejoin
Date: Mon, 21 Dec 2026 08:20:41 -0500
Message-ID: <20261221132041.1884170-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221132041.1884170-1-sashal@kernel.org>
References: <20261221132041.1884170-1-sashal@kernel.org>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On an o2cb cluster, a task mastering a lock resource can hang in D
state when a node it waits for dies and joins the domain again between
two of the task's rechecks, which are up to five seconds apart. Now
that a BLOCK MLE whose expected master dies becomes a MASTER MLE,
so can a task that was blocked on that master. A later request for
the same name from a higher-numbered node, which can be the restarted
node, then hangs behind it, and both can stay stuck indefinitely.

dlm_wait_for_lock_mastery() notices a node death only because the dead
node is missing from the MLE's node_map but still in its vote_map. The
join sets the node_map bit again, so a death and a join between two
rechecks leave both maps equal, and the waiter keeps waiting for a
response or an assert that may never come.

Record in a MASTER MLE that a node left its node_map, which a join
does not undo, and have a waiter with no master yet restart mastery
with the reset it already does for a node that went down.

Found while reviewing a fix for a report from slockdep.

Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ocfs2/dlm/dlmcommon.h |  1 +
 fs/ocfs2/dlm/dlmmaster.c | 35 ++++++++++++++++++++++++-----------
 2 files changed, 25 insertions(+), 11 deletions(-)

diff --git a/fs/ocfs2/dlm/dlmcommon.h b/fs/ocfs2/dlm/dlmcommon.h
index 58b28dfa8d34e..6429f561ca5f9 100644
--- a/fs/ocfs2/dlm/dlmcommon.h
+++ b/fs/ocfs2/dlm/dlmcommon.h
@@ -51,6 +51,7 @@ struct dlm_master_list_entry {
 	unsigned long node_map[BITS_TO_LONGS(O2NM_MAX_NODES)];
 	u8 master;
 	u8 new_master;
+	u8 node_gone;
 	enum dlm_mle_type type;
 	struct o2hb_callback_func mle_hb_up;
 	struct o2hb_callback_func mle_hb_down;
diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
index ca2df6a8e4eab..ea2bbe2256d17 100644
--- a/fs/ocfs2/dlm/dlmmaster.c
+++ b/fs/ocfs2/dlm/dlmmaster.c
@@ -266,6 +266,7 @@ static void dlm_init_mle(struct dlm_master_list_entry *mle,
 	bitmap_zero(mle->response_map, O2NM_MAX_NODES);
 	mle->master = O2NM_MAX_NODES;
 	mle->new_master = O2NM_MAX_NODES;
+	mle->node_gone = 0;
 	mle->inuse = 0;
 
 	BUG_ON(mle->type != DLM_MLE_BLOCK &&
@@ -361,10 +362,13 @@ static void dlm_mle_node_down(struct dlm_ctxt *dlm,
 {
 	spin_lock(&mle->spinlock);
 
-	if (!test_bit(idx, mle->node_map))
+	if (!test_bit(idx, mle->node_map)) {
 		mlog(0, "node %u already removed from nodemap!\n", idx);
-	else
+	} else {
 		clear_bit(idx, mle->node_map);
+		if (mle->type == DLM_MLE_MASTER)
+			mle->node_gone = 1;
+	}
 
 	spin_unlock(&mle->spinlock);
 }
@@ -1036,7 +1040,8 @@ static int dlm_wait_for_lock_mastery(struct dlm_ctxt *dlm,
 	spin_lock(&mle->spinlock);
 	m = mle->master;
 	map_changed = !bitmap_equal(mle->vote_map, mle->node_map,
-				    O2NM_MAX_NODES);
+				    O2NM_MAX_NODES) ||
+		      (mle->node_gone && m == O2NM_MAX_NODES);
 	voting_done = bitmap_equal(mle->vote_map, mle->response_map,
 				   O2NM_MAX_NODES);
 
@@ -1201,6 +1206,15 @@ static int dlm_bitmap_diff_iter_next(struct dlm_bitmap_diff_iter *iter,
 	return bit;
 }
 
+static void dlm_mle_reset_votes(struct dlm_ctxt *dlm,
+				struct dlm_master_list_entry *mle)
+{
+	bitmap_zero(mle->maybe_map, O2NM_MAX_NODES);
+	bitmap_zero(mle->response_map, O2NM_MAX_NODES);
+	bitmap_copy(mle->vote_map, mle->node_map, O2NM_MAX_NODES);
+	if (mle->type != DLM_MLE_BLOCK)
+		set_bit(dlm->node_num, mle->maybe_map);
+}
 
 static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
 				    struct dlm_lock_resource *res,
@@ -1276,18 +1290,17 @@ static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
 
 			/* now blank out everything, as if we had never
 			 * contacted anyone */
-			bitmap_zero(mle->maybe_map, O2NM_MAX_NODES);
-			bitmap_zero(mle->response_map, O2NM_MAX_NODES);
-			/* reset the vote_map to the current node_map */
-			bitmap_copy(mle->vote_map, mle->node_map,
-				    O2NM_MAX_NODES);
-			/* put myself into the maybe map */
-			if (mle->type != DLM_MLE_BLOCK)
-				set_bit(dlm->node_num, mle->maybe_map);
+			dlm_mle_reset_votes(dlm, mle);
 		}
 		ret = -EAGAIN;
 		node = dlm_bitmap_diff_iter_next(&bdi, &sc);
 	}
+
+	if (mle->node_gone) {
+		mle->node_gone = 0;
+		dlm_mle_reset_votes(dlm, mle);
+		ret = -EAGAIN;
+	}
 	return ret;
 }
 
-- 
2.53.0

