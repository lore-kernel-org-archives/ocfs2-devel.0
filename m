Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796082981;
	b=WoJYbBmee8sextt7wrEkMkFpzyIDs5GXaKCirc5zJdVpCQuBfL4j8ODTKa7qupHnCawq
	 fBHEg+MUIdqwDtXGofYGrR9ZSzXPaa02tTmhNu4p7pkkJvZWVF1zFs0bmNhmLiZfEqc8A
	 HOcSNXC/7Q2xGl2pE32ucCF1iwQPGXClbd7ga8pytcSbdCdA6SlqnSnOv2+g+YPYwEDpi
	 ux+r31yLL1UAvWfueVkoM9x064/Lte9YSP5nCK2koOvHbWM6WfNdzNDr0LAMRldp+wg0D
	 FWp7i+tHPaDmHP+c1H0HogmVuQSDIQZiyIiAMg/+voGXnIYZwYsVOR13QBCFD0LrT5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082981;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+JrIhXvbJAakW9y8qUnHGl1+YcU2RMdFNNzvpaDebTI=;
	b=0YyGyjVfEA1eVD3xdDFP52pObUrr/1E1rMGF7zD+zv+JEQx1iv0YNd0osLhYMRIpy+4e
	 de42GFlwvEwaidRBT+IBxDe+0fBkd5wMVhiyNOE78N/hsPz8x5mMgJFOWzvzdDByMbIK9
	 Ynxzseho1vIgzQ+8Tj0MjD8a5N4XNEeeAa0X4c0Dr+5fhluLv+OVIjEKVkvOk++TSkRkR
	 xDaUSt/CNMzJUAnLfzz28PCBZU0mrmf9HaIU78BdYE/FrLtXsBYTojK72ESlhQy6BVIEb
	 FzQGXr8PIr0A/3IEchSN3hRlHAkmm94guwgCt4jil1os/CLFRAOwpaqSHr9Xri0nOFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSRZ4kJi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310E2606A31A;
	Mon, 30 Nov 2026 23:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSRZ4kJi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796082981;
	b=GsEeBflar1xXY9NaJYTJxa4zeiXCyGp5EZXWgKlA27fWyVvnY6GTk2aPV9hSJ6Ho049/
	 HgfHgMaYrNiBFWFlYO4x2ZT7rCzxfAjw9hN5vSKB6q4oV2r0ewMg3qlzt8jBmOvcrvaLQ
	 z/FYo8wxTaeL1hj/8urC4jvVSziWGj2kPfHKHCP+udz3mjg06cFxpvhpZIKqjc9HpbBjW
	 AJMU0GBQdPhjrShXfktCHVk7+UMqoBHnHMbAjgWEu8Bm9XfqgPcvILyNaKAEjbbtpZ5qq
	 1/9i1jWRwdKyWTRqt7ifYlxBzZ1uUmwq8+pWB2tm9TGQC1MAG/Bw8EjKXemiPISg6Jw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796082981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+JrIhXvbJAakW9y8qUnHGl1+YcU2RMdFNNzvpaDebTI=;
	b=YfYDsPEMu68qnzB9d+9u+EB9JHN1zzsioNXyfO6MQyCyWD4d8iDhRGSLAv/RRWiPuLD9
	 GrOPFjPqgHEpKns8kdRlbjNS7sXB60tfl4w1qriNUxwmBdXQf//P8L8QKj1Q4kUmTVVC3
	 v94D1O7okLw7A9HWBBuyn4VXaY/NbEXwHI2ua056KZ5o402A4DX/TFlDAr/qru8caGXk2
	 /wFf67TI9aFn3JGaTov2WIJAT0k0+F4WHUNrPJbawneWXVt4lUpH+YYk9eNNzmcFEhgl9
	 1pWH46MxYCQUDiPATanXc/lZU2cUI0owEKNZ9hMAsznBqaxoJspt87CcriW6PNP7TFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 555A71F00896;
	Mon, 30 Nov 2026 23:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796082981;
	bh=+JrIhXvbJAakW9y8qUnHGl1+YcU2RMdFNNzvpaDebTI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YSRZ4kJiuB4iusIVm9Bsq+URMPgkymVOu4SJeMVufKjx8wLS6HL6YYqnoRE4DIMb3
	 NzpLTVUdB9zAxWV/3zwpw/uQcdvLVccNmgdxpM3yq43SHdxmz+qGQob700oXPJufho
	 6b1lXiHoecYB4Vujfw4AA8cs7Yv3uMJmZL8xQT4aDvlixPh4SZ8sADRUjIfQ9ZputB
	 wv6eermMuqu838pdoUqLlz5M/cuUcqsdQsUMQVXBPuInhiiQl/V91x8cVzTr0AsT+6
	 Gy54Y/hKdtY+Yz/hHj5M8+KD+ovqDxTnwcEAMR/5yeIXU7Exr6bQtC7DaQTKUkQPgX
	 qLzugm5/tBWZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB8FB4EB17;
	Mon, 30 Nov 2026 23:56:19 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 17:56:19 -0600
Subject: [PATCH] ocfs2: don't free a NULL chunk in
 ocfs2_local_quota_add_chunk()
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-kbug-l1059-ocfs2-quota-v1-1-ea88bd28639b@gmail.com>
X-B4-Tracking: v=1; b=H4sIACINDmsC/yXMwQ6CMAyA4VchPdukK0Kir2I8sFmgaJiuzJgQ3
 t0px+/w/yuYJBWDc7VCkreaxrnAHSoIYzcPgnorBiZunasJ7z4P+HDUnDCG3hhfOS4d+iNxaEU
 8E0GJn0l6/fzHl+tuy36SsPxusG1fOOryIXoAAAA=
X-Change-ID: 20261130-kbug-l1059-ocfs2-quota-b402c6eeb200
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
 Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Heming Zhao <heming.zhao@suse.com>, Jan Kara <jack@suse.cz>, 
 ocfs2-devel@lists.linux.dev, stable@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796082979; l=3251;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=hU7L1nno1ezhxTiJY0rqbyPrOi0DXh7w/cCBz0dL5eY=;
 b=3zZ504Tjx8I31dIsY3mA4ysjIC9ZmPdyhCiCgGelB2T/JVWJGqPc68ulToPGfNSkz9T2bQIxi
 au3w+MsKY8cDm/If1AbzWkElXVWNCagiz+MuCtapUiWXDaZ1Zifkh9o
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

ocfs2_local_quota_add_chunk() allocates the in-memory chunk only after
the local quota file has been extended. If ocfs2_extend_no_holes() or
ocfs2_simple_size_update() fails, for example with -ENOSPC on a full
filesystem, or if kmem_cache_alloc() fails, the function jumps to the
out label with chunk still NULL. The out label then calls
kmem_cache_free(ocfs2_qf_chunk_cachep, NULL).

Unlike kfree(), kmem_cache_free() does not accept NULL. It calls
virt_to_slab() on the pointer and reads the struct page derived from
address 0. This can oops, or warn about freeing an object that is not
from a slab page.

Allocate the chunk before the file is extended and return right away if
the allocation fails. Every jump to the out label then has a valid
chunk to free. A failed allocation also no longer leaves the local
quota file grown by two unused blocks.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: 9e33d69f553a ("ocfs2: Implementation of local and global quota file handling")
Cc: stable@vger.kernel.org
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
An alternative was to keep the allocation where it was and guard the free
with "if (chunk)". Allocating first also stops a failed allocation from
leaving the local quota file two blocks larger.

Two related issues on this error path predate the patch and are left out of
it. If ocfs2_simple_size_update() or the chunk initialisation fails, the
extended local quota file is not shrunk back. Also, ocfs2_acquire_dquot()
does not undo the dq_use_count it has already committed when
ocfs2_create_local_dquot() fails. Happy to send separate patches if wanted.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/ocfs2/quota_local.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/ocfs2/quota_local.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/ocfs2/quota_local.c b/fs/ocfs2/quota_local.c
index 8be76fa784ac..5a241d465f46 100644
--- a/fs/ocfs2/quota_local.c
+++ b/fs/ocfs2/quota_local.c
@@ -1003,6 +1003,13 @@ static struct ocfs2_quota_chunk *ocfs2_local_quota_add_chunk(
 	struct buffer_head *bh = NULL, *dbh = NULL;
 	u64 p_blkno;
 
+	chunk = kmem_cache_alloc(ocfs2_qf_chunk_cachep, GFP_NOFS);
+	if (!chunk) {
+		status = -ENOMEM;
+		mlog_errno(status);
+		return ERR_PTR(status);
+	}
+
 	/* We are protected by dqio_sem so no locking needed */
 	status = ocfs2_extend_no_holes(lqinode, NULL,
 				       i_size_read(lqinode) + 2 * sb->s_blocksize,
@@ -1018,12 +1025,6 @@ static struct ocfs2_quota_chunk *ocfs2_local_quota_add_chunk(
 		goto out;
 	}
 
-	chunk = kmem_cache_alloc(ocfs2_qf_chunk_cachep, GFP_NOFS);
-	if (!chunk) {
-		status = -ENOMEM;
-		mlog_errno(status);
-		goto out;
-	}
 	/* Local quota info and two new blocks we initialize */
 	handle = ocfs2_start_trans(OCFS2_SB(sb),
 			OCFS2_LOCAL_QINFO_WRITE_CREDITS +

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261130-kbug-l1059-ocfs2-quota-b402c6eeb200

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


