Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697728;
	b=5OGWu4ijFyElYC3Svi7rYscH1hFGAz+6zp8zYlZtgo3M3VCLtlged/quzHW1lWmvCrqh
	 lmtphaeBCBY0Y7sq7yvSDzZ0TCAvuxNUF35SD1FdaP9n6/Kie9JzqvU760vjNcm9uGP2w
	 uZGgyQDJ1kWS8NtRy3WcBPBQNluFJzHHkVibr595NNMGBhYh73Bfg36Qlygr0EE38Il22
	 5OJOaYbRGR+vciI0WA4a7j9A8+Yns0Nq1PMVP3oCq3DIRXDwfuEvrDTra49Esxhf0PGiT
	 ldCSTsxc7ldtJQb9AidCwPxEV08ZXELaHeC8Gqw0ffnhsZfs4aG9OGp4Hk0vc1lO4iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697728;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E4I/DN3sNl1njqQbuIqXc17V7gJK/rkbc0JPmnTwOE0=;
	b=hHTAeYlNGVANs7BlNypYLQG4ngouGGW2cWbjsM4+ovkgw3hJDBFq/ppQJn83WNtU4WHn
	 +vNQKp7d8Snqd2G8drAGl9W46pyGFe+z0Ax3EEppY5jd35NlP6LxaUrahty1tGhzRPK1i
	 4AcDXXctsWtOK7bSeKL3qDI0//Ueh8yRQyCLkwAIP1TVdYqQRoOrpzbxwoVAqa7rw6shn
	 6+8iaIQS/88hhYtr5OPWqgQuVtZc7ky2ttbnx75U8fZ6XVYJgBdaLXS4yfPTrGQViHeW3
	 HX0vOCwfsnvBXQga77rCxbJ+NJFIBhly0LcP68G9ytuK49mR8Wj8Io1MNh6umTInLhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L8Sjoy/b";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5384C606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 02:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8Sjoy/b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796697727;
	b=3FNaRdn3CAXSxVyNIYr5Z0vZTW+5P5dMX7kWgAL/K8RJ8aDVaETHvYchOaVEVhMdy2+P
	 M0POTDN9Qe4qv9Vvm2spBdqs7yoYtVe7hZbDhceWHfqQ2LeIOm3jCXs75iM9BLA+RjWMJ
	 dxwOG/4Qz/+BwMKvl/sGM3HhZ1tmHl3OTVwFp1gwRsyOcvuR+zotrf/P9t47cVN/XEDL+
	 5WQRLxS/UaZdW0lcCYvRvObNDAdqBljN0OWjjjK1ddGHUHIZff1KNkjqKkhBLnL6+YBg3
	 ZZ1cHfoaYDAIyDUFAlAx6MKtUgzwgxhAekpwb95cicb+RlVQ6XnS5f0g9GibbjPZS9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796697727;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E4I/DN3sNl1njqQbuIqXc17V7gJK/rkbc0JPmnTwOE0=;
	b=suZvyBtEk2Ik/zykclzf97Af27MHT1j3WPmkSRWhL7tj31bNaE3Ky39pLfdBw1xcqfWU
	 6x3R37qQ2b6vsdw/kacsnc5QoSpm6WG0aG/ObMs2tBM/bRBbZQcy7xBHNiy6gTJTFHdQc
	 F6HChjZgSc8O6lVey9gM8wk1vflFdeHd4vR7/KGzIwq722rhNtc+vao2HehMAirD3Wugy
	 epkXNxlYv9EX/lZfpAnGbnOVYejwPGM1hgScMCQEOQHoxEdqYKqEhdcCwUQoRQEE6UAAz
	 gE3FtQF7vgueVp8HC7nZ6b8ktWZcaIjsnbrZlTfUxvRBUehjJxtMZkdnKNwTmekBNUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 592FD1F00936;
	Tue,  8 Dec 2026 02:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697727;
	bh=E4I/DN3sNl1njqQbuIqXc17V7gJK/rkbc0JPmnTwOE0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=L8Sjoy/b8pQ18LkRHJI1ugJi45kFEEnGe/XXPUz2N5AoWhyiuL01Ai0Hps7MnW6nF
	 aNlxJDxIJTumJEVz0/HYWpWZB762esWaGcGj0jW5efynh4UnvLUBFIcX4njpl0/RPv
	 FqQWoZyTH2MPL/Ols4SZpAhnTE2oxeC9E6tJOE1EiCRhU1k1Jy8GUqtvcZqwHpFOA5
	 iXP+H4amokjdsu2GsL1Yi7cOCm7xfd2MgkjBxzDlZL7WiStUByebcajIKiQuEeRkU+
	 nPnUik6UPa9uS7XPiGZ8yHsns9OLKfFXQ/a4mC82AwlZLXfmUL12fXnXcdBJEbAbnB
	 keKd+tdjfDocQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEBDB510D0;
	Tue,  8 Dec 2026 02:42:06 +0000 (UTC)
From: Felix Huang via B4 Relay <devnull+akafelixab.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 02:42:05 +0000
Subject: [PATCH] ocfs2: use kmemdup() for inode block snapshot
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
Message-Id: <20261208-ocfs2-kmemdup-v1-1-fc7319de03f7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHxuF2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3fzktGIj3ezc1NyU0gJdA8NEi8QUc0sTo8REJaCegqLUtMwKsHn
 RsbW1ACFxTuBfAAAA
X-Change-ID: 20261208-ocfs2-kmemdup-01a8ad7942aa
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
 Joseph Qi <joseph.qi@linux.alibaba.com>, Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, kernel test robot <lkp@intel.com>, 
 Felix Huang <akafelixab@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796697726; l=1710;
 i=akafelixab@gmail.com; h=from:subject:message-id;
 bh=fQffZDMJmXvdaytFZr+FeEZPh1u5abAjmL7A2hEibaM=;
 b=TqdUJfarsofA+dOItWF9K1pqDteksSsmjO5zy1kEjrXjhojhfXH+QjP66PnhtwXEi8O1Dp8PR
 XvMv80ipEUzCwCyPObCX6nuc+GnYnL3dwYgq+itmrMg+js7ksTtnOEH
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=6MoLrBqDKJkot4/sEt5Pr+LeVaA+/rrfU9vhtrwkj1A=
X-Endpoint-Received: by B4 Relay for akafelixab@gmail.com/default with
 auth_id=1725
X-Original-From: Felix Huang <akafelixab@gmail.com>
Reply-To: akafelixab@gmail.com
Content-Transfer-Encoding: 7bit

From: Felix Huang <akafelixab@gmail.com>

Replace kmalloc() followed by memcpy() with kmemdup() when snapshotting
the inode block before filecheck repair.  This simplifies the code
without changing the allocation flags, copy size, error handling, or
snapshot lifetime.

No functional changes intended.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261207111358.DjlJKfBq-lkp@intel.com/
Signed-off-by: Felix Huang <akafelixab@gmail.com>
---
Cleanup for a Coccinelle warning reported by the kernel test robot
against akpm-mm mm-nonmm-unstable (the commit id in the report,
6a1a4080bd91, no longer exists after a rebase).  This patch is based on
the branch as of d69357a7d8dc.

Build tested with CONFIG_OCFS2_FS=m and =y.
---
 fs/ocfs2/inode.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
index bf3b30da86d22638721f8cb9db15be57352e367b..e42e0a06e8840e26916388f6409c6ddc5d924175 100644
--- a/fs/ocfs2/inode.c
+++ b/fs/ocfs2/inode.c
@@ -2291,10 +2291,9 @@ static int ocfs2_filecheck_repair_inode_block(struct super_block *sb,
 	 * taken afterwards would record that stray flip rather than what was
 	 * read from disk.  A field by field undo would not restore it either.
 	 */
-	orig = kmalloc(sb->s_blocksize, GFP_NOFS);
+	orig = kmemdup(bh->b_data, sb->s_blocksize, GFP_NOFS);
 	if (!orig)
 		return -OCFS2_FILECHECK_ERR_FAILED;
-	memcpy(orig, bh->b_data, sb->s_blocksize);
 
 	rc = ocfs2_filecheck_validate_inode_block(sb, bh);
 	if (!rc)

---
base-commit: d69357a7d8dcf4c815773d1f8c2f300b5dd19c82
change-id: 20261208-ocfs2-kmemdup-01a8ad7942aa

Best regards,
-- 
Felix Huang <akafelixab@gmail.com>


