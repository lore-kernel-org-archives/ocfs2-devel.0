Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553214;
	b=iS4Y5T1yBNI/ADjy/hcFQ5JnyxYrbuA4RsSxmmPBDONu1LUb2naTq0O119vROx9Geq2g
	 bzpdPLJF0vNV0raZk5fhY6z4mhz3y2qfvya1y3b8DBIsPgbZoyk6JuWiMIoN7cEicOTyS
	 Gp18bpYN/+969qBGN9nbQCDpzyepdv3xFqVvjqLgCrYKEyn9+mAxeEletKsuVmOdfIODL
	 o3PUYjpkcBfidu6zjROaJb1YJ9VoaZr5jJe4+ne8X9k3GS7ruWv0BPNla0vuF4+zYwKV9
	 LMwOVAcGB2/losrScLih8ANRiL2FUeIicgoHnZVnuJx2IZnPXzLAZA1aXmXhJK4zxmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553214;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=b2I+H+EpNi6qIc9HxC2bUDTwda8dhKukWkXj9XVkbYc=;
	b=w8GcAzsQ/cNSrYWgZ6HhfNsvpvjWoPpg0HU2x8m3pABV6zj/YqyTofoXA1aYl0nAg0Ml
	 MqB3ap9X5WCoB4e4YB/1C3GfFSAyruVCaz6r0p7m7AIvKn43E5/LTtpuPdZhuv2Q6tFnf
	 KUYAUIQK+BxjIWD7pZw9HjKGw+A4MAtmgd3uQ+GMqsNnfJw7CjWCx3V5AugOYT66Rk2dc
	 6PXf8gupn5O3ZfCHfKtAfkPKqTtvMMib36oQl2jNjZTHiOeyGINDuVVK7J047Yai/+xO3
	 DQp8uYxCZ5kss2rFTO1rWWth1JLv7IWi7AI8J/ZVxlqAwpO3PnWbwr/JUL2jEvuuEnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2951606A31F
	for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 14:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2951606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-51cddc2451aso1789435b6e.0
        for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 06:06:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553212; x=1799158012;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b2I+H+EpNi6qIc9HxC2bUDTwda8dhKukWkXj9XVkbYc=;
        b=ydRw2sY97d2kmWS7aUB4Wybxr9vdt8iuxvKLjhTcUpG1w+zskUxHAsP7EmNUOXWORS
         iKcwmD0XT5vXUs+kMKt2c24N0rMDCFNkE4xO8Tow4g7tCXejgfmF8bH+fo2aJRCHBoEu
         HD13GOTH2cKeLWBYDG1/OhCm7cvK2Gs3upJME70ocC+hQ/FNdc584fg7Xw/3VxVGVw43
         NBls6PjkRrvHv+4LgOdVCxj1OE6Oodh32sMBWkh9oCYP+svdxAQl9gT5VkDW8vP6ZFct
         hTENgZ9D0aOUVn4VMjjAtID3GPO/TuVQKgM5poE9n2AuZPeb+Jo5IqCdRqfI3U83aE1W
         Tdmg==
X-Forwarded-Encrypted: i=1; AL+hErFMGdPDty6PQdbXvgl+7aVV4k35+onZFn9jtRcFZ3HQMscM/DO1vS3yNvkUGyGxLsCfpTm2MBmfXqY/IQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHgSOZP3925u259fWw6rfxLt6UrSqrhxoiesID/H5dOzBEqY5Qe
	YBM7c3nnyyHBidmqcV9CdX6S1NwiNi90VVjxgrLgd9ykoifEifCI+70NykTWzW69sAemRIZjEpU
	1vy2WE/OAeU7hE2nRH49Cy8/0jVoxOZ7ihmVbOX7XjG8xCiz3ND0YVDVKI3Q=
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:171a:b0:572:f1d1:d6c3 with SMTP id
 5614622812f47-589a376b781mr18186017b6e.41.1798553212494; Tue, 29 Dec 2026
 06:06:52 -0800 (PST)
Date: Tue, 29 Dec 2026 06:06:52 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b33be7c.00b9346b.be1cf.0768.GAE@google.com>
Subject: [syzbot] [ocfs2?] memory leak in o2nm_cluster_group_make_group
From: syzbot <syzbot+f82ca7054cc97044011f@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, ericterminal@gmail.com, heming.zhao@suse.com, 
	jlbec@evilplan.org, joseph.qi@linux.alibaba.com, kurt.hackel@oracle.com, 
	linux-kernel@vger.kernel.org, mark.fasheh@oracle.com, mark@fasheh.com, 
	ocfs2-devel@lists.linux.dev, syzkaller-bugs@googlegroups.com, 
	zzzccc427@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    19ccdec18fd3 Merge tag 'for-v7.5' of git://git.kernel.org/..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=14ccffbb580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=4f1796844377b032
dashboard link: https://syzkaller.appspot.com/bug?extid=f82ca7054cc97044011f
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=11275723580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15275723580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/28846ea9807c/disk-19ccdec1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/d4237c335592/vmlinux-19ccdec1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/a5d96221a77c/bzImage-19ccdec1.xz

The issue was bisected by AI to:

commit a7f6a5fb4bde142b622706e2006ba33f793e13ed
Author: Mark Fasheh <mark.fasheh@oracle.com>
Date:   Thu Dec 15 22:31:23 2005 +0000

    [PATCH] OCFS2: The Second Oracle Cluster Filesystem

reasoning:      https://syzkaller.appspot.com/ai_job?id=3933b40c-0fc3-49f7-ae10-d19324801403

AI-generated root cause summary:
When an OCFS2 cluster directory is created under configfs,
`o2nm_cluster_group_make_group()` separately heap-allocates `struct
o2nm_cluster`, `struct o2nm_node_group`, and (via `o2hb_alloc_hb_set()`) `struct
o2hb_heartbeat_group`, adding the latter two as default groups on the cluster.
When the cluster is removed via `rmdir`, `o2nm_cluster_group_drop_item()` calls
`configfs_remove_default_groups()`, which drops the final config_item references
and invokes `config_item_cleanup()`, clearing `ci_name` to NULL and calling
`ct_item_ops->release()` if present. However, `o2hb_heartbeat_group_type`
defines no `ct_item_ops` or `.release` callback, so `o2hb_free_hb_set()` is only
ever called on the allocation error path and the `struct o2hb_heartbeat_group`
object (192-byte slab) is permanently leaked. The sibling `struct
o2nm_node_group` suffers from the exact same defect because
`o2nm_node_group_type` also lacks a `.ct_item_ops->release` callback.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=f82ca7054cc97044011f

AI patch candidate, your feedback is welcome:
ocfs2/cluster: free default configfs groups on release
https://lore.kernel.org/all/d76fc987-f751-46ef-93fb-3ee761b31f25@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+f82ca7054cc97044011f@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")

2026/12/25 06:49:21 executed programs: 5
BUG: memory leak
unreferenced object 0xffff888127826540 (size 192):
  comm "syz.0.19", pid 5990, jiffies 4294942323
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 68 65 61 72 74 62 65 61  ........heartbea
    74 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  t...............
  backtrace (crc aaf079a5):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    o2hb_alloc_hb_set+0x20/0x60 fs/ocfs2/cluster/heartbeat.c:2390
    o2nm_cluster_group_make_group fs/ocfs2/cluster/nodemanager.c:709 [inline]
    o2nm_cluster_group_make_group+0x82/0x1e0 fs/ocfs2/cluster/nodemanager.c:695
    configfs_mkdir+0x2b4/0x6f0 fs/configfs/dir.c:1376
    vfs_mkdir_no_perm fs/namei.c:4266 [inline]
    vfs_mkdir_no_perm fs/namei.c:4248 [inline]
    vfs_mkdir+0x186/0x400 fs/namei.c:5534
    filename_mkdirat+0x298/0x330 fs/namei.c:5563
    __do_sys_mkdir fs/namei.c:5590 [inline]
    __se_sys_mkdir fs/namei.c:5587 [inline]
    __x64_sys_mkdir+0x35/0x50 fs/namei.c:5587
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

BUG: memory leak
unreferenced object 0xffff8881125e0b40 (size 192):
  comm "syz.0.21", pid 6041, jiffies 4294942862
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 68 65 61 72 74 62 65 61  ........heartbea
    74 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  t...............
  backtrace (crc fb83d723):
    kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
    slab_post_alloc_hook mm/slub.c:4783 [inline]
    slab_alloc_node mm/slub.c:5093 [inline]
    __kmalloc_cache_noprof+0x2e1/0x3f0 mm/slub.c:5746
    _kmalloc_noprof include/linux/slab.h:984 [inline]
    _kzalloc_noprof include/linux/slab.h:1305 [inline]
    o2hb_alloc_hb_set+0x20/0x60 fs/ocfs2/cluster/heartbeat.c:2390
    o2nm_cluster_group_make_group fs/ocfs2/cluster/nodemanager.c:709 [inline]
    o2nm_cluster_group_make_group+0x82/0x1e0 fs/ocfs2/cluster/nodemanager.c:695
    configfs_mkdir+0x2b4/0x6f0 fs/configfs/dir.c:1376
    vfs_mkdir_no_perm fs/namei.c:4266 [inline]
    vfs_mkdir_no_perm fs/namei.c:4248 [inline]
    vfs_mkdir+0x186/0x400 fs/namei.c:5534
    filename_mkdirat+0x298/0x330 fs/namei.c:5563
    __do_sys_mkdir fs/namei.c:5590 [inline]
    __se_sys_mkdir fs/namei.c:5587 [inline]
    __x64_sys_mkdir+0x35/0x50 fs/namei.c:5587
    do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
    do_syscall_64+0xe9/0x540 arch/x86/entry/syscall_64.c:89
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

connection error: failed to recv *flatrpc.ExecutorMessageRawT: EOF


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
