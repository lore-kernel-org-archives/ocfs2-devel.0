Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796479077;
	b=VFERflYCNFgUBFD2YVXCpk2hYuBwelX91r3RDLX495uvB9lVs0C4L76AuudQcAxXjRSV
	 KghGFRqnnGxKphQLs5qxWZyefJbzIBqyl1T0e0jbRO2aCW9ZzAmSqMPSJQaUW3yPLAl21
	 S68HAhLmC8eziOHCxyPeHwNAADXQNbDpgtAim/uNdPHzMX7zTDJ0lL5SxFAiTTbO3vwVI
	 RGEdeOC0+8fdpTYHc6lgY8VL2c98XG9FsqDeag3FBdy7ix+i/NZRELnScetJVLOGvs1zV
	 SabQ02h/4jBwXKSnTc5hn/IV8sB4pgzFtnRmNneA8K9xj5eZxUWT5aobe8Y1T1XSkBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IYEmDFBnRgppFBZETYalY0S5C16pEnGQ7UkARdaa2So=;
	b=DYst1v5eVsm51iRHv0ZIK4ZdRri8CCr+W/W4FMpWLcdTCbxZCf+2To83Q/7l4PI9sgaJ
	 4nJjqNI1orvpfeUzLgcALg7aD62bgB/gHE5wg70tRg5oKPDQSrYtSnPL/3e4bUTq/W0PM
	 yqx5+WmNvwrFuADj2ocByOO2Nav26HIUpxMZLEa0Wjt3qymbJpOM73GIK2CqXvjV6eWl3
	 8h66PP/OvWPx+ouCqO9/eFI/gcpHhOpki6SSMkuPk4UH6FGK88mfL39NU3qSgWVvLtPfw
	 UNYNAsh0HJf8stCB1GJSU9FVNXnvAc3mbBSHWIePJwBc7lf/2rGG5ngrQxqZN9oU0sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQ0TVpch;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D59606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 13:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48D59606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQ0TVpch
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c553fbacdfbso22780366b.3
        for <ocfs2-devel@lists.linux.dev>; Sat, 05 Dec 2026 05:57:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796479076; cv=none;
        d=google.com; s=arc-20260327;
        b=jq/aHDbKKdMKorxE109vvX0f5zrOUVBVlB3sQ1kUCc6B3R4kxEr8kSeOtyt7uUXMf8
         ECQOSpc0NhF+WqNSpNpMcOev9dY23Q5a8Sv3OdF4GR6wK2WLFXrrI7+KwLieXhGT4Z9S
         KlHhwYetrgBoc87ZviXc3bW2ddw8+E//uioyougrl7h5nlUOeURfg8wix4B0B+E3x9R4
         Akq9L00rTtL4/ikP2U5R6VtGI77aUcMhD6dBAU0x0EauRzdkzaws9k34O89ny0dVyiY+
         VTt23nwjVWm4cQa5whKdLXyNn2yAiLcW2BvNXLHBaGZnDounidCghwcM8FQJZp+3Gt2e
         V4aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IYEmDFBnRgppFBZETYalY0S5C16pEnGQ7UkARdaa2So=;
        fh=wDcL9WJ/4E50pebUzZ37UjD4aFHldSRgQt53+yOjNy0=;
        b=EES51VUkkEJ1TOEst/peuaG3pFq4ltAcOyH84j8VxNLAmJolR4DWUimM8VsZBswCmt
         RAx6WtpN49qgZ7NKEyeNMIXJHgjHRpGoHzhOMUUBImu1hkESOUQnsGumUwNxpAba6K6d
         sZ/5sxCHeCIGjLrG3VnRl0PiU0Jl/XHaQ4rm/8o/H9mu7xuit6mTcGEZRLCGKmpJQViT
         0StwxJNbjyLip6E8+xgarfs0shZLIGP5MduRH5WCW4OD8RmdEWN01lHFW7JM0tHlfAH1
         WqiA3Bx0EDNJaNgZ7nkuHHR74/egNd1Yc3aDPGlAq7lFEmfYtx/e98lv+Jo/YGVplJ2L
         JQbw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796479076; x=1797083876; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYEmDFBnRgppFBZETYalY0S5C16pEnGQ7UkARdaa2So=;
        b=wQ0TVpch9P30o3xb3zsRbg9X8IfO6/VSRJnUZUVSYZYIiO1LwoOxBAeaT0IthBrWGD
         iYQa0tWlOP+TvsNma4KOAsuX7bIw39gpERM8ISVwrv2M0iOHNEokkQ9wq0xaVktVTarM
         yELS3D0HB6/2xSC6zeLdpJ7y65rUPGZ/Q0oRWCxuKGAFf3MLZQBnoq7WrRVxZngBhR8t
         78AXDMIwB9zmvzQcnDeKj7/dSMDcRW6wAwxL4jliZbk8R4YVWtGOPy9bSUGBu/lfRvnn
         6X6X6+3nDzaM/am2o6DEhBLTzFT/+mMbGsWy7FOf0xyrwI4U6ATdRsf+kPDZkpKGvP0d
         JlHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479076; x=1797083876;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IYEmDFBnRgppFBZETYalY0S5C16pEnGQ7UkARdaa2So=;
        b=c4QnrxA8MwFxC+cY2acKoVLAgqhbuGQEErKqlB8wIoFS4DWqKazW0TVp3OZx2BVxif
         EXwCWnq1HYRb/8p9+PdJtplG66GKlIZioWBaZJXQsQ9M9IxrwZN9qQMcwlSX5lyu1FQB
         4hb2i2lDsk6qKGnZ+wKiPnZ2TtCAxDdHdbOYMH3bDKYDMKQv/jfZ8INK+N6yEMRsCBib
         hrMsQz6uztB0I78jqPD6g8H7wW0MShL5sYbewVPSoEkFczHXyu8m5t4oL/t6tZOArT5p
         vtQFWSKm7ZvZ7lT0F52XBCuejYt9BMii4JjfBeAp0cD9ymxQnj0k5cULjQhfoCmNcn1o
         Rv3Q==
X-Forwarded-Encrypted: i=1; AL+hErGEDO3kVqkmKZgWs35ejgPP7yI2K5VUlaKEo6QhsjnViyqTFmRMl+0djzATxKduA4C9K2LoQ9y0j4l8Tg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+UnEM3m2mWzmERXKpMnATHSi5SKwgjYRziW4X5sYGWow25oqNr
	DimphD2Hhq3Ta3FxN2Zxp8nI9PuIN+aK8d83E0An0faCx6gyBdGwBQSf8WI0iU2x/AA1Th9AkJA
	tZ3b3Co1cPKBzGHQHcr6X7tRR3pdt3W8=
X-Gm-Gg: AZFdTZdaIqkIOVaN4cmyU9L90GVVKS52oRPZqDx2B58qpD+5KxQ3BVyZOPQg/3u6Ykh
	xAIvps6iC/eDsL/5Qb6xvUTQEN4N6lMb9rFWBKVQxABUfd0lOkHdG5hcKf3cXpvBao+wYYAj4s2
	imqm//6aIysSto2wl7Y1bmfffweWIzQe6SMZWr77viwAtNqe3u8CHp5lTUKNZmQpaVV6gZ2SAwr
	jL1z4Iyvv8IONFWipNjLHS2bALdD70IjrN6lwvdUh/UsS2D3P9EcN6Wgx19ns9ImEF6ykqpbc9V
	MW4Gh+PYpkO1VO9534OS6R40rIxmFTYUkyU/g6L370k4ILa99DEpe87jEgLIAZXubXxyyezftag
	GfwnGl1HYueysWC4x5/8GUsG7thgq4UIju1Hf/fg=
X-Received: by 2002:a17:907:3ea1:b0:c52:3373:80bb with SMTP id
 a640c23a62f3a-c5261a3b450mr344549366b.6.1796479075281; Sat, 05 Dec 2026
 05:57:55 -0800 (PST)
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sat, 5 Dec 2026 21:57:18 +0800
X-Gm-Features: Aa3M54oKOe3OOa9lTWdzO9Dd6eXJY85ZwcyCdU0w2RZ895FqhCOFJs9OazL-MeM
Message-ID: <CANypQFYAkHt6ARjeVAEb7pBeAroaHhqVm_1BL6gqQdKV4rAv1Q@mail.gmail.com>
Subject: [Linux Kernel Bug] BUG: spinlock bad magic in ocfs2_permission
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Joseph Qi <joseph.qi@linux.alibaba.com>, ocfs2-devel@lists.linux.dev
Cc: Heming Zhao <heming.zhao@suse.com>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a spinlock bad magic crash (due to a leaked
inode on failed mount) in the OCFS2 subsystem, reproducible on the
latest version of Linux (v7.4-rc5, commit fe6ff8d5d675).

It is triggered by mounting a crafted OCFS2 image that fails during
system inode setup, mounting another filesystem (such as HFS+) that
reuses the freed superblock address (requiring CAP_SYS_ADMIN to mount),
and calling openat() on a file with the matching inode number.  Below
is the kernel report:

BUG: spinlock bad magic on CPU#1, repro.out/9443
Oops: general protection fault, probably for non-canonical address
0xdffffc0000000148: 0000 [#1] SMP KASAN NOPTI
KASAN: null-ptr-deref in range [0x0000000000000a40-0x0000000000000a47]
CPU: 1 UID: 0 PID: 9443 Comm: repro.out Not tainted 7.4.0-rc5 #62 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:task_pid_nr include/linux/pid.h:298 [inline]
RIP: 0010:spin_dump kernel/locking/spinlock_debug.c:64 [inline]
RIP: 0010:spin_bug+0xda/0x1c0 kernel/locking/spinlock_debug.c:78
Call Trace:
 <TASK>
 debug_spin_lock_before kernel/locking/spinlock_debug.c:86 [inline]
 do_raw_spin_lock+0x1bd/0x260 kernel/locking/spinlock_debug.c:115
 spin_lock include/linux/spinlock.h:347 [inline]
 ocfs2_is_hard_readonly fs/ocfs2/ocfs2.h:681 [inline]
 ocfs2_inode_lock_full_nested+0x120/0x1b40 fs/ocfs2/dlmglue.c:2440
 ocfs2_inode_lock_tracker+0x1be/0x660 fs/ocfs2/dlmglue.c:2685
 ocfs2_permission+0xb7/0x1b0 fs/ocfs2/file.c:1386
 do_inode_permission fs/namei.c:583 [inline]
 inode_permission+0x44e/0x5d0 fs/namei.c:653
 may_open+0x325/0x4c0 fs/namei.c:4275
 do_open fs/namei.c:4849 [inline]
 path_openat+0x14c4/0x1f80 fs/namei.c:5016
 do_file_open+0x203/0x440 fs/namei.c:5045
 do_sys_openat2+0x107/0x1e0 fs/open.c:1443
 do_sys_open fs/open.c:1449 [inline]
 __do_sys_openat fs/open.c:1465 [inline]
 __se_sys_openat fs/open.c:1460 [inline]
 __x64_sys_openat+0x138/0x170 fs/open.c:1460
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The crash triggers because openat() on a mounted HFS+ filesystem looks
up a path and receives a stale OCFS2 inode left in the global VFS inode
cache from an earlier failed OCFS2 mount.  Entering ocfs2_permission()
then reads the HFS+ superblock's s_fs_info as a struct ocfs2_super and
calls spin_lock(&osb->osb_lock) on non-spinlock memory.

That stale inode is leaked during OCFS2 mount in
ocfs2_init_global_system_inodes().  It first loads and hashes the root
directory inode (osb->root_inode) via ocfs2_iget(), and then loads the
system directory inode.  If loading the system directory inode fails,
it jumps to bail without calling ocfs2_release_system_inodes().

Its caller ocfs2_initialize_super() also bypasses
ocfs2_release_system_inodes(), so osb->root_inode is never released with
iput().  Because the mount fails before sb->s_root is set,
generic_shutdown_super() skips busy-inode poisoning, and VFS frees sb
while osb->root_inode remains hashed under (sb, i_ino).

When a subsequent mount (such as HFS+) allocates its struct super_block
at the same slab address and looks up a file with the same inode number
via iget_locked(), VFS matches (sb, i_ino) and returns the leaked OCFS2
inode attached to the new filesystem's superblock.

Subsequent VFS operations on that file invoke OCFS2 inode callbacks
against the new filesystem's s_fs_info structure, causing superblock
type confusion.  In ocfs2_permission(), locking osb->osb_lock hits
invalid spinlock metadata, triggering a spinlock bad magic report and a
kernel oops in spin_bug() when dumping the bogus lock owner pointer.

To fix this issue, we can call ocfs2_release_system_inodes(osb) when
loading the system directory inode fails in
ocfs2_init_global_system_inodes(), matching the error cleanup in the
global system inode loop right below it:

diff --git a/fs/ocfs2/super.c b/fs/ocfs2/super.c
index d2021405d408..1a8ff5d0f560 100644
--- a/fs/ocfs2/super.c
+++ b/fs/ocfs2/super.c
@@ -449,6 +449,7 @@ static int ocfs2_init_global_system_inodes(struct
ocfs2_super *osb)

  new = ocfs2_iget(osb, osb->system_dir_blkno, OCFS2_FI_FLAG_SYSFILE, 0);
  if (IS_ERR(new)) {
+ ocfs2_release_system_inodes(osb);
  status = PTR_ERR(new);
  mlog_errno(status);
  goto bail;

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/15818V1oiyzLPQp7svkt5_GMJ1y7FO6bU?usp=sharing

Best regards,
Jiaming Zhang
