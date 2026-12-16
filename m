Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417153;
	b=nooiJscAklU1XXdQIEH7mkLAe3oZruddomUq5944p3mLwuxijynZkjCWZukFgVlDwO1W
	 aF6saWIumGBBA2CXVM2H5R9b9dq4PQS1OVPndLXnOdAbWJOmyyky0QODYd1nhh9JrPjID
	 pNrsMKELp8PI15oquLulXOo+eZVUAE385Eh/ft0h6zgWMPZ6ByzrMJ+BeCwIgU4c2nxH3
	 uXPzrj8kka4Jt3b/IIeRHoQ1oJxOJvA5zN969NiYeoB+6ji/BSoTavgUZAB1R/KmpXSiJ
	 bBoTLHk1ukWx9i324eKYbK/kGDVeCMrNzwOJv7G6p2SrD5maJj7Qr/VmzMrYDVkjIzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417153;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=327hEtYOYZZf5GU5mQ6vBn3Glv4VHjhmiZmiO7nXpx4=;
	b=4T+r9i2iCPH/2amV9kXeXWL6wZTbjf5EX7n3fB0ne7HMPjyyFewZ9asfP229OyGLX1GZ
	 5hH6Yw/GvJdE/t2C68Z5/wlBKDKy2PBWxBWnHQMBQh9P2ry5WaEhOwwAqmyn9aE0bBKo7
	 WjJyn5fAocc8m5CoF7NlwJN28A3cjsr0B5m0i0ysF4et6iYsdYtJuzvCHVTi3i/O8N+jE
	 Oj84+OxJQunD0iZrFkxGbCXzcJf89E2qlhDC71EK585ZgD2UV/QmkYkW0e22Zsy/KHYRG
	 gWCpvRkt+sDFw4gE7tk6sjn8Ivaomkza/qdPYtFixhsJy2kV/9Xm0g/q0WRCrVDhnxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB95E606A329
	for <ocfs2-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB95E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-7033e26cb19so512812eaf.0
        for <ocfs2-devel@lists.linux.dev>; Wed, 16 Dec 2026 02:32:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417152; x=1798021952;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=327hEtYOYZZf5GU5mQ6vBn3Glv4VHjhmiZmiO7nXpx4=;
        b=kpnGPe7eN8snbfN4TKiwi8SqvTL8aj3SCZ+SW0jAnoyQaYSu3fDRig/W9p75e8zXpH
         hehpbbD8VE6kqAuGHSuF1mPb686cMpOecXmEaIr4O96RfwEUVdlwejuhCr9RKxHrioKr
         5C3FTA1CIeWlPkWNoHMWsfyi8JYOgYXROx4+Q0nVYL6ukrsmAT2Thu9YIv1qMpPU0H8t
         /PZB+gx6QFSumV9/hhkIgqGwQhN3cKAO3c75KICF074IQ6X9KdpQHAFe99n9I7iEym7+
         1HxL2QDRenVUFjHvPp9jmoKz1Q6aQZ0pC7s/JkUdyfqqBnYCx3FTq/N4/ea8C/TisMWA
         DAag==
X-Forwarded-Encrypted: i=1; AL+hErGRboJ4kI9wjf4jWyt5LsRCuwoVt4LVr9+yiQ5rcd3IrC4FC3AIgHwm9XsHxVmNgKP5S6UqccfyJdtcFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHP3jGmoA28brkj9RjtcX4l0V6b81PiXnpTzdM21S4ISHC/LA2G
	IDexnxOy4Ep1AcLK32zds2Zw60ai3UTrPmNd6UKo0ZdGwk1FUNVUkHEdus5mEGHvgT5sAMltt7f
	lQfSfcw22hGjFF2uj4cmEC6KxSQMel/Rbgoev4lM1Qw98FWNpEHT98EM422E=
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1345:b0:6da:9dae:a2a with SMTP id
 006d021491bc7-71f6a6f02b4mr1928536eaf.55.1797417151878; Wed, 16 Dec 2026
 02:32:31 -0800 (PST)
Date: Wed, 16 Dec 2026 02:32:31 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2268bf.4d0c2b3a.33b95a.0004.GAE@google.com>
Subject: [syzbot] [ocfs2?] [nbd?] possible deadlock in ocfs2_read_blocks (3)
From: syzbot <syzbot+371d4f1101c757fd93f9@syzkaller.appspotmail.com>
To: axboe@kernel.dk, edumazet@google.com, heming.zhao@suse.com, 
	jlbec@evilplan.org, josef@toxicpanda.com, joseph.qi@linux.alibaba.com, 
	kartikey406@gmail.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mark@fasheh.com, nbd@other.debian.org, 
	ocfs2-devel@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    0c2bc7e77f8a Linux 7.4-rc7
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=12f7dd6d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=241ed059340ca5cc
dashboard link: https://syzkaller.appspot.com/bug?extid=371d4f1101c757fd93f9
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/f97113262c7d/disk-0c2bc7e7.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/5479149eb6d2/vmlinux-0c2bc7e7.xz
kernel image: https://storage.googleapis.com/syzbot-assets/d36decea9ee8/bzImage-0c2bc7e7.xz

The issue was bisected by AI to:

commit 9280e6edf65662b6aafc8b704ad065b54c08b519
Author: Deepanshu Kartikey <kartikey406@gmail.com>
Date:   Sun Jun 21 23:52:55 2026 +0000

    nbd: don't warn when reclassifying a busy socket lock

reasoning:      https://syzkaller.appspot.com/ai_job?id=1252b022-e717-4145-a100-954311b327b8

AI-generated root cause summary:
Lockdep reports a 13-step circular locking dependency during `ocfs2_mknod()`
when `ocfs2_read_blocks()` acquires `&oi->ip_io_mutex` while holding
`&journal->j_trans_barrier`, which is actually ocfs2's normal lock order. The
reverse path exists only because `dquot->dq_lock` shares a single lockdep class
across all filesystems while `ext4` (`ext4_release_dquot()`) orders `sb_internal
-> dq_lock` and `ocfs2` (`ocfs2_acquire_dquot()`) orders `dq_lock ->
sb_internal`, combined with `nbd` linking block queue I/O to `sk_lock-AF_INET`
and `mm->mmap_lock`. Because a `struct dquot` is bound to a single superblock
and cannot cross between ext4 and ocfs2, this cycle is a lockdep false positive
rather than a real runtime deadlock.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=371d4f1101c757fd93f9

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+371d4f1101c757fd93f9@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")

JBD2: Ignoring recovery information on journal
ocfs2: Mounting device (7,4) on (node local, slot 0) with ordered data mode.
======================================================
WARNING: possible circular locking dependency detected
syzkaller #0 Tainted: G             L     
------------------------------------------------------
syz.4.3608/17839 is trying to acquire lock:
ffff88804fd23fd0 (&oi->ip_io_mutex){+.+.}-{4:4}, at: ocfs2_read_blocks+0x1ef/0x14c0 fs/ocfs2/buffer_head_io.c:231

but task is already holding lock:
ffff8880535bc4e0 (&journal->j_trans_barrier){.+.+}-{4:4}, at: ocfs2_start_trans+0x3a9/0x6f0 fs/ocfs2/journal.c:379

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #12 (&journal->j_trans_barrier){.+.+}-{4:4}:
       down_read+0x45/0x320 kernel/locking/rwsem.c:1574
       ocfs2_start_trans+0x3a9/0x6f0 fs/ocfs2/journal.c:379
       ocfs2_block_group_alloc fs/ocfs2/suballoc.c:801 [inline]
       ocfs2_reserve_suballoc_bits+0x7b7/0x4850 fs/ocfs2/suballoc.c:950
       ocfs2_reserve_new_metadata_blocks+0x415/0x9a0 fs/ocfs2/suballoc.c:1100
       ocfs2_expand_inline_dir fs/ocfs2/dir.c:3037 [inline]
       ocfs2_extend_dir+0xd35/0x4b60 fs/ocfs2/dir.c:3399
       ocfs2_prepare_dir_for_insert+0x339d/0x51a0 fs/ocfs2/dir.c:4517
       ocfs2_mknod+0x864/0x2190 fs/ocfs2/namei.c:298
       ocfs2_mkdir+0x180/0x430 fs/ocfs2/namei.c:661
       vfs_mkdir+0x411/0x660 fs/namei.c:5428
       filename_mkdirat+0x284/0x550 fs/namei.c:5461
       __do_sys_mkdirat fs/namei.c:5482 [inline]
       __se_sys_mkdirat+0x35/0x150 fs/namei.c:5479
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #11 (sb_internal#4){.+.+}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read_freezable include/linux/percpu-rwsem.h:83 [inline]
       __sb_start_write include/linux/fs/super.h:19 [inline]
       sb_start_intwrite include/linux/fs/super.h:177 [inline]
       ocfs2_start_trans+0x2a7/0x6f0 fs/ocfs2/journal.c:377
       ocfs2_simple_size_update+0xd6/0x4a0 fs/ocfs2/file.c:343
       ocfs2_extend_local_quota_file fs/ocfs2/quota_local.c:1161 [inline]
       ocfs2_create_local_dquot+0x6e1/0x1aa0 fs/ocfs2/quota_local.c:1267
       ocfs2_acquire_dquot+0x82c/0xb70 fs/ocfs2/quota_global.c:897
       dqget+0x725/0xbd0 fs/quota/dquot.c:1018
       ocfs2_setattr+0xc48/0x1d60 fs/ocfs2/file.c:1270
       notify_change+0xbba/0xea0 fs/attr.c:556
       chown_common+0x45e/0x6e0 fs/open.c:825
       vfs_fchown fs/open.c:890 [inline]
       ksys_fchown+0xe9/0x160 fs/open.c:902
       __do_sys_fchown fs/open.c:907 [inline]
       __se_sys_fchown fs/open.c:905 [inline]
       __x64_sys_fchown+0x7a/0x90 fs/open.c:905
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #10 (&dquot->dq_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       dquot_release+0x66/0x610 fs/quota/dquot.c:559
       ext4_release_dquot+0x3eb/0x6c0 fs/ext4/ext4_jbd2.h:-1
       quota_release_workfn+0x36a/0x5f0 fs/quota/dquot.c:883
       process_one_work kernel/workqueue.c:3512 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #9 (sb_internal){++++}-{0:0}:
       percpu_down_write+0x4f/0x330 kernel/locking/percpu-rwsem.c:232
       sb_wait_write fs/super.c:1977 [inline]
       freeze_super+0x8d9/0x11c0 fs/super.c:2260
       fs_super_freeze fs/super.c:1452 [inline]
       fs_bdev_freeze+0x29c/0x500 fs/super.c:1530
       bdev_freeze+0x14f/0x2f0 block/bdev.c:318
       ext4_force_shutdown+0x2d8/0x540 fs/ext4/ioctl.c:835
       ext4_ioctl_shutdown fs/ext4/ioctl.c:878 [inline]
       __ext4_ioctl fs/ext4/ioctl.c:1915 [inline]
       ext4_ioctl+0x24d3/0x4ba0 fs/ext4/ioctl.c:1959
       vfs_ioctl fs/ioctl.c:52 [inline]
       __do_sys_ioctl fs/ioctl.c:598 [inline]
       __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #8 (sb_pagefaults){++++}-{0:0}:
       percpu_down_read_internal include/linux/percpu-rwsem.h:53 [inline]
       percpu_down_read_freezable include/linux/percpu-rwsem.h:83 [inline]
       __sb_start_write+0x5d/0x1e0 include/linux/fs/super.h:19
       sb_start_pagefault include/linux/fs/super.h:159 [inline]
       ext4_page_mkwrite+0x1fe/0x1470 fs/ext4/inode.c:7991
       do_page_mkwrite+0x147/0x310 mm/memory.c:3908
       do_shared_fault mm/memory.c:6215 [inline]
       do_fault mm/memory.c:6277 [inline]
       do_pte_missing+0x70f/0x3570 mm/memory.c:4800
       handle_pte_fault mm/memory.c:6692 [inline]
       __handle_mm_fault mm/memory.c:6844 [inline]
       handle_mm_fault+0x1807/0x2f80 mm/memory.c:7011
       do_user_addr_fault+0x7f6/0x1480 arch/x86/mm/fault.c:1394
       handle_page_fault arch/x86/mm/fault.c:1483 [inline]
       exc_page_fault+0x6a/0xc0 arch/x86/mm/fault.c:1536
       asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:595

-> #7 (&mm->mmap_lock){++++}-{4:4}:
       __might_fault+0xcb/0x130 mm/memory.c:7602
       _copy_from_iter+0x100/0x1680 lib/iov_iter.c:271
       copy_from_iter include/linux/uio.h:236 [inline]
       copy_from_iter_full include/linux/uio.h:253 [inline]
       skb_do_copy_data_nocache include/net/sock.h:2346 [inline]
       skb_copy_to_page_nocache include/net/sock.h:2372 [inline]
       tcp_sendmsg_locked+0x244e/0x57c0 net/ipv4/tcp.c:1324
       tcp_sendmsg+0x2f/0x50 net/ipv4/tcp.c:1467
       sock_sendmsg_nosec+0x10f/0x190 net/socket.c:799
       __sock_sendmsg net/socket.c:816 [inline]
       sock_write_iter+0x2de/0x3e0 net/socket.c:1267
       new_sync_write fs/read_write.c:575 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:667
       ksys_write+0x150/0x270 fs/read_write.c:719
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #6 (sk_lock-AF_INET){+.+.}-{0:0}:
       lock_sock_nested+0x41/0x100 net/core/sock.c:3914
       lock_sock include/net/sock.h:1717 [inline]
       inet_shutdown+0x6a/0x390 net/ipv4/af_inet.c:913
       nbd_mark_nsock_dead+0x2cb/0x550 drivers/block/nbd.c:319
       recv_work+0x1d14/0x1e30 drivers/block/nbd.c:1030
       process_one_work kernel/workqueue.c:3512 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #5 (&nsock->tx_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_handle_cmd drivers/block/nbd.c:1143 [inline]
       nbd_queue_rq+0x373/0xff0 drivers/block/nbd.c:1207
       blk_mq_dispatch_rq_list+0x499/0x1990 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xd36/0x1580 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x190 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x167/0x2f0 block/blk-mq.c:2556
       process_one_work kernel/workqueue.c:3512 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #4 (&cmd->lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       nbd_queue_rq+0xc1/0xff0 drivers/block/nbd.c:1199
       blk_mq_dispatch_rq_list+0x499/0x1990 block/blk-mq.c:2141
       __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
       blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
       __blk_mq_sched_dispatch_requests+0xd36/0x1580 block/blk-mq-sched.c:307
       blk_mq_sched_dispatch_requests+0xd7/0x190 block/blk-mq-sched.c:329
       blk_mq_run_work_fn+0x167/0x2f0 block/blk-mq.c:2556
       process_one_work kernel/workqueue.c:3512 [inline]
       process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
       worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
       kthread+0x38b/0x480 kernel/kthread.c:436
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #3 (set->srcu){.+.+}-{0:0}:
       srcu_lock_sync include/linux/srcu.h:261 [inline]
       __synchronize_srcu+0xca/0x2f0 kernel/rcu/srcutree.c:1662
       elevator_switch+0x1e8/0x7b0 block/elevator.c:576
       elevator_change+0x2fa/0x480 block/elevator.c:681
       elevator_set_default+0x375/0x440 block/elevator.c:754
       blk_register_queue+0x404/0x4f0 block/blk-sysfs.c:992
       __add_disk+0x6b8/0xdb0 block/genhd.c:531
       add_disk_fwnode+0x100/0x3a0 block/genhd.c:600
       add_disk include/linux/blkdev.h:799 [inline]
       nbd_dev_add+0x733/0xb60 drivers/block/nbd.c:2027
       nbd_init+0x168/0x1f0 drivers/block/nbd.c:2744
       do_one_initcall+0x250/0x870 init/main.c:1432
       do_initcall_level+0x10a/0x1a0 init/main.c:1494
       do_initcalls+0x59/0xa0 init/main.c:1510
       kernel_init_freeable+0x29d/0x3e0 init/main.c:1745
       kernel_init+0x22/0x1d0 init/main.c:1635
       ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
       ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

-> #2 (&q->elevator_lock){+.+.}-{4:4}:
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       elevator_change+0x1af/0x480 block/elevator.c:679
       elv_iosched_store+0x50e/0x630 block/elevator.c:831
       queue_attr_store+0x207/0x2b0 block/blk-sysfs.c:906
       kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
       new_sync_write fs/read_write.c:575 [inline]
       vfs_write+0x612/0xba0 fs/read_write.c:667
       ksys_write+0x150/0x270 fs/read_write.c:719
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #1 (&q->q_usage_counter(io)#17){++++}-{0:0}:
       bio_queue_enter block/blk.h:95 [inline]
       blk_mq_submit_bio+0x7c6/0x2eb0 block/blk-mq.c:3149
       __submit_bio_noacct_mq block/blk-core.c:755 [inline]
       submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
       ocfs2_read_blocks+0x859/0x14c0 fs/ocfs2/buffer_head_io.c:326
       ocfs2_read_inode_block_full fs/ocfs2/inode.c:2005 [inline]
       ocfs2_read_inode_block+0xe0/0x190 fs/ocfs2/inode.c:2017
       ocfs2_get_clusters+0x341/0xc00 fs/ocfs2/extent_map.c:625
       ocfs2_extent_map_get_blocks+0x202/0x6a0 fs/ocfs2/extent_map.c:678
       ocfs2_read_virt_blocks+0x283/0x9c0 fs/ocfs2/extent_map.c:1001
       ocfs2_read_dir_block fs/ocfs2/dir.c:540 [inline]
       ocfs2_find_entry_el fs/ocfs2/dir.c:863 [inline]
       ocfs2_find_entry+0x3d0/0x15f0 fs/ocfs2/dir.c:1274
       ocfs2_find_files_on_disk+0xe0/0x340 fs/ocfs2/dir.c:2191
       ocfs2_lookup_ino_from_name+0x52/0x100 fs/ocfs2/dir.c:2213
       _ocfs2_get_system_file_inode fs/ocfs2/sysfile.c:133 [inline]
       ocfs2_get_system_file_inode+0x32f/0x810 fs/ocfs2/sysfile.c:110
       ocfs2_init_global_system_inodes+0x318/0x6e0 fs/ocfs2/super.c:462
       ocfs2_initialize_super fs/ocfs2/super.c:2217 [inline]
       ocfs2_fill_super+0x471a/0x6a40 fs/ocfs2/super.c:994
       get_tree_bdev_flags+0x436/0x500 fs/super.c:1821
       vfs_get_tree+0x92/0x2a0 fs/super.c:1881
       fc_mount fs/namespace.c:1282 [inline]
       do_new_mount_fc fs/namespace.c:3941 [inline]
       do_new_mount+0x325/0xb00 fs/namespace.c:4017
       do_mount fs/namespace.c:4381 [inline]
       __do_sys_mount fs/namespace.c:4608 [inline]
       __se_sys_mount+0x31d/0x420 fs/namespace.c:4585
       do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
       do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
       entry_SYSCALL_64_after_hwframe+0x77/0x7f

-> #0 (&oi->ip_io_mutex){+.+.}-{4:4}:
       check_prev_add kernel/locking/lockdep.c:3209 [inline]
       check_prevs_add kernel/locking/lockdep.c:3328 [inline]
       validate_chain kernel/locking/lockdep.c:3952 [inline]
       __lock_acquire+0x164c/0x2de0 kernel/locking/lockdep.c:5288
       lock_acquire+0x115/0x350 kernel/locking/lockdep.c:5942
       __mutex_lock_common kernel/locking/mutex.c:646 [inline]
       __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
       ocfs2_read_blocks+0x1ef/0x14c0 fs/ocfs2/buffer_head_io.c:231
       ocfs2_read_block fs/ocfs2/buffer_head_io.h:52 [inline]
       ocfs2_read_group_descriptor fs/ocfs2/suballoc.c:419 [inline]
       ocfs2_search_chain+0x2ad/0x1e50 fs/ocfs2/suballoc.c:1931
       ocfs2_claim_suballoc_bits+0x901/0x1f40 fs/ocfs2/suballoc.c:2135
       ocfs2_claim_new_inode+0x37b/0x820 fs/ocfs2/suballoc.c:2433
       ocfs2_mknod_locked+0x10e/0x290 fs/ocfs2/namei.c:639
       ocfs2_mknod+0x1104/0x2190 fs/ocfs2/namei.c:384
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

other info that might help us debug this:

Chain exists of:
  &oi->ip_io_mutex --> sb_internal#4 --> &journal->j_trans_barrier

 Possible unsafe locking scenario:

       CPU0                    CPU1
       ----                    ----
  rlock(&journal->j_trans_barrier);
                               lock(sb_internal#4);
                               lock(&journal->j_trans_barrier);
  lock(&oi->ip_io_mutex);

 *** DEADLOCK ***

locks held by syz.4.3608/17839: 8, on CPU#1:
 #0: ffff8880520ae478 (sb_writers#24){.+.+}-{0:0}, at: mnt_want_write+0x41/0x90 fs/namespace.c:531
 #1: ffff88804fd25da0 (&type->i_mutex_dir_key#14){++++}-{4:4}, at: inode_lock include/linux/fs.h:1029 [inline]
 #1: ffff88804fd25da0 (&type->i_mutex_dir_key#14){++++}-{4:4}, at: lookup_open+0x246/0x1ae0 fs/namei.c:4468
 #2: ffff88804fd241a0 (&ocfs2_sysfile_lock_key[INODE_ALLOC_SYSTEM_INODE]){+.+.}-{4:4}, at: inode_lock include/linux/fs.h:1029 [inline]
 #2: ffff88804fd241a0 (&ocfs2_sysfile_lock_key[INODE_ALLOC_SYSTEM_INODE]){+.+.}-{4:4}, at: ocfs2_reserve_suballoc_bits+0x170/0x4850 fs/ocfs2/suballoc.c:904
 #3: ffff88804fd209a0 (&ocfs2_sysfile_lock_key[EXTENT_ALLOC_SYSTEM_INODE]){+.+.}-{4:4}, at: inode_lock include/linux/fs.h:1029 [inline]
 #3: ffff88804fd209a0 (&ocfs2_sysfile_lock_key[EXTENT_ALLOC_SYSTEM_INODE]){+.+.}-{4:4}, at: ocfs2_reserve_suballoc_bits+0x170/0x4850 fs/ocfs2/suballoc.c:904
 #4: ffff88804fd179a0 (&ocfs2_sysfile_lock_key[LOCAL_ALLOC_SYSTEM_INODE]){+.+.}-{4:4}, at: inode_lock include/linux/fs.h:1029 [inline]
 #4: ffff88804fd179a0 (&ocfs2_sysfile_lock_key[LOCAL_ALLOC_SYSTEM_INODE]){+.+.}-{4:4}, at: ocfs2_reserve_local_alloc_bits+0x11f/0x2680 fs/ocfs2/localalloc.c:636
 #5: ffff8880520ae668 (sb_internal#4){.+.+}-{0:0}, at: ocfs2_mknod+0xf07/0x2190 fs/ocfs2/namei.c:364
 #6: ffff8880535bc4e0 (&journal->j_trans_barrier){.+.+}-{4:4}, at: ocfs2_start_trans+0x3a9/0x6f0 fs/ocfs2/journal.c:379
 #7: ffff88807b572950 (jbd2_handle#2){.+.+}-{0:0}, at: start_this_handle+0x1fb0/0x21f0 fs/jbd2/transaction.c:444

stack backtrace:
CPU: 1 UID: 0 PID: 17839 Comm: syz.4.3608 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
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
 __mutex_lock_common kernel/locking/mutex.c:646 [inline]
 __mutex_lock+0x197/0x15a0 kernel/locking/mutex.c:821
 ocfs2_read_blocks+0x1ef/0x14c0 fs/ocfs2/buffer_head_io.c:231
 ocfs2_read_block fs/ocfs2/buffer_head_io.h:52 [inline]
 ocfs2_read_group_descriptor fs/ocfs2/suballoc.c:419 [inline]
 ocfs2_search_chain+0x2ad/0x1e50 fs/ocfs2/suballoc.c:1931
 ocfs2_claim_suballoc_bits+0x901/0x1f40 fs/ocfs2/suballoc.c:2135
 ocfs2_claim_new_inode+0x37b/0x820 fs/ocfs2/suballoc.c:2433
 ocfs2_mknod_locked+0x10e/0x290 fs/ocfs2/namei.c:639
 ocfs2_mknod+0x1104/0x2190 fs/ocfs2/namei.c:384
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
RIP: 0033:0x7f3b4b1a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f3b4bfe4028 EFLAGS: 00000246 ORIG_RAX: 0000000000000101
RAX: ffffffffffffffda RBX: 00007f3b4b435fa0 RCX: 00007f3b4b1a9c99
RDX: 0000000000000042 RSI: 00002000000057c0 RDI: ffffffffffffff9c
RBP: 00007f3b4b23b203 R08: 0000000000000000 R09: 0000000000000000
R10: 00000000000001ff R11: 0000000000000246 R12: 0000000000000000
R13: 00007f3b4b436038 R14: 00007f3b4b435fa0 R15: 00007ffc9c0190c8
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
