Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935423;
	b=NKaXgcVkXFrhxXbejUAegJE0bnNo3enZLURf7W8H61a2lrB+Lamz968For/eg3YS1Oec
	 mXnX2n6RaHlG/S5tg/a9cTSuvAhBr7VC/11ggmR/SBbO/vpyWw6ZrwKGSUuNu/padVK/J
	 0Jv2THmHz1nB7BePZ3lbhqKyKtWsm/ebEcGVZj2NT27XBwpD93mGLbVFKucjKPMk++3pb
	 hCo9TwqbkGEgf3mqfNTaHzwNhZU6Nv0dQgslwVoI3Uj3eANkm5ruODUSa0D02OdZe07IF
	 mbVgXycbg3SJ74f/cIH2OwshY3IpU9Q8jfEgTvQGC1f3gxYC1DPs5Tsx7j2Bj7nWgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FeAYOm9yM08oHKfBchN+4r/qAOFQst5denbmBzpc540=;
	b=at0RQG33ql4OSs+26we1V+06EtL92NhcouS7PVZZp4GrEdci4TnH3zVKTj2qpbp+hgWV
	 aXjNvJBd62VBzSBtlvAq2dlDyTI/0bLBVdjv6mNu5MeJJmm5jkEFVRJibrh33UDbTRywr
	 CuCbYdP7wUZxDLjLHnB3D3Jfl+fb1TpGLIVfAbkVHF0TNF7pGl5JeJzCsr4PHddHXpWOX
	 lnIZgKnIRb2uNo8tTv9Hjw2hqS6RYMclAMPyxu1B0z4r1JpzWybSSssZeXRB74INW5mer
	 xEV24hW+m+gP7DfnTFV6CsmI0uEY8+Cbx3D9xBSR3JvLFu3djZUaPazYstE65MLMnFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9+uFEnW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9A9606A33F
	for <ocfs2-devel@lists.linux.dev>; Tue, 22 Dec 2026 10:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9+uFEnW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7496C1F000D9;
	Tue, 22 Dec 2026 10:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935423;
	bh=FeAYOm9yM08oHKfBchN+4r/qAOFQst5denbmBzpc540=;
	h=From:To:Cc:Subject:Date;
	b=B9+uFEnWkvGhj3OtnoU3BWYZuoH2o7e27sv2hZol4lg0DZ3rqDHJttdj1uoASB2/1
	 JglMj5Ln/4MwwngQxw3DHrGRpkgXwfwljt9U4reLPo2It3wf8F2NkdAgltrbFu+7G5
	 I40JMadhI8mQBo6xf00HDncWwbMd9Ad2YpRXBDJYMVp70vrgwYknDzjiZgyyPovElQ
	 0bhVehTyBlftwoihOBYqDlQBCZXmQj85xJOA55yN/m2XKVKb3KNOk1GetKX4jKSpvm
	 T5xtDFROeumpSPaLxtEIT+ytwqCFZTxZGf0+r+zNGpJYd8k0/yJ/E6Xl7bCWOPovcU
	 DXoHbYDsPSQrg==
From: Sasha Levin <sashal@kernel.org>
To: Joseph Qi <joseph.qi@linux.alibaba.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH] ocfs2/dlm: move the MLE count when a BLOCK MLE becomes a MASTER MLE
Date: Tue, 22 Dec 2026 05:30:21 -0500
Message-ID: <20261222103021.2405353-1-sashal@kernel.org>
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

When a DLM_MLE_BLOCK entry becomes a DLM_MLE_MASTER entry, debugfs
dlm_state keeps counting it under Blocking. After its release Blocking
stays one too high and Mastery one too low, so a domain with no entries
left can show a negative Mastery count. dlm_clean_block_mle() makes
this conversion when the expected master of a name dies while a local
task waits on it, and dlm_restart_lock_mastery() makes it too.

dlm_init_mle() counts an entry in dlm->mle_cur_count[] under its type
and dlm_mle_release() removes it under the type it has then, but
neither conversion moves the count. Move it where the type changes, in
one helper used at both places. The helper leaves an entry that is
already a MASTER entry alone, since the waiter of an entry converted by
dlm_clean_block_mle() can still reach the conversion in
dlm_restart_lock_mastery().

Found while reviewing a fix for a report from slockdep.

Fixes: 2041d8fdcec7 ("ocfs2/dlm: Track number of mles")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
This applies on top of the series "[PATCH 1/2] ocfs2/dlm: do not leave
a BLOCK MLE hashed without its reference" and "[PATCH 2/2] ocfs2/dlm:
do not lose a node death to a quick rejoin" of 2026-12-21, and
addresses the review comment on 1/2 about these counters:
https://lore.kernel.org/all/20261221132041.1884170-1-sashal@kernel.org/

 fs/ocfs2/dlm/dlmmaster.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/ocfs2/dlm/dlmmaster.c b/fs/ocfs2/dlm/dlmmaster.c
index ea2bbe2256d17..80cd1fed4df11 100644
--- a/fs/ocfs2/dlm/dlmmaster.c
+++ b/fs/ocfs2/dlm/dlmmaster.c
@@ -1216,6 +1216,17 @@ static void dlm_mle_reset_votes(struct dlm_ctxt *dlm,
 		set_bit(dlm->node_num, mle->maybe_map);
 }
 
+static void dlm_mle_block_to_master(struct dlm_ctxt *dlm,
+				    struct dlm_master_list_entry *mle)
+{
+	if (mle->type != DLM_MLE_BLOCK)
+		return;
+
+	atomic_dec(&dlm->mle_cur_count[DLM_MLE_BLOCK]);
+	atomic_inc(&dlm->mle_cur_count[DLM_MLE_MASTER]);
+	mle->type = DLM_MLE_MASTER;
+}
+
 static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
 				    struct dlm_lock_resource *res,
 				    struct dlm_master_list_entry *mle,
@@ -1282,7 +1293,7 @@ static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
 						     dlm->name,
 						     res->lockname.len,
 						     res->lockname.name);
-						mle->type = DLM_MLE_MASTER;
+						dlm_mle_block_to_master(dlm, mle);
 						mle->mleres = res;
 					}
 				}
@@ -3383,7 +3394,7 @@ static void dlm_clean_block_mle(struct dlm_ctxt *dlm,
 		 */
 		mlog(0, "node %u was expected master\n", dead_node);
 		if (mle->inuse)
-			mle->type = DLM_MLE_MASTER;
+			dlm_mle_block_to_master(dlm, mle);
 		atomic_set(&mle->woken, 1);
 		spin_unlock(&mle->spinlock);
 		wake_up(&mle->wq);
-- 
2.53.0

