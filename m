Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724252;
	b=xY/a+Kk0Vn3E1al8VnO62OL69A0un2NzPbuAUOgK09CdmNWZ2pN3K0Eoi2PVA49E3z1t
	 yRlY0rn6n2RAUR89M3+dtuDMvzMAbnO6MJPqhFVsRA7Xa71//b7lTG2oci0Bnl0Rk38BJ
	 PS6+RZH+s5TknpUXLP7+b2zInr6iYyk0ELIVuwmG79WlZ43kLdv4Gz58tX9EGbH8y/R7g
	 ipcOOi9stszN4m7AUhIbzx7lOENGrl6HedP+uGBb6KtKo6tL5rDU5B8bvatnj4sNZ3AAq
	 hfCYl8UH7zBlKmxW5bH5e1oV2z2447GquglyAhLZQ/SQKfCnXzQN8VNdykGeDwERtVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hwaPxQKYOq8Xx4fIlnBd3O7j9dDKujO35iFObLnaeR4=;
	b=2ZvMUbL0Q/Sxmv4FQ5LhNtxiTRj1U5TTZa5KAtYNMEQ32/tJg5Xi3FGBeHGN/S04E4WX
	 7mddyfcW7L4pYPzZ1CYdZFRJxEU3ISsv7sOC30anFuZ+kRZ0DPqmlVLAnXETMb5/pimDq
	 DqW6vm+63mcL3NQDZwgenyXO9NkMyGaYk1C+awS2buECNNuFDbPi3eBID6/Zy4coGWLm/
	 f2t40XoguvkyyFXUz+0jrO1XxUSCg/TpFT1My3bM5aJYC/2bKsB8VM/VnHBrb+Fnm4TDy
	 qXuapp7juSiWJdSkghfWgHEj49YLQQAyOgzDpSNfHt8ps8NPPd01AzCH71Mp3JYd5ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LrRKmGF/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8652606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 23:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrRKmGF/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D139C1F000D9;
	Sat, 19 Dec 2026 23:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724251;
	bh=hwaPxQKYOq8Xx4fIlnBd3O7j9dDKujO35iFObLnaeR4=;
	h=From:To:Cc:Subject:Date;
	b=LrRKmGF/oEcys+fdzHtGS91SDVC9K6xyYviCfCZqJjQ2eQjTMWdgpnVVzEumEgRRT
	 ms6sKwXgl+dBw62Ey/SJF4ymtyK85nj4Z/Hb3/5XVPpNE+9IFpiRVUVI707DE4W1C8
	 nPFB8EeL0LxPn4Za2+JaIBSYG483iek3SnQ12OfnDAixdTPw5deRV/z+VQk56A5FJE
	 8UZ6m0RXA48sDjU7ieXAvcXHkEHQKR73+jUXEQpovm5oh/Cvp0EHLWy+3ZO1zyKhoY
	 bilISqJOHiJ/+2+USBT4mOniVhax4WoGwq6SpCzd2oDfm0VEuoJH9rKSEefutogxyq
	 her91p0V5VteA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH] ocfs2/dlm: fix lock order inversion in dlm_reset_mleres_owner()
Date: Sat, 19 Dec 2026 18:50:49 -0500
Message-ID: <20261219235049.3714362-1-sashal@kernel.org>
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

dlm_clean_master_list() calls dlm_reset_mleres_owner() with
dlm->master_lock held, and the __dlm_lookup_lockres() there takes
res->spinlock to test DLM_LOCK_RES_DROPPING_REF. The documented order,
which dlm_master_request_handler() follows, is res->spinlock before
dlm->master_lock. When a node dies during a lockres migration, lockdep on
a node that holds the lockres can report a circular dependency, and then
turns itself off:

  WARNING: possible circular locking dependency detected
  o2hb-hb8/377 is trying to acquire lock:
  (&res->spinlock){+.+.}-{3:3}, at: __dlm_lookup_lockres+0xb7/0x150
  but task is already holding lock:
  (&dlm->master_lock){+.+.}-{3:3}, at: dlm_clean_master_list+0x10a/0xbf0

Look the lockres up with __dlm_lookup_lockres_full(), which takes no
lockres lock, and test DLM_LOCK_RES_DROPPING_REF after dropping
dlm->master_lock. As before, a lockres with that flag set counts as not
found and the walk goes on. Update the comment in
dlm_clean_master_list(), which said that the walk restarts whenever a
lockres is found.

Found with slockdep.

Fixes: ba2bf2185121 ("ocfs2_dlm: fix cluster-wide refcounting of lock resources")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ocfs2/dlm/dlmmaster.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
index ea48c013f7fbb..fee44769a9662 100644
--- a/fs/ocfs2/dlm/dlmmaster.c
+++ b/fs/ocfs2/dlm/dlmmaster.c
@@ -3303,13 +3303,20 @@ static struct dlm_lock_resource *dlm_reset_mleres_owner(struct dlm_ctxt *dlm,
 	struct dlm_lock_resource *res;
 
 	/* Find the lockres associated to the mle and set its owner to UNK */
-	res = __dlm_lookup_lockres(dlm, mle->mname, mle->mnamelen,
-				   mle->mnamehash);
+	res = __dlm_lookup_lockres_full(dlm, mle->mname, mle->mnamelen,
+					mle->mnamehash);
 	if (res) {
 		spin_unlock(&dlm->master_lock);
 
-		/* move lockres onto recovery list */
 		spin_lock(&res->spinlock);
+		if (res->state & DLM_LOCK_RES_DROPPING_REF) {
+			spin_unlock(&res->spinlock);
+			dlm_lockres_put(res);
+			spin_lock(&dlm->master_lock);
+			return NULL;
+		}
+
+		/* move lockres onto recovery list */
 		dlm_set_lockres_owner(dlm, res, DLM_LOCK_RES_OWNER_UNKNOWN);
 		dlm_move_lockres_to_recovery_list(dlm, res);
 		spin_unlock(&res->spinlock);
@@ -3436,11 +3443,7 @@ void dlm_clean_master_list(struct dlm_ctxt *dlm, u8 dead_node)
 			     "%u to %u!\n", dlm->name, dead_node, mle->master,
 			     mle->new_master);
 
-			/* If we find a lockres associated with the mle, we've
-			 * hit this rare case that messes up our lock ordering.
-			 * If so, we need to drop the master lock so that we can
-			 * take the lockres lock, meaning that we will have to
-			 * restart from the head of list. */
+			/* if a lockres was reset, the mle has been put */
 			res = dlm_reset_mleres_owner(dlm, mle);
 			if (res)
 				/* restart */
-- 
2.53.0

