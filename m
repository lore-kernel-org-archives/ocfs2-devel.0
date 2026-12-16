Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405661;
	b=35nkxidjYaLuSTy+qZT8xUTe7IvkqmXOELA9aWr7Cmga9Xuz1LFPhUfHDYAlPBBj82Ls
	 kHh8A21Zpgrad+QTQE3K4+fjUJqhgkOEJ4O2gFbw7rdlmYdRip5QjXepgVfAfJ2/0+Bk9
	 IaBc94g1NCczKtbsdmDFhB5amuMbpGZfwQNEUB9vMjW+XTpfEAh0ZdCNndpJcZ49BFqQ4
	 zw4hmpcej3IvPIbgF7cGpfwqIo+77KixMGjuPTY9RREeB2akInzDV11UqvkFJ0+U4uKEU
	 lIM61jN6cA4jAQRsAyblaRhFW4fdlIzW6DKqx5PuWkI8Oy9h5YvPFy4S2AkpvKILPFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405661;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=2Kxurhrvzdo0WnE6Js5+XzY1yJaJAEqP2PNklA5fMa0=;
	b=bj1SYzng5Aa2RnIV6SvaB8MAxLxKukjYLRH3bJfR1ADCdpA/UvFhD16u8ek9dHjfDg/p
	 9/KnhVt0dh9qMwuBDuzAueRyi40qv2VeNAnxFL2YIbhpRNMqm7fax8SfYy0V+Lo0seVT4
	 FLY5vxIGk196D6LVLkQIA7IaZM+Mcg2Y+gBCR+lD/2yeReAfxDjD/3ciLV3Y2xxnyJdnu
	 u9WqPMcNxPmbKaLg1iqfCBJ8cNCmQvEmvx7JUKOmKJ8m3gPqPCugBXpQew6mS+fWtJGz4
	 dy/15xF38xdDjcwEODN7sS1ei84T6w+XmzeP4mxIpUm8ds4EJDgg4kg9cIYsrKYcxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1108606A31F
	for <ocfs2-devel@lists.linux.dev>; Wed, 16 Dec 2026 07:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1108606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71dfd94c078so1435079eaf.0
        for <ocfs2-devel@lists.linux.dev>; Tue, 15 Dec 2026 23:21:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405660; x=1798010460;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Kxurhrvzdo0WnE6Js5+XzY1yJaJAEqP2PNklA5fMa0=;
        b=Zxg1/Iv4ZDf9PDVuTio0IF0RvNRl4hfDMr5M0l3axMNmIWBT3PPRIFo8nxPS2uwFnw
         NamDnW2Pu8yx6JsFttZWrDz9+qyZZj8B3qcjx/A5Mht4YmgXdrE1t0iOvWJaNBLWQZeA
         Aj1LPK3XahRMHqki74TKaOeVXUnlJZg2U0C7c9iydFAR6hh2g564+c9SsoDuCu2w4gHp
         0CYFQRv7rh8XfSEmCqYAGigDThB+6fncJPKRUXrqToIviL2HSENEq8l9SO28+1XyOwWA
         dU9QA//C0XiOwMo17C5wj2MhnefKUfdmpV3vWiad43lcp+SUAZ9ULj+rvv1uDitGrw8k
         kdyw==
X-Forwarded-Encrypted: i=1; AL+hErHMBEBumkrGNH/qepa1rCbHRS+PQ4CvEwxvqWtmx6b0JjP1k65cqrXbM0PCzxlBGzcA75e9KOeb0hn+qg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG9Xp6oQQMHKZt/dodVvKkj0CsbJLndxuUsHWkWS9F/MdXj2Yl2
	7xfVcEPAeIuP0WTuRFtF3dUOlOLZoBRdIot7KnBUcjVpMvBRhY0he+WAJFd10/o09RNqro0+jMr
	pLZ6Lr6kvT8zGAlSAKCRO4wykAn3+Ua8SZczsLGbJwTH9Ly/zdtDJD4MDAQA=
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:828:b0:71b:911f:ae01 with SMTP id
 006d021491bc7-71ff1a5f498mr1318044eaf.55.1797405659866; Tue, 15 Dec 2026
 23:20:59 -0800 (PST)
Date: Tue, 15 Dec 2026 23:20:59 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b223bdb.4c5e2d25.2e8fe5.0001.GAE@google.com>
Subject: [syzbot] [ocfs2?] possible deadlock in ocfs2_lock_refcount_tree (5)
From: syzbot <syzbot+61b24bbb4b4f673e3511@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, heming.zhao@suse.com, jlbec@evilplan.org, 
	joseph.qi@linux.alibaba.com, linux-kernel@vger.kernel.org, mark@fasheh.com, 
	ocfs2-devel@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9e74372f2d5d Merge tag 'fsverity-fix-for-linus' of git://g..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=11d8076d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d4caaca205c5490b
dashboard link: https://syzkaller.appspot.com/bug?extid=61b24bbb4b4f673e3511
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1232bb53580000

The issue was bisected by AI to:

commit c204bf5ac3eeb66648904d0374d6f7b84d843aac
Author: Joseph Qi <joseph.qi@linux.alibaba.com>
Date:   Wed Aug 26 11:26:59 2026 +0000

    ocfs2: fix deadlock in inline-data truncate transactions

reasoning:      https://syzkaller.appspot.com/ai_job?id=0734935b-1769-43b3-a7e3-52797491e916

AI-generated root cause summary:
In fs/ocfs2/xattr.c, ocfs2_xattr_set_handle() acquires ip_alloc_sem on an
unpublished inode inside a journal transaction using down_write_nested(...,
OCFS2_IP_ALLOC_SEM_UNPUBLISHED), where OCFS2_IP_ALLOC_SEM_UNPUBLISHED is defined
as 1. In fs/ocfs2/file.c, ocfs2_remap_file_range() acquires ip_alloc_sem on the
destination inode using down_write_nested(..., SINGLE_DEPTH_NESTING), which also
evaluates to 1, before acquiring rf_sem (which nests EXTENT_ALLOC_SYSTEM_INODE,
sb_internal, and j_trans_barrier). Because newly created inodes from
ocfs2_get_init_inode() keep the default ip_alloc_sem lockdep class from
ocfs2_inode_init_once(), both call sites register under the same lockdep
subclass (&oi->ip_alloc_sem/1), producing a false-positive circular locking
dependency warning.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=61b24bbb4b4f673e3511

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+61b24bbb4b4f673e3511@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: c204bf5ac3ee ("ocfs2: fix deadlock in inline-data truncate transactions")

======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Not tainted
------------------------------------------------------
syz-executor337/5678 is trying to acquire lock:
ffff888013b32090 (&new->rf_sem){+.+.}-{4:4}, at: __ocfs2_lock_refcount_tree fs/ocfs2/refcounttree.c:486 [inline]
ffff888013b32090 (&new->rf_sem){+.+.}-{4:4}, at: ocfs2_lock_refcount_tree+0x162/0x9a0 fs/ocfs2/refcounttree.c:519

but task is already holding lock:
ffff888043b1f658 (&oi->ip_alloc_sem/1){+.+.}-{4:4}, at: ocfs2_remap_file_range+0x33c/0x6f0 fs/ocfs2/file.c:2780

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #4 (&oi->ip_alloc_sem/1){+.+.}-{4:4}:
       down_write_nested+0x98/0x200 kernel/locking/rwsem.c:1757
       ocfs2_xattr_set_handle+0x3fc/0x820 fs/ocfs2/xattr.c:3941
       ocfs2_set_acl+0x6d1/0x7b0 fs/ocfs2/acl.c:250
       ocfs2_init_acl+0x1fe/0x420 fs/ocfs2/acl.c:428
       ocfs2_mknod+0x1383/0x2190 fs/ocfs2/namei.c:413
       ocfs2_mkdir+0x180/0x430 fs/ocfs2/namei.c:661
       vfs_mkdir+0x411/0x660 fs/namei.c:5428
       filename_mkdirat+0x284/0x550 fs/namei.c:5461
       __do_sys_mkdir fs/namei.c:5488 [inline]
       __se_sys_mkdir+0x34/0x150 fs/namei.c:5485
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #3 (&journal->j_trans_barrier){.+.+}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1574
       ocfs2_start_trans+0x3a9/0x6f0 fs/ocfs2/journal.c:379
       ocfs2_block_group_alloc fs/ocfs2/suballoc.c:801 [inline]
       ocfs2_reserve_suballoc_bits+0x7b7/0x4850 fs/ocfs2/suballoc.c:950
       ocfs2_reserve_new_inode+0x4f8/0xd10 fs/ocfs2/suballoc.c:1190
       ocfs2_mknod+0x889/0x2190 fs/ocfs2/namei.c:307
       ocfs2_create+0x195/0x460 fs/ocfs2/namei.c:677
       lookup_open+0x102d/0x1ae0 fs/namei.c:4575
       open_last_lookups fs/namei.c:4774 [inline]
       path_openat+0x70c/0x20f0 fs/namei.c:5013
       do_file_open+0x23e/0x4a0 fs/namei.c:5045
       do_sys_openat2+0x115/0x200 fs/open.c:1443
       do_sys_open fs/open.c:1449 [inline]
       __do_sys_openat fs/open.c:1465 [inline]
       __se_sys_openat fs/open.c:1460 [inline]
       __x64_sys_openat+0x138/0x170 fs/open.c:1460
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #2 (sb_internal#2){.+.+}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read_freezable include/linux/percpu-rwsem.h:83 [inline]
       __sb_start_write include/linux/fs/super.h:19 [inline]
       sb_start_intwrite include/linux/fs/super.h:177 [inline]
       ocfs2_start_trans+0x2a7/0x6f0 fs/ocfs2/journal.c:377
       ocfs2_create_refcount_tree+0x34b/0x1310 fs/ocfs2/refcounttree.c:633
       ocfs2_reflink_remap_blocks+0x316/0x1ab0 fs/ocfs2/refcounttree.c:4705
       ocfs2_remap_file_range+0x451/0x6f0 fs/ocfs2/file.c:2788
       vfs_copy_file_range+0xe12/0x1400 fs/read_write.c:1581
       __do_sys_copy_file_range fs/read_write.c:1664 [inline]
       __se_sys_copy_file_range+0x2fb/0x480 fs/read_write.c:1631
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&ocfs2_sysfile_lock_key[EXTENT_ALLOC_SYSTEM_INODE]){+.+.}-{4:4}:
       down_write+0x91/0x200 kernel/locking/rwsem.c:1631
       inode_lock include/linux/fs.h:1029 [inline]
       ocfs2_reserve_suballoc_bits+0x170/0x4850 fs/ocfs2/suballoc.c:904
       ocfs2_reserve_new_metadata_blocks+0x415/0x9a0 fs/ocfs2/suballoc.c:1100
       ocfs2_add_refcount_flag+0x372/0xe60 fs/ocfs2/refcounttree.c:3735
       ocfs2_reflink_remap_extent fs/ocfs2/refcounttree.c:4613 [inline]
       ocfs2_reflink_remap_blocks+0xd73/0x1ab0 fs/ocfs2/refcounttree.c:4740
       ocfs2_remap_file_range+0x451/0x6f0 fs/ocfs2/file.c:2788
       vfs_copy_file_range+0xe12/0x1400 fs/read_write.c:1581
       __do_sys_copy_file_range fs/read_write.c:1664 [inline]
       __se_sys_copy_file_range+0x2fb/0x480 fs/read_write.c:1631
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&new->rf_sem){+.+.}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       down_write+0x91/0x200 kernel/locking/rwsem.c:1631
       __ocfs2_lock_refcount_tree fs/ocfs2/refcounttree.c:486 [inline]
       ocfs2_lock_refcount_tree+0x162/0x9a0 fs/ocfs2/refcounttree.c:519
       ocfs2_set_refcount_tree+0x165/0x770 fs/ocfs2/refcounttree.c:762
       ocfs2_reflink_remap_blocks+0x6a5/0x1ab0 fs/ocfs2/refcounttree.c:4722
       ocfs2_remap_file_range+0x451/0x6f0 fs/ocfs2/file.c:2788
       vfs_copy_file_range+0xe12/0x1400 fs/read_write.c:1581
       __do_sys_copy_file_range fs/read_write.c:1664 [inline]
       __se_sys_copy_file_range+0x2fb/0x480 fs/read_write.c:1631
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

other info that might help us debug this:

Chain exists of:
  &new->rf_sem --> &journal->j_trans_barrier --> &oi->ip_alloc_sem/1

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  lock(&oi->ip_alloc_sem/1);
                               lock(&journal->j_trans_barrier);
                               lock(&oi->ip_alloc_sem/1);
  lock(&new->rf_sem);

 *** DEADLOCK ***

locks held by syz-executor337/5678: 5, on CPU#0:
 #0: ffff888038ae6478 (sb_writers#12){.+.+}-{0:0}, at: file_start_write include/linux/fs.h:2767 [inline]
 #0: ffff888038ae6478 (sb_writers#12){.+.+}-{0:0}, at: vfs_copy_file_range+0xa0e/0x1400 fs/read_write.c:1569
 #1: ffff8880439ba5a0 (&sb->s_type->i_mutex_key#24){+.+.}-{4:4}, at: inode_lock include/linux/fs.h:1029 [inline]
 #1: ffff8880439ba5a0 (&sb->s_type->i_mutex_key#24){+.+.}-{4:4}, at: lock_two_nondirectories+0xe7/0x180 fs/inode.c:1275
 #2: ffff888043b1f9a0 (&sb->s_type->i_mutex_key#24/4){+.+.}-{4:4}, at: ocfs2_reflink_inodes_lock+0x11a/0xc20 fs/ocfs2/refcounttree.c:4772
 #3: ffff8880439ba258 (&oi->ip_alloc_sem){++++}-{4:4}, at: ocfs2_remap_file_range+0x318/0x6f0 fs/ocfs2/file.c:2778
 #4: ffff888043b1f658 (&oi->ip_alloc_sem/1){+.+.}-{4:4}, at: ocfs2_remap_file_range+0x33c/0x6f0 fs/ocfs2/file.c:2780

stack backtrace:
CPU: 0 UID: 0 PID: 5678 Comm: syz-executor337 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_circular_bug+0x2e2/0x300 kernel/locking/lockdep.c:2087
 check_noncircular+0x12f/0x150 kernel/locking/lockdep.c:2219
 check_prev_add kernel/locking/lockdep.c:3209 [inline]
 check_prevs_add kernel/locking/lockdep.c:3328 [inline]
 validate_chain kernel/locking/lockdep.c:3952 [inline]
 __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
 lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
 down_write+0x91/0x200 kernel/locking/rwsem.c:1631
 __ocfs2_lock_refcount_tree fs/ocfs2/refcounttree.c:486 [inline]
 ocfs2_lock_refcount_tree+0x162/0x9a0 fs/ocfs2/refcounttree.c:519
 ocfs2_set_refcount_tree+0x165/0x770 fs/ocfs2/refcounttree.c:762
 ocfs2_reflink_remap_blocks+0x6a5/0x1ab0 fs/ocfs2/refcounttree.c:4722
 ocfs2_remap_file_range+0x451/0x6f0 fs/ocfs2/file.c:2788
 vfs_copy_file_range+0xe12/0x1400 fs/read_write.c:1581
 __do_sys_copy_file_range fs/read_write.c:1664 [inline]
 __se_sys_copy_file_range+0x2fb/0x480 fs/read_write.c:1631
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f71ef4f7677
Code: 48 89 fa 4c 89 df e8 98 1d 00 00 8b 93 08 03 00 00 59 5e 48 83 f8 fc 74 1a 5b c3 0f 1f 84 00 00 00 00 00 48 8b 44 24 10 0f 05 <5b> c3 0f 1f 80 00 00 00 00 83 e2 39 83 fa 08 75 de e8 23 ff ff ff
RSP: 002b:00007ffcacab3d10 EFLAGS: 00000202 ORIG_RAX: 0000000000000146
RAX: ffffffffffffffda RBX: 000055557ec83400 RCX: 00007f71ef4f7677
RDX: 0000000000000004 RSI: 00007ffcacab3d60 RDI: 0000000000000003
RBP: 0000000000000003 R08: 0000000000001000 R09: 0000000000000000
R10: 00007ffcacab3d68 R11: 0000000000000202 R12: 00007ffcacab3d90
R13: 00007ffcacab3d68 R14: 00000000000100f3 R15: 000000f300010040
 </TASK>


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
