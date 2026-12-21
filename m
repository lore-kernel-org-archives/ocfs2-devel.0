Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859243;
	b=XrfQr8vfrsBSBbUaCO/xPICV+jcorRGTykM+kUjcAKgsfro7Ba5S9VSgXTyp6XVARqV8
	 lJFeCoyW90zyc00FW2a32iIQhDNfi5h0W3x2na+S3CouzXxCH9EF5R0mWFwME7AgUT4dj
	 KBnMl09ZKfxldNba+oQeKj7BLMJSFybRu9U0GTrYDMm2xmxkcfwMmyJAl1ZL1dN001A7g
	 3Lj26qyTKklQYUCM3JEy5A1DCq/kt5RUNW9EbrSEvoMZO4Uhgntr3QQ43cAai+s2eR1Bf
	 Y/ByzA1VudixuBSxWOBIOdRFXNGq5gFH9R45xrefGevtbvcy1QBxbJfPXc23rFTyTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=poB3HK4c9ZWSyvZt3pwUL9lEZijEoL1fgin2InlJW4g=;
	b=Hq5Z2IdUZsQIG8BCPskIFxXSiBNpSaJG5t4othR8B3XVnyYVjq3n7GNHbUQQXrpVzW5x
	 xZ/J78FZY5FNVWa01BXlOsg3Fcqks484txAEpULRnpKkxc8XVJsEeDEVi0+rjJXEDZxYK
	 ZTB90x9YtUmLeikdTW7qwqXuf5MfcVb41VbZfJWpf7d9zqYgd1V2TZvS1uVc6xcgycIxG
	 kSS/6lxJyTqYGGkxnrM0H81ORJeQYbzcWm/496LVcR44zStwvMeVStSoVOxb0LYedDcaJ
	 9HWfsOY7v9chduIzTOBtMQzHm+UkOIVpEhC0K5Z7SwsrfA3c+19jeKwgtzaLK6RL0TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCCzQy7e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696DA606A33B
	for <ocfs2-devel@lists.linux.dev>; Mon, 21 Dec 2026 13:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCCzQy7e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F931F000DB;
	Mon, 21 Dec 2026 13:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859243;
	bh=poB3HK4c9ZWSyvZt3pwUL9lEZijEoL1fgin2InlJW4g=;
	h=From:To:Cc:Subject:Date;
	b=ZCCzQy7ebUTO7iny2kSB8oy41GbK6WgHb7atNOFm5NazuFm6i5yOG7V7z75XWRvtr
	 2zgjbKa7ZoCR5SprThl8lv5tct0EKu6z7AZtWbRnZSc/sUi4BpT21naViruMFyi9Tz
	 +dDUh6BCeEisognp04tSFUCmlDKVO8CEm4BmMY0g8UpYAApnuolxtonBmrnlwCnBd3
	 HRVIpkKKGaX2WcTLxkXGyt/G4wOk/rghH2n6v+fTBrGExH015ptqPL+9P8Z/WqT985
	 FKv43DQaeWhgDdUMpnltC5Of7VbeX+eT2bJ9HcgDRe63O5AelrO0SN9IUxxaDiIOld
	 gTOKTVGq8WB6w==
From: Sasha Levin <sashal@kernel.org>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH 1/2] ocfs2/dlm: do not leave a BLOCK MLE hashed without its reference
Date: Mon, 21 Dec 2026 08:20:40 -0500
Message-ID: <20261221132041.1884170-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

When the node expected to master a lock name dies while a local task
waits for that mastery in dlm_get_lock_resource(), the task hangs,
unkillable, and when any node later masters the name the MLE is freed
under it:

  BUG: KASAN: slab-use-after-free in dlm_get_lock_resource+0x2d61/0x3370
  Read of size 8 at addr ff1100001798c520 by task python3/441
   dlm_get_lock_resource+0x2d61/0x3370
   dlmlock+0x5e8/0x1d70
  Freed by task 441:
   __dlm_put_mle+0x3c7/0x5c0
   dlm_get_lock_resource+0x2d34/0x3370
  kernel BUG at fs/ocfs2/dlm/dlmmaster.c:224!

A BLOCK MLE holds a base reference for the assert_master of the node it
waits on. When that node dies, dlm_clean_block_mle() drops the reference
but leaves the MLE hashed as a BLOCK MLE, so a restarted
dlm_clean_master_list() walk or a later assert_master drops it again. It
also detaches the MLE from heartbeat events before the node down is
reported, so the waiter never restarts mastery.

Drop the base reference together with the BLOCK entry: unhash the MLE if
nobody waits on it, otherwise turn it into a MASTER MLE that stays
attached to heartbeat events, so the waiter restarts mastery among the
live nodes.

Found while reading the code around a lockdep report from slockdep.

Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on mm-nonmm-unstable, on top of "ocfs2/dlm: fix lock order inversion in
dlm_reset_mleres_owner()". Both patches also apply without it and on mainline.

 fs/ocfs2/dlm/dlmmaster.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
index fee44769a9662..ca2df6a8e4eab 100644
--- a/fs/ocfs2/dlm/dlmmaster.c
+++ b/fs/ocfs2/dlm/dlmmaster.c
@@ -3361,17 +3361,24 @@ static void dlm_clean_block_mle(struct dlm_ctxt *dlm,
 		     "master\n", dead_node);
 		spin_unlock(&mle->spinlock);
 	} else {
-		/* Must drop the refcount by one since the assert_master will
-		 * never arrive. This may result in the mle being unlinked and
-		 * freed, but there may still be a process waiting in the
-		 * dlmlock path which is fine. */
+		/*
+		 * The base ref of a BLOCK mle belongs to the assert_master
+		 * of the expected master, which will never arrive. Drop it
+		 * together with the BLOCK entry. A local waiter keeps the
+		 * mle as a MASTER mle, still attached to heartbeat events so
+		 * that it sees the node down and restarts mastery.
+		 */
 		mlog(0, "node %u was expected master\n", dead_node);
+		if (mle->inuse)
+			mle->type = DLM_MLE_MASTER;
 		atomic_set(&mle->woken, 1);
 		spin_unlock(&mle->spinlock);
 		wake_up(&mle->wq);
 
-		/* Do not need events any longer, so detach from heartbeat */
-		__dlm_mle_detach_hb_events(dlm, mle);
+		if (!mle->inuse) {
+			__dlm_unlink_mle(dlm, mle);
+			__dlm_mle_detach_hb_events(dlm, mle);
+		}
 		__dlm_put_mle(mle);
 	}
 }
-- 
2.53.0

