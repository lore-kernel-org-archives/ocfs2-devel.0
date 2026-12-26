Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267454;
	b=zyfXzu5m6+3BxjoJDx4Pz4hrkUlqbkj6VRuVa2juBVYwmCKuwRha0Ola4U69lpIEehOt
	 4BhKreSQn4xQH7Cj743gGIyQJD0Mag9aCRGTo/64tLRx0wJENuDWjj0nIzgDYrK0Vq7Mw
	 mwFSBPCHlmYgjMsJzUjrzRWoabGfo6+y7ehu58tvSC/Iig8l9f4wOW3zfQcAlNE2kJC8e
	 aWmPIhvV7wcKkpFQduCbChINUY9h3q0PtHw52cPUYBfmYmm4iF6YqSIbUQGIah/digEeF
	 jqUkyV3PV+5qRhwlDwlXikKdzFalNwSiQ/AEPOiApIDIaA1bY6KKa9XTOi4pA3QJV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=r7wR13BM2Zqojr9zbqrw67exM+/tl+rhgGG4Z2cQLRM=;
	b=FVZ20I2nt53/f82gg/AWVVh+AaXg5d+VibV8/zDV+UDkgTYQLVbreBxXGodpe9yWclJj
	 yozEcBExpMIaq4B8nKG92noZJhUZl9Y3ZfKa5v5lT6jdaopfWbnhnDNQR4IlOOQV0k3sI
	 rXuqvfVg8cCmGrgy7slCIumCyNha9Q6OjZrtQs7983CE0DLqi2lP8NRFxiawcSsJLanCn
	 aXkRC+2riuCZdAxIlAuPfyBwgcjWwTmXRnRYx8eed6knCk6bcO13eMCfvNA8cFze5vC5a
	 GrVH6RmNf4c5x81gxXtjO6w1aMSue2/mrG7xwkxMWXBaZ5nI+aXdFETqQxVnINEE7cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdXZF73b;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6611E606A31A
	for <ocfs2-devel@lists.linux.dev>; Sat, 26 Dec 2026 06:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6611E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdXZF73b
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3e6d57868so2246824a12.1
        for <ocfs2-devel@lists.linux.dev>; Fri, 25 Dec 2026 22:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267454; x=1798872254; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r7wR13BM2Zqojr9zbqrw67exM+/tl+rhgGG4Z2cQLRM=;
        b=TdXZF73bDyWMBhW6hDK1DXGKIA/xn+y4yEK7PXgS4zboa4KmbvzwmpI90vXPN5FdsS
         eLpJhLRdCvE0XYRVwonsDRvTTrrpjY92SbhF9cUk6dq71jmbvt+wAx6rQ6WMvLEetMt2
         iuCagZU5OMF04VXSKwFIN/NTFNgHvcfNghx87oBWm5/A8Pc/4IrG0ZbWRrjQg6mwvEGv
         c6dlXJKn4fD/8dt7WI98VVuItCDPqWgjKkMyhJVEDrG1wGp1bEEQ+xo587Bmoz2fkhJ8
         c4z8b0c/Y4kPQDBij07DHp27/Fc7MqIBw/aUaquNYkDArR34T8SiNIhpUw4Rr3DOJpBR
         A12w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267454; x=1798872254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r7wR13BM2Zqojr9zbqrw67exM+/tl+rhgGG4Z2cQLRM=;
        b=Zw/5E/EEqKkHcyKEOnfTMlSEUQQnJOUcTX2//UuKV9KLvKP4YqCxrXzV/FokYxHcSI
         BXDfq4YTbJqB3eKgVGFK7J4x7NcyAGMnYUi56IJQttRqOqfJPtgBGqoUhQ98CEMiC6dP
         PwPiB66Vx/HRYADrmXxHEwtrnyhqKP4rrO7bomAlcyvEKjKPGwVxvnpmExzzjfl0yZ+0
         m8QSF/+jQeyBRw9BJUjuqYb05mNXKlIQ5NBPJmCrzVj8/HzCqTH7zztu4pihXH9wBrEY
         PssL7NAnMZCP5YA3lIDWBdKuqHYf34LpCNR/yOC2RGgPegtI2jGFa0/9ofPiBTB9X4qx
         TXuQ==
X-Gm-Message-State: AB4q+uHWuGYYwt4bHdrVKo60Pawd0p+hWuRUhOVL+531EcBThdRA6+i3
	BZKzvXhP4qKY/v05PN/2DEkzsg15KrrS/U+0WEPeohd3W4ToLxRJwO22
X-Gm-Gg: AZFdTZfUfTN8v+48EWCyZpjH/BQfa3+z1dlK+WY5dLuZhMaa8hmTM4Ugh3mQTdvByrR
	3Fsrp2u62PVRWXSygua94TFjsSrU4ULC23OMygscXJkoYt5s52O4xvaNIaPbNRKtnGxCpN2BFXQ
	jQHq5nq6v5mIv2O11h5U5dncn8fVgBa7AiFFaCLalThLxOnJyGsDu3uqnzrM/Hjn4JcPsiO26wL
	+s0du8BySiS9F6gf5b26PKIwp+iJOILTxviom0e1EToUIoFVOLgGAj//1b/jWZAG//VhA4hdymk
	gXDXdVIpBZU+Dxw3bMDaawGqYoKF8ZGKu9zwulQO4soEQcn2VsionMcPiGCOnKm8VRifKPVdCLw
	KwwpcmWLWVs8XgLE3wtv2hqtkxyhwwdLFzcBkA1n2gF3ZF/jWZfFOjS5HbV4fBHhEqbqPtiAvqu
	pmbtOylGsc3P9tyBrjyKrFcnoVbJgAnDGBg0MDfu7aRGTMeus590S78ZF5rBq+wdKeMpO3btP12
	q6tSX6cYcUgk0XM4/pLIxR/umIbBgASX5j1KCopK/tBynmgFhy3+wKcpVpMkDxc+b/xHHZ4+G7+
	eRlRb0DGhp6JmoJ+N24x6kW8CN2aDKLBMRkOU2HpRgHpwLo9meuFYKxCl8mIqbYygT4wvgq/B3o
	NAiBdfJVuS2erEU/TEqjx/mbLzspSeMQ1fboVUlH9vZRhuA2L/g01FJ0FcImdN5nU676b96K9kj
	8aQcfolZ0Y6gvpvxABgi0aWysLHEPGfTSrupTlx5waCUS+vD0ufw==
X-Received: by 2002:a05:6a00:234a:b0:8e3:873e:ccb8 with SMTP id d2e1a72fcca58-8f274c0984cmr11415746b3a.7.1798267453186;
        Fri, 25 Dec 2026 22:44:13 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm16197025b3a.44.2026.12.25.22.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:44:12 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] ocfs2: BUG_ON(!ac) in ocfs2_claim_metadata() when creating a long fast symlink with security xattr
Date: Sat, 26 Dec 2026 14:44:08 +0800
Message-Id: <20261226064408.564922-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi Mark, Joel, Joseph, Heming, Andrew, and ocfs2 developers,

Using our customized syzkaller-based fuzzer, we found a reproducible
kernel BUG in ocfs2_claim_metadata() (fs/ocfs2/suballoc.c:2213) when
creating a long fast symlink on an OCFS2 filesystem with xattr enabled
and an active LSM that attaches a security xattr (such as Smack or
SELinux). We verified this on unmodified mainline Linux
7.4.0-rc6-g07aa4b02beee (zero fault injection, clean mkfs.ocfs2 image,
Not tainted; also observed on linux-next-20261211).

Root Cause
----------
1. In ocfs2_symlink() (fs/ocfs2/namei.c:1912-1924), when an LSM supplies
   a security xattr (si.enable != 0), ocfs2_calc_security_init() is
   called without passing the symlink target length.
2. ocfs2_calc_security_init() (fs/ocfs2/xattr.c:684-713) only reserves
   an external xattr metadata block (*xattr_ac) if:

	if (dir->i_sb->s_blocksize == OCFS2_MIN_BLOCKSIZE ||
	    s_size > OCFS2_XATTR_FREE_IN_IBODY) {
		ret = ocfs2_reserve_new_metadata_blocks(osb, 1, xattr_ac);
		...
		*xattr_credits += OCFS2_XATTR_BLOCK_CREATE_CREDITS;
	}

   It does not account for the inline space already consumed by a fast
   symlink target inside the dinode. So for a small security xattr,
   xattr_ac remains NULL and no block-create credits are reserved.
3. For a long fast symlink (on 4096-byte blocks,
   ocfs2_fast_symlink_chars(sb) in fs/ocfs2/ocfs2_fs.h:1246-1250 is
   3904 bytes and s_xattr_inline_size is 256 bytes; e.g., a 3700-byte
   target leaves only 204 < 256 bytes inline),
   ocfs2_xattr_has_space_inline() (fs/ocfs2/xattr.c:3038-3050)
   computes free = ocfs2_fast_symlink_chars(sb) - di->i_size and
   returns 0.
4. ocfs2_symlink() calls ocfs2_init_security_set()
   (fs/ocfs2/namei.c:2015) -> ocfs2_xattr_set_handle() ->
   __ocfs2_xattr_set_handle() (fs/ocfs2/xattr.c:3745, 3776-3810).
   ocfs2_xattr_ibody_set() returns -ENOSPC, so execution falls back to
   ocfs2_xattr_block_set() -> ocfs2_create_xattr_block()
   (fs/ocfs2/xattr.c:3271) -> ocfs2_claim_metadata(handle, NULL, ...),
   triggering BUG_ON(!ac) at fs/ocfs2/suballoc.c:2213.

Suggested Fix Direction
-----------------------
Pass the symlink target length (or remaining fast-symlink inline space)
into ocfs2_calc_security_init() (or handle the fast-symlink case in
ocfs2_symlink() before calling ocfs2_start_trans()) so that whenever
l <= ocfs2_fast_symlink_chars(sb) and
ocfs2_fast_symlink_chars(sb) - (l - 1) < osb->s_xattr_inline_size,
ocfs2_reserve_new_metadata_blocks(osb, 1, xattr_ac) and
*xattr_credits += OCFS2_XATTR_BLOCK_CREATE_CREDITS are reserved up
front.

Note that ocfs2_xattr_has_space_inline() (fs/ocfs2/xattr.c:3038-3040)
checks remaining bytes against osb->s_xattr_inline_size, so the
reservation check in ocfs2_calc_security_init() should match that
exact condition (and similarly ensure the fast-symlink path has an
external xattr block reserved whenever inline placement will fail).

Reproducer (zero fault injection)
---------------------------------
Boot with an active LSM that sets a security xattr on new inodes (for
example, CONFIG_SECURITY_SMACK=y with boot parameter lsm=smack).

1. Create a clean OCFS2 image:
   truncate -s 64M ocfs2_clean.img
   mkfs.ocfs2 -F -b 4096 -C 4096 --fs-features=local,xattr ocfs2_clean.img

2. Compile and run (single symlink triggers kernel BUG immediately):
   gcc -O2 -Wall -static -o repro_case51 repro_ocfs2_symlink_security.c
   LOOP=$(losetup -f --show ocfs2_clean.img)
   ./repro_case51 "$LOOP" /mnt/ocfs2_case51

repro_ocfs2_symlink_security.c:
---
#define _GNU_SOURCE
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

int main(int argc, char **argv)
{
	const char *dev = "/dev/loop0";
	const char *mnt = "/mnt/ocfs2_case51";
	char target[3701];
	char linkpath[256];

	if (argc >= 2)
		dev = argv[1];
	if (argc >= 3)
		mnt = argv[2];

	mkdir(mnt, 0755);
	if (mount(dev, mnt, "ocfs2", 0, "heartbeat=none") != 0) {
		fprintf(stderr, "mount %s -> %s failed: %s\n",
			dev, mnt, strerror(errno));
		return 1;
	}

	/*
	 * On 4096-byte blocks, ocfs2_fast_symlink_chars(sb) is 3904 bytes,
	 * and s_xattr_inline_size is 256 bytes. A 3700-byte target is a fast
	 * symlink (3701 <= 3904) yet leaves only 204 < 256 bytes inline,
	 * forcing ocfs2_init_security_set() to fall back to an external
	 * xattr block with xattr_ac == NULL -> BUG_ON(!ac).
	 */
	memset(target, 'a', sizeof(target) - 1);
	target[sizeof(target) - 1] = '\0';

	snprintf(linkpath, sizeof(linkpath), "%s/sym", mnt);
	unlink(linkpath);
	if (symlink(target, linkpath) != 0) {
		fprintf(stderr, "symlink failed: %s\n", strerror(errno));
		umount(mnt);
		return 1;
	}

	printf("symlink succeeded unexpectedly\n");
	umount(mnt);
	return 0;
}
---

Decoded Dmesg (unmodified mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
------------------------------------------------------------------------
[   12.582194] JBD2: Ignoring recovery information on journal
[   12.584813] ocfs2: Mounting device (7,0) on (node local, slot 0) with ordered data mode.
[   12.586465] ------------[ cut here ]------------
[   12.586469] kernel BUG at fs/ocfs2/suballoc.c:2213!
[   12.586493] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[   12.587173] CPU: 0 UID: 0 PID: 356 Comm: repro_case51 Not tainted 7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
[   12.603841] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   12.604168] RIP: 0010:ocfs2_claim_metadata (fs/ocfs2/suballoc.c:2213 (discriminator 1))
[   12.613165] RSP: 0018:ff1100000532f378 EFLAGS: 00010246
[   12.616204] RAX: 0000000000000000 RBX: 1fe2200000a65e9c RCX: dffffc0000000000
[   12.617164] RDX: 0000000000000001 RSI: 0000000000000000 RDI: ff11000003399688
[   12.620520] RBP: ff110000016e9f00 R08: ff1100000532f500 R09: ff1100000532f510
[   12.620520] R10: ff1100000532f37f R11: 0000000000000000 R12: ff1100000532f890
[   12.624212] R13: ff1100000532f520 R14: 1fe2200000a65e74 R15: 0000000000000000
[   12.624212] Call Trace:
[   12.624212]  <TASK>
[   12.624212]  ocfs2_create_xattr_block (fs/ocfs2/xattr.c:3271)
[   12.624212]  ocfs2_xattr_block_set (fs/ocfs2/xattr.c:3353)
[   12.624212]  __ocfs2_xattr_set_handle (fs/ocfs2/xattr.c:3810)
[   12.624212]  ocfs2_xattr_set_handle (fs/ocfs2/xattr.c:3953)
[   12.624212]  ocfs2_init_security_set (fs/ocfs2/xattr.c:7996)
[   12.624212]  ocfs2_symlink (fs/ocfs2/namei.c:2015)
[   12.624212]  vfs_symlink (fs/namei.c:5812 fs/namei.c:5791)
[   12.624212]  filename_symlinkat (fs/namei.c:5837)
[   12.624212]  __x64_sys_symlink (fs/namei.c:5864 fs/namei.c:5860 fs/namei.c:5860)
[   12.624212]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   12.624212]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   12.624212] Modules linked in:
[   12.737114] ---[ end trace 0000000000000000 ]---

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
