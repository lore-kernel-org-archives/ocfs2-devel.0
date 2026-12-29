Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548655;
	b=jk630akyE1gCCUchfc2CqdSDESP3YlRxVYMlwqAicY0YHhv2LX1c9m3MeYU0tJ87SP6c
	 1rK2AkPowtbYJcJyaSC6bVDHepqk9FKhe/03rIdBPxlTtiP1FY/BP4dC0CTx01XbbgjEz
	 oFRiNCHMw/YS1xiOvvO+EJSLHcvYeWu3xC0LgWS989RM6UdBk7/Em1H7Fdwl6WJ8yZmwL
	 UMoKM2Bjfa3t9WVOAX14VK0ixTDyYB/LXQnSxkuMTNBcvmjq3cpxPbFf5W/xSCkiyq6lg
	 ygtBjWVC/rpwQcEaiMdAaiNQIcExmcqZnPclH5FT3wFFT8IL53QxwDiGvCAFL5eX16A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D7i57Zgs5a0aCYV5ggbg/nJi08W8qRA1nY75xNPhOvo=;
	b=iT8NSp4vW0bLTsKqRz3qXFeRC0a1+RHHJ53sAlYBXHavbKmWmHqtpU8h/RHtalAIDK8w
	 oIG90lV2IjyLCTwX/IoVX4D+tA/Ao/q86349twwyqWCCkifNPmYXV6aHdn23szIwpo1HB
	 xD91c0LrrptBcVhxiIKDBRknzDsnZvXvCf7LWiXQZz6b+IcXq0AZX9Fv/rWknPH0hVJ6K
	 jCiYbVOENQUMYlsyTV+RSUY2Zl3tkwj6Sa/TAQ+VKmWA4neKEpdIKkCsJHzVu0rFOJ/0O
	 YpBil+76cBFAliyjOEullZFvVoGCE7K8+8jD5OElvCmNPCOQgR0BcyQ4WiqI9mAWBQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYRlvy3h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDB2606A31F;
	Tue, 29 Dec 2026 12:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYRlvy3h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548654;
	b=Mkn8kykM3AlifwZi2ubIFerfD1qcvED7g/b13PKldri8iLKuYryuXWuKd8UQoX1l9dtD
	 BqRnu+NkxoN+22QgM3739VRrqrYS7xjjLwICC2kwNHzFTk2zWERlsYJ2BdY8wbQ/CjQd4
	 2zIVVSYPLdz/OBtshFzCrV/J07jWPMHNbTMColJOHgy0Wih6Zjy9Gc1PD+v2mt8MSITY7
	 bl5QNhnNzfvwc9EZsolWeqvT6X/z+1cQoSc1gL7c3kBOGMtJpKVDqDamtR6BgnZ4Em1ck
	 E4KwyV5UqJLcKbagxGX0NqIPA3rHkm1rXPh1Ep4J/vTvSVCmz4MISiiPpET7w8IHXHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D7i57Zgs5a0aCYV5ggbg/nJi08W8qRA1nY75xNPhOvo=;
	b=WOon3QMx3C0C55BemI3PWHJeyUzkMsS1dWjNDlRIBdKwumlARU4XiBh6YhswWfSw1xI2
	 IM2htE+3y2/KrMfbdt4dvKkc3UC/pnfteXuFAYpMCv6aBm6P3jrpKSkf6vCq5wKHZ6Bhc
	 zfgql6svc/ZJ/DUR2a2+v86OcarLCx7fPM3QVDMcZ2qFDWr55fTnkCsKi/KFALlgD3Z2j
	 eRbSiEhcVdxatTzN7gFR0X2oStnIVllFWdF3JgfkboZVVGxPR5gT3pMFN72NCYNytBFO3
	 TNfvWSJ3hmexgj/VcSEnEJy5Yy6DwBqv65oDLLCjm3zDlg6v4Zh50Gguf35ZZrhbOLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 53ED61F000DA;
	Tue, 29 Dec 2026 12:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548654;
	bh=D7i57Zgs5a0aCYV5ggbg/nJi08W8qRA1nY75xNPhOvo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oYRlvy3hF65oHi8ZhtcWzReAY7xWp9oa43llxJUpg/lDD36F7f+4a5RCz38lzct0K
	 277qXbZuddarKQWaZTGXa1wnR/YlS43N0B8Zb+E8saA9lvzcbK47U9RG0GWcTWS9bd
	 geiOQMDpCopB0K5PXK9KJlGD0zFx10LzntG1qVD3zLfGq8fm8+jTxg3qGc6CS5JD+K
	 2/YOelusfrYThdUteGhaUHcBt35L15366UWLujR6a9ZzWfmP6qZeAdf27iTuEzl71V
	 NdYBOxklkPtqwCY7mnKsa8jdODHO+f1eZPQ6T4zrAl5l/NgTV8xu/0bX1REE3IJ+8C
	 4eWzqnumWtthg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D787C58663;
	Tue, 29 Dec 2026 12:50:53 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:50:42 +0200
Subject: [PATCH] ocfs2: validate group descriptors read by the move extents
 ioctl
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
Message-Id: <20261229-p-31-v1-1-2b53900cc62e@akamai.com>
X-B4-Tracking: v=1; b=H4sIAKGsM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdY0PdtDSTFDPLxETL1FRzJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAPHh6pdoAAAA
X-Change-ID: 20261228-p-31-ff4d69aa9ee7
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
 Joseph Qi <joseph.qi@linux.alibaba.com>, Heming Zhao <heming.zhao@suse.com>, 
 Tristan Ye <tristan.ye@oracle.com>
Cc: ocfs2-devel@lists.linux.dev, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548641; l=3136;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=Ov848r1CyqJEC6bgRmD6A1Z7az4N9qiSx1GtVvSOHbQ=;
 b=pmR2yFQydQjGBJuDbQGkxWdzqn5J7C4KaGnAsg91SSctciW/JfHxBwjELHqkKaGgqQf6YdYdL
 sdFsFBeZlqTAqqM/Z7Yte0OGWYc7x0rqOqT3zBBHB+25nkJIqFiOQWG
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

ocfs2_find_victim_alloc_group(), used by the goal-directed
OCFS2_IOC_MOVE_EXT path, reads each global bitmap group descriptor
with ocfs2_read_blocks_sync(). That bypasses
ocfs2_validate_group_descriptor(), including the bitmap size check in
ocfs2_validate_gd_parent().

The descriptor's bg_bits then bounds the bitmap walk in
ocfs2_probe_alloc_group() and the bit updates and
ocfs2_find_max_contig_free_bits() walk in
ocfs2_block_group_set_bits(). A crafted descriptor claiming more bits
than fit in its block makes them read and write past the end of the
descriptor block.

Read the descriptors with ocfs2_read_group_descriptor() against the
allocator inode, like the other users of the cluster bitmap.

Found with an AI-assisted code review.

Fixes: 1c06b9126130 ("Ocfs2/move_extents: find the victim alloc group, where the given #blk fits.")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
Tested on a KASAN kernel in QEMU with the crafted image (local mount, no cluster stack); not tested on real hardware.
---
 fs/ocfs2/move_extents.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
index 93b45531bf7d..62d9e592d786 100644
--- a/fs/ocfs2/move_extents.c
+++ b/fs/ocfs2/move_extents.c
@@ -375,6 +375,7 @@ static int ocfs2_find_victim_alloc_group(struct inode *inode,
 	char namebuf[40];
 
 	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
+	struct inode *alloc_inode = NULL;
 	struct buffer_head *ac_bh = NULL, *gd_bh = NULL;
 	struct ocfs2_chain_list *cl;
 	struct ocfs2_chain_rec *rec;
@@ -395,6 +396,12 @@ static int ocfs2_find_victim_alloc_group(struct inode *inode,
 		goto out;
 	}
 
+	alloc_inode = ocfs2_get_system_file_inode(osb, type, slot);
+	if (!alloc_inode) {
+		ret = -EIO;
+		goto out;
+	}
+
 	ac_dinode = (struct ocfs2_dinode *)ac_bh->b_data;
 	cl = &(ac_dinode->id2.i_chain);
 	rec = &(cl->cl_recs[0]);
@@ -431,7 +438,13 @@ static int ocfs2_find_victim_alloc_group(struct inode *inode,
 				gd_bh = NULL;
 			}
 
-			ret = ocfs2_read_blocks_sync(osb, blkno, 1, &gd_bh);
+			/*
+			 * The descriptor's bg_bits bounds the bitmap probe and
+			 * the bit updates done by the caller, so it must go
+			 * through the group descriptor validator.
+			 */
+			ret = ocfs2_read_group_descriptor(alloc_inode, ac_dinode,
+							  blkno, &gd_bh);
 			if (ret) {
 				mlog_errno(ret);
 				goto out;
@@ -458,6 +471,7 @@ static int ocfs2_find_victim_alloc_group(struct inode *inode,
 	ret = -EINVAL;
 out:
 	brelse(ac_bh);
+	iput(alloc_inode);
 
 	/*
 	 * caller has to release the gd_bh properly.

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-31-ff4d69aa9ee7

Best regards,
--  
Shahak Morag <smorag@akamai.com>


