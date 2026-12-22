Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935421;
	b=mDU7Hpn5hh/GU4NYV3ikOUUPTiCzohllwOBHaZsG+KAJA+Z7ZUGbJWloPU0S098d8lZM
	 Jw1yzNj5oEayUEzF7ZRqEnDif0B5lD+dSs+I9qlR7aYLBiF+hke+FpY9E6COXa9IFykqi
	 +7oMVMsmZVTpDYVe5aXhrNt9yo8/4H1ybvbpxJmwII6Ajk9AIlir/d3tfWR5vJDC+VwjN
	 EqZJrhXIveZwKIWq8AwBjGXakU4IQpnBkaMVLFLAFp76J55F6XmKearvmUKCtA/AhslaR
	 hklP0HlkRZkM6fbPylUN6QBgu91TBEOgr0h0+c8bRX2kx7D5pkl2pMRKWBOc3hBbHaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/nhg6HoRxNmtQqbzgPLu4OuiVH4Lg4b628aIrDGBW3o=;
	b=hujpS/4keS4kw1D/AbJnH/LSGTsG5Gdu8FcHwRdRaGVfF3ohK5Y+SagH3czCCQ/YPci0
	 HG+Mo0tyc0LceMThzoIxAMFrUtqPGaqco+Ib3H9p62gr7xIB7Ulaj1lA+Aa3Js9QfEmuF
	 Qf1AfbL8iQFGRJbMNWjozmK3l+kZL8s+x7WSki7ay1TBU/AlKGDPGlzKEFMDCQi2J7REp
	 FuRxd4cvExI4J/2osNb3OI6v56BBVcy391AkcgxCENrM5vzaovfnQa9uPK5rWWa/vvZk3
	 FDQ0q9BqQSkcPTLbT5sQYSvap039xxEhieOZdxSZib/VjwbPwz15iyNMEBJ4zH4c3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5YndwwA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6815D606A33C
	for <ocfs2-devel@lists.linux.dev>; Tue, 22 Dec 2026 10:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5YndwwA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F561F000D9;
	Tue, 22 Dec 2026 10:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935421;
	bh=/nhg6HoRxNmtQqbzgPLu4OuiVH4Lg4b628aIrDGBW3o=;
	h=From:To:Cc:Subject:Date;
	b=C5YndwwAVeRyW4EQC+odltlbfL4KooDaJhzlg8RHvc3vaGZrvgVpW1OIqaGJjn4AI
	 FqoibkIhbPLjlNaxs6ZERxG6LODHX6CzqTDM4wxnqqet2/wam6tiYFuQIPvrcj4Go2
	 5oSvjpvlfbGEco+Ij4sdnRYwrXXqXzHkdrOoD8o4SEVT5ByYPnWmIQ3zWmIjz+11tP
	 5qeSof8/dA5RespKTkOFzJKvzUvOS3jrCB//vbDxQ32tQaVXBvxoR2P3tbrjOTHGtX
	 QmeifrTM6c8bSOFpKt2mOiTdD8hdBdeplbNbxmrwHGtbUHMnFkfPI9F0Lwjc0yp4Qb
	 nkMRnqgLqKfuQ==
From: Sasha Levin <sashal@kernel.org>
To: Joseph Qi <joseph.qi@linux.alibaba.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH] ocfs2/dlm: do not grant a new lock twice when its master dies
Date: Tue, 22 Dec 2026 05:30:19 -0500
Message-ID: <20261222103019.2405322-1-sashal@kernel.org>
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

When the master of an o2dlm lock resource dies right after granting a
new lock to another node, that node can get two ASTs for one dlmlock()
call. ocfs2_dlmfs then hits the BUG in user_ast() and ocfs2 can hit the
BUG() in ocfs2_locking_ast(), so the surviving node oopses as well.

The master queues the AST of a lock it grants at once before it sends
the CREATE reply, and the two are sent by different threads, so the AST
can arrive first. If the master then dies before the reply goes out,
dlm_proxy_ast_handler() has already moved the lock to the granted list
and runs the AST, but dlmlock_remote() sees the request fail, takes the
lock off the granted list and dlmlock() retries, so the new master can
grant it again. If recovery scans the lock before dlmlock_remote() gets
to it, it hits the BUG_ON() in dlm_move_lockres_to_recovery_list()
instead.

Treat such a lock as granted: recovery keeps it on the granted list, and
dlmlock_remote() keeps it when the reply was lost or recovery kept it.

 (dlm-d8,388,0):user_ast:132 ERROR: Lockres h0_17, requested ivmode. flags 0x1
 kernel BUG at fs/ocfs2/dlmfs/userdlm.c:132!
 RIP: 0010:user_ast+0x4fb/0x500
 Call Trace:
  dlm_do_local_ast+0x2dc/0x440
  dlm_thread+0x2ec1/0x3910
  kthread+0x31b/0x3f0

Found while reviewing a fix for a report from slockdep.

Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on mm-nonmm-unstable plus the dlm_reset_mleres_owner() lock order fix;
needs neither it nor the pending dlmmaster.c pair, and applies to mainline.

 fs/ocfs2/dlm/dlmlock.c     | 20 +++++++++++++++++---
 fs/ocfs2/dlm/dlmrecovery.c |  3 +++
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/dlm/dlmlock.c b/fs/ocfs2/dlm/dlmlock.c
index 660237c0d7cde..9e06b12a12235 100644
--- a/fs/ocfs2/dlm/dlmlock.c
+++ b/fs/ocfs2/dlm/dlmlock.c
@@ -42,7 +42,8 @@ static u64 dlm_next_cookie = 1;
 
 static enum dlm_status dlm_send_remote_lock_request(struct dlm_ctxt *dlm,
 					       struct dlm_lock_resource *res,
-					       struct dlm_lock *lock, int flags);
+					       struct dlm_lock *lock, int flags,
+					       bool *reply_lost);
 static void dlm_init_lock(struct dlm_lock *newlock, int type,
 			  u8 node, u64 cookie);
 static void dlm_lock_release(struct kref *kref);
@@ -204,6 +205,7 @@ static enum dlm_status dlmlock_remote(struct dlm_ctxt *dlm,
 {
 	enum dlm_status status = DLM_DENIED;
 	int lockres_changed = 1;
+	bool reply_lost = false;
 
 	mlog(0, "type=%d, lockres %.*s, flags = 0x%x\n",
 	     lock->ml.type, res->lockname.len,
@@ -229,10 +231,19 @@ static enum dlm_status dlmlock_remote(struct dlm_ctxt *dlm,
 
 	/* spec seems to say that you will get DLM_NORMAL when the lock
 	 * has been queued, meaning we need to wait for a reply here. */
-	status = dlm_send_remote_lock_request(dlm, res, lock, flags);
+	status = dlm_send_remote_lock_request(dlm, res, lock, flags,
+					      &reply_lost);
 
 	spin_lock(&res->spinlock);
 	res->state &= ~DLM_LOCK_RES_IN_PROGRESS;
+	/*
+	 * The proxy AST can grant the lock before the reply comes.  Keep
+	 * that grant if the reply was then lost, or if recovery already
+	 * kept the lock as granted and cleared lock_pending.
+	 */
+	if ((reply_lost || !lock->lock_pending) &&
+	    dlm_lock_on_list(&res->granted, lock))
+		status = DLM_NORMAL;
 	lock->lock_pending = 0;
 	if (status != DLM_NORMAL) {
 		if (status == DLM_RECOVERING &&
@@ -286,7 +297,8 @@ static enum dlm_status dlmlock_remote(struct dlm_ctxt *dlm,
  */
 static enum dlm_status dlm_send_remote_lock_request(struct dlm_ctxt *dlm,
 					       struct dlm_lock_resource *res,
-					       struct dlm_lock *lock, int flags)
+					       struct dlm_lock *lock, int flags,
+					       bool *reply_lost)
 {
 	struct dlm_create_lock create;
 	int tmpret, status = 0;
@@ -320,6 +332,8 @@ static enum dlm_status dlm_send_remote_lock_request(struct dlm_ctxt *dlm,
 			ret = DLM_RECOVERING;
 		else
 			ret = dlm_err_to_dlm_status(tmpret);
+		/* the only error after which the master may have granted it */
+		*reply_lost = tmpret == -EHOSTDOWN;
 	}
 
 	return ret;
diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
index 7d519e31fcf17..63a9dd2082dea 100644
--- a/fs/ocfs2/dlm/dlmrecovery.c
+++ b/fs/ocfs2/dlm/dlmrecovery.c
@@ -2081,6 +2081,9 @@ void dlm_move_lockres_to_recovery_list(struct dlm_ctxt *dlm,
 				     res->lockname.len, res->lockname.name);
 				dlm_revert_pending_convert(res, lock);
 				lock->convert_pending = 0;
+			} else if (lock->lock_pending &&
+				   i == DLM_GRANTED_LIST) {
+				lock->lock_pending = 0;
 			} else if (lock->lock_pending) {
 				/* remove pending lock requests completely */
 				BUG_ON(i != DLM_BLOCKED_LIST);
-- 
2.53.0

