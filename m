Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480640;
	b=gK2cRD3GssX13LPRCx/j+NwQ/uLX8YtN7UCKtbEW72NnKuPPzZRIDQIeY8hgn7sq9FDG
	 jNXnGuxNZI7KC2eCOl4yZ29+BPpCDBsxxmtCLHVWatoKgwnOS5st2E3sMyw2WjW3ANK14
	 ySK2sYY7w16FvcQdEqB/ts9nLXrS+ohixZCNDomLXYqjLDS3N1kdsaTJ9C/rjslN0IgnT
	 1x2uECLuIjKlsT5V2T1+4bUVrjglvb5TD2IDP2DBOtT0OW9K054LEEL3Vmf9GwRndoRZ2
	 BFKRBU2zx+Ul3rOWeO5g67OtIksAqtFiJOMQdirkpHOc9qz31DfBcwfejnIDfnRDKvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k0x0S5kkKH1nEKqm/IGhS5vU/qSHz9EIKjh2J89Rnas=;
	b=chRaI9UYLegRIjbGfHlCQPwBWTcAxKiDq4UOj/Bi05D2lg+cc/GKo/CuumSgujY/WLYF
	 PHlfktPVuwX8LZgL7nE49FG+Ju05qfTwIbUHvQ7wOtqymVvc0Ox0OTlNS4QnvRlAowlIR
	 sZ9cu73XQDIEJzTTm5p/JNtdqXa6xzV2Izfkn+XBAxI1wflMDZaTKoMtruHuiBPdUpkNZ
	 EvQc/CNfqv5Adp9eP/nF4+9iaEtqy+K/RxaImeVFKWpRLVpYFucblUiKGKszXmVzyAz+e
	 CQPrtidRxYF+6wruLa645j8ZhqyCuRur0Tiflq2hFscwANYSuuQagRRxUfo7b+BH4aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VltH6rKy;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2375606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 14:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2375606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VltH6rKy
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so1211986b3a.3
        for <ocfs2-devel@lists.linux.dev>; Sat, 05 Dec 2026 06:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480638; x=1797085438; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0x0S5kkKH1nEKqm/IGhS5vU/qSHz9EIKjh2J89Rnas=;
        b=VltH6rKy7os+NOTCoeIrAhdFLvOg/miodRkkm4WwxYzaMCCOOZgM91z4Xdy+9PVxuk
         AQBdKciW/0sLqtEwvFId7EGXVSwc7DvA/P1U2YLNoHM/Fc0/ggb+WOT10cBT1Bjj/q6y
         r7RiyUf6fgf4qB4I98/SkioEHxyIMo87PG5vbMKCwg7HpiJGZHILlRH74STNicTJMV31
         zjs5ju5Jgzy8njdbC9NmQJaAABJxKok8hSZ+6sW+gP/Am9EchZ2cJP8S2X+zJCaEfAsz
         igsPL90/DhkFHbVQKT3oe3TUoxbx1e+csW7bOK/ex1OPQuRqF9BCgjoZlFUOKl1tuhjg
         PkTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480638; x=1797085438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0x0S5kkKH1nEKqm/IGhS5vU/qSHz9EIKjh2J89Rnas=;
        b=tvwqiTshkhX0mepzw8QQp/t8vwP1Vh3VZYuuu+eGfB1aqPIGbNFYSL8qlRhJCwet8A
         2EByGUXv5lJfQSXLW/KH8jzyaAM++xBZqT9hvPcUtfdXqKsOU4JBZ6OjMD4UxMMv85Um
         gC4Ily0oig1/edHSQ+lT9fnViB3yC7+orWFTFKIaCjiA8s5Icfr7+id2VS19VwNGojLb
         48hh7/I9k6d3UaUY4Nq36RfeL1rZHfSZNfRwWWC8gDIoxpdjyLxOWv6Ajez+aHYLbP59
         r0ArZs10P91RxVlnvM4FobiTB599VWnUc8r94sx6WaElro1xhG79b/Hyw7Ce0ytsIrQR
         SzCQ==
X-Forwarded-Encrypted: i=1; AL+hErEetPUshbEifFs3rP/KeqNdV6cT7b/URpA+tCC1TfaEjtcsNfGAEmRsXsdKuWJqjxRxY+ARkJKPLUmcBQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFGDFsjD4aaniBqtF5HnTGX8TWvVjqfnuKltWtzS49ierIBFGmR
	JcCQF/weVzeI5MiVb7eltFbjc9T3reC0rVeEh2c8VfhKXmlPMPseCafi
X-Gm-Gg: AZFdTZeNxlc8jrDL7NOSGCY2VC/OoFFh8WhEitW7ovKvwieB4hAVZuBdYdF/ZDlA4Zl
	xbTxvvkRxheJ/ebgRL1Wpv7A3rcTkr9L36R9gEhHZsOsTOxK04q/bG3uMRqUPgELpfXkUmzjHbb
	mIeWHOKyGrDYpKbOK7ZbLvET0V4/fY1si8HTySf9LLZGRpPc9Zo9GY00ma40kQj0OHGhHINZdoo
	4JjwqeICCqUKYgEMW4Sm2kMBgYMNCGvP8sCPWE5YkdYJHZBVep433hXQp+GOb8ZSglD7pFCpMNX
	2nc3f3IdM94ghSyV1qnBF41bzR8gxK/ANkDwzJOwotVFpDJx1buSv9eNT6RWJ1BdT2vQuP48hYz
	Jb00BeBYCaGxQGjnH+vDYxoallTsylt+KcID7AP0lumZgL4WTq1XnXUmWp8vC2UlQWMOg5/wV9/
	0LvFgBUcs3OBEIl5siFtdUeA7IXiH9H281jL3IeamCvgHPCqommo3AbhPKZOWmi1lJc4hqQ+d56
	GcCBsUVsnNKSuFQCgjPDQQ+tpAKESUum8DviOCvY/iUbWXPLJSWZPn2PrDpDDU1iT0iBc3MIkMY
	qbxzGIde5YW8SoBpYbBViKvjL7N+W94+W2hrusCOjcM=
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr4943076a91.15.1796480638283;
        Sat, 05 Dec 2026 06:23:58 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166ab02esm2069600a91.2.2026.12.05.06.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:23:57 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	ocfs2-devel@lists.linux.dev
Cc: Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: release system inodes when loading system_dir fails
Date: Sat,  5 Dec 2026 22:23:47 +0800
Message-ID: <20261205142347.3563105-1-r772577952@gmail.com>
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

During mount, ocfs2_initialize_super() loads the root directory, system
directory, and global system inodes via ocfs2_init_global_system_inodes().
Since commit a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup job
before return error"), it assumes none stay loaded if that helper fails,
jumping to out_dlm_out past ocfs2_release_system_inodes():

	status = ocfs2_init_global_system_inodes(osb);
	if (status < 0) {
		mlog_errno(status);
		goto out_dlm_out;
	}

In ocfs2_init_global_system_inodes(), ocfs2_iget() first loads the root
inode at s_root_blkno, hashes it in the VFS inode cache under (sb, i_ino),
and saves it in osb->root_inode.  If ocfs2_iget() then fails on a corrupt
or unreadable s_system_dir_blkno block, the function jumps to bail without
calling ocfs2_release_system_inodes(), never passing root_inode to iput().

Because the mount fails before sb->s_root is set, generic_shutdown_super()
skips its sb->s_root teardown and busy-inode poisoning, freeing sb while
osb->root_inode stays hashed.  When a later mount reuses that super_block
address, iget_locked() on the same inode number returns the stale OCFS2
inode attached to the new filesystem's superblock.

VFS operations on that file then run OCFS2 callbacks against the new
filesystem's s_fs_info, corrupting foreign superblock memory or crashing
the kernel (for example, openat() hits spinlock bad magic and an oops in
ocfs2_permission() when locking osb->osb_lock).  Triggering this requires
CAP_SYS_ADMIN to mount a corrupted OCFS2 volume and a second filesystem.

Call ocfs2_release_system_inodes() when loading s_system_dir_blkno fails
in ocfs2_init_global_system_inodes(), matching the cleanup in the global
system inode loop below so failed calls leave no system inodes behind.

Fixes: a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup job before return error")
Closes: https://lore.kernel.org/lkml/CANypQFYAkHt6ARjeVAEb7pBeAroaHhqVm_1BL6gqQdKV4rAv1Q@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/ocfs2/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ocfs2/super.c b/fs/ocfs2/super.c
index d2021405d408..1a8ff5d0f560 100644
--- a/fs/ocfs2/super.c
+++ b/fs/ocfs2/super.c
@@ -449,6 +449,7 @@ static int ocfs2_init_global_system_inodes(struct ocfs2_super *osb)
 
 	new = ocfs2_iget(osb, osb->system_dir_blkno, OCFS2_FI_FLAG_SYSFILE, 0);
 	if (IS_ERR(new)) {
+		ocfs2_release_system_inodes(osb);
 		status = PTR_ERR(new);
 		mlog_errno(status);
 		goto bail;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

