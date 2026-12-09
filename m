Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836338;
	b=KUhTe5atEu3nBk3zQBub79OoEPi1wbKnzO99YuBpdmjI7kpgvckvsWCvfL4OBKKY8tup
	 SP3hWXWwW3DN6vcXejUG2YdCDR9QzXP0goxY5qgYkizBeaB2O3fGJ+W0H1KJc9qmcoBS6
	 /z5r3ZufiLWIgXOPs6L0ZrgAVD8k2h8MvAjz7BgM0jTQ1BveOAN3RtoTqBmxFjXkj3Pkq
	 iDM5RyIfNH5WxQhR5y7L63OoBExLXXNWP2YkYPWwvOdP4PIEsGMF3qb1QE+5TvOYCgDrK
	 CYCUl6OBFUZSU1jcRfPLly4HQiVVYsYBuaq4zgZYBjRDaEbywat2MbZVD6nTiKm6ZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836338;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VHNHE8NkwOqxwfwZnVt2g3eL7IlZy8PjERsBk0o5aFU=;
	b=vKJrSVeZMLUulzHpKIZShqsyMMdkKpZyS5YJwS8Sc5St42orebZ5VhTA3oY9MmNw1IfT
	 T76RzApA5TFJ1mXWOp4olC6rSYRHkV6IWQjEnqubzQ/FQTOBbh4e4+JVE+4rUbqz1jxFb
	 5Bj2c8LgZbkSnCE01HudVM2wA+mo/9xkqBv4eP8cyS4FygPaNoJ4dG5SQDPOSWqQgSfeH
	 iM8peVDuCQ29rhE/+DQUvQEz2Q86929ol/ohckUll5i7dxx7MY4m+XFnIXJRAdUlcKB5V
	 tRYFu39LhCfut+KXtxr/vm/zLPfTKiGxMu/HXF2S8CZkWl7IlA77mvdv/mDEw511YVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=DzDyKv8w;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AE0606A330
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 17:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AE0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=DzDyKv8w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796836325; x=1797095525;
	bh=VHNHE8NkwOqxwfwZnVt2g3eL7IlZy8PjERsBk0o5aFU=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DzDyKv8wEXoUygVzXK1dmvv/rbZ7UWhszCp11eS0SZfRY3ibSumbRjjR404gcy40D
	 7dxrFsDs/aOZ42F9t3tqU+y51BcEVsTbM97PwbawT54Pb9Ua5une9rd+79NSp7ztBG
	 Smwn7sQMaGVkHLNCl3Y2gtvpz9blIl/+CtjbvY4E/hOKhbuFSpWx90bBQsR0Rqf38S
	 xQIlqS0KU0jUH0MpV51PXEWxgW/nARPajISOyNMIRyVxDs9jUeIF9GNo0OO/tvSH2b
	 9JRxhfp8y1jINzzyecbubOsVXwqBQ4ni4cEE8LpxY9fX2lwXztNkw82vpy2Jp+XGDi
	 shseqAByeapqA==
X-Pm-Submission-Id: 4jl2Sc5yTFz2ScNK
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH] ocfs2/cluster: clear a removed region's bit in the failed region bitmap
Date: Wed,  9 Dec 2026 18:11:59 +0100
Message-ID: <20261209171146.3492957-1-nico.schmidt@pegaprox.com>
X-Mailer: git-send-email 2.43.0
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

In global heartbeat mode o2hb_write_timeout() fences the node once the
failed regions reach half of the quorum regions.  A region that times
out gets its bit set in o2hb_failed_region_bitmap, and the bit is
cleared again only when that region arms its write timeout after a
successful heartbeat.

o2hb_heartbeat_group_drop_item() clears the bit of a removed region in
the region, live and quorum bitmaps, but not in the failed bitmap.  So
when the admin removes a region whose device has failed, its failed bit
stays behind: the node counts one failed region more than it runs, and
the next timeout of any remaining region can fence the node although a
majority of its regions is alive.  With four regions, one failed and
then removed, the node runs three regions with failed = 1; one more
timeout gives failed = 2 against quorum = 3, and it fences.  The stale
bit also applies to the next region that gets the same region number,
until that region arms its write timeout.

Reproduced on v7.4-rc5 with two QEMU nodes, four global heartbeat
regions and a mounted volume: after the device of one region failed
(SCSI device state "offline") and that region timed out and was removed
the way o2cb does it, /sys/kernel/debug/o2hb/failed_regions still listed
its number with three quorum regions left, and the timeout of a second
region fenced the node.  With this change failed_regions was empty after
the removal and the second timeout left failed = 1 of 3, without a
fence.

Clear the bit together with the others when the region is dropped, as
commit ffee223a9af4 ("ocfs2/cluster: Remove dropped region from o2hb
quorum region bitmap") did for the quorum bitmap.  The analysis, the
reproduction and this patch were prepared with the help of an AI coding
assistant (Claude Code).

Fixes: b1c5ebfbe398 ("ocfs2/cluster: Maintain bitmap of failed regions")
Cc: stable@vger.kernel.org
Signed-off-by: Nico Schmidt <nico.schmidt@pegaprox.com>
---
Tested on v7.4-rc5 in two QEMU guests with four global heartbeat regions
and a mounted volume, fence_method=panic on the node under test: one
region's device set to the SCSI "offline" state, its write timeout
waited for, the region removed with "o2cb remove-heartbeat" plus
"o2cb.init online" on both nodes, then a second region's device set
offline. Without the patch failed_regions kept the removed region's
number (quorum 0 1 2, failed 3) and the second timeout panicked the
node; with it failed_regions was empty after the removal and the second
timeout left only region 2 in failed_regions, without a fence. Not
tested: a new region reusing the number of a removed failed region, real
multipath or SAN, stable trees (the patch applies to v5.10 through
v7.3).

The test was set up and run with Claude Code (an AI coding assistant,
model Claude Opus 5.5), which also wrote the changelog.

Best regards,
Nico

 fs/ocfs2/cluster/heartbeat.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ocfs2/cluster/heartbeat.c b/fs/ocfs2/cluster/heartbeat.c
index 7a18e71b5..77e3dec06 100644
--- a/fs/ocfs2/cluster/heartbeat.c
+++ b/fs/ocfs2/cluster/heartbeat.c
@@ -2262,6 +2262,7 @@ static void o2hb_heartbeat_group_drop_item(struct config_group *group,
 		if (test_bit(reg->hr_region_num, o2hb_quorum_region_bitmap))
 			quorum_region = 1;
 		clear_bit(reg->hr_region_num, o2hb_quorum_region_bitmap);
+		clear_bit(reg->hr_region_num, o2hb_failed_region_bitmap);
 		spin_unlock(&o2hb_live_lock);
 		printk(KERN_NOTICE "o2hb: Heartbeat %s on region %s (%pg)\n",
 		       ((atomic_read(&reg->hr_steady_iterations) == 0) ?
-- 
2.43.0

