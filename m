Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660874;
	b=OGqer/wZvCMmUtR9BiqVyL7TjULzovgVbTbdmz+py3sH/HLJXYJXTWFBucu5QzdCEpSl
	 ZvaCq0ckJGctEaAUTgXcAbEQuq2SCqf/VfxHWhcxJ+mcqiFXEuvtjQAx6QRmPnVVRZYMl
	 KCqJxblyjxw/+XohUvhTPkwUXG0RKC4iDtjqgpdvYn+nyjFrIasL1Q+163xqVrV+ErJtj
	 zizY5wg0gqEUrRKHrQIQdV5oIATmflLoPdU/irz4REuq6rlF87sdpkIjLX4YzedI8oo7o
	 tY0wkeIYE2WGIHVoC2S7TH+BK2OLQpwFjrYoIajf80hJspHMyTXmIefTpEGsI297q4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hygfcK8KYQ+7lZy4/xERjK9clXe0vHyjcM5DoAa2fSA=;
	b=UwgNc5o4YGQy+m/RcAdCt18El8fCAJcIDDOou2XZMQZ8pS3g3bgNdVO6M+80J7C0M9ag
	 UZLSRswl2+vuoFVBzgO5zbTz8uj+MHHFCi38leYuyijbNPkobrAxuTnkVbqvWniWJCk3x
	 hBjIsj740vWxMPN0S9nh1oSY3OIe8YbiExgleRfjPWGuxzYi0F1aTk165TOxN7nHwAnmf
	 ndmiichLeltJsimXGT1k1cp3it5UJhgXD8wNFyf1byPhUfUyR41gvbgbAAxIdMi2fUN+F
	 7VgJULZLR4sHf1ggzNaT6rY8Vp1iWVjmY3RqugHsRmPOa779WSeJ5str5Bjq8zRVSZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4eWlAV8;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206DD606A32D
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 06:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4eWlAV8
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f596e11047so318395ad.0
        for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 22:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797660873; x=1798265673; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hygfcK8KYQ+7lZy4/xERjK9clXe0vHyjcM5DoAa2fSA=;
        b=f4eWlAV8rmdkb78OcDWDIMgiGIGLegoqnI30sIKAk6VvsoXqnCLSRwu7orbOJhKsYT
         sAOxgmKlDg6L33ATACPcSfYIt0uHjB88t3eu+6Z55n39cU+8NKNpHeAko5DhsslxPez+
         cwc6g7JOnTsVghsazP3N+rQmEJacjWjW0S8O/bO28D+aTNjl0W73kwhPVu3y5bMN91eg
         3geu05wcLJyOfmy76yjwjyOR9p64POSe8qoImkfrwUhkzbsFY7mSkJVhjGXWVT0vtXXf
         gxpAAJ9OqJQm3cXyHQK2rDu+JcH2GLZZ03OwaWjqjasiKCARGdZnWlJqc6CZ5LTpseIp
         0MIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660873; x=1798265673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hygfcK8KYQ+7lZy4/xERjK9clXe0vHyjcM5DoAa2fSA=;
        b=MoPzWJwMwqt/vG2an0wrvC33NATLxKH7+LZmtQmBe7FIVkAb/sSQ38LLyrm4gitVD8
         jF72Wsq3wIE9rMOVlhWDxsEKFNJl/8FVaHNcpq9nKm9e8YG9BN8gjBJo8sHovQdjanes
         0b+lOBvr8AAxRRMzan0x6P0GsxpR+8W1HqCgLsKWorattCfQJmIPsedX9KpOPzxgl0i9
         7C4IBLfnhQcbwWSZWfKbMCK9O8LtTuntUn252hXDZ63PAEqNJrUNf0KFPwpuzUcmb2iI
         zN6FV+eQ/bx2jB07kTvYQOgxQwo6cM2NDxSF6ShBuT/OoryHa7DgUbMa4aIOW1I9WrPs
         oHlg==
X-Gm-Message-State: AB4q+uH7KP8p+dq6viSIF5cqbjFNKbvw7BzoEI+vh0gBRlmWby3jTn25
	BUqUQmbRPTpyDtbw8TE1FLGiOLzKR5IV9NK9OvTngycVH9wM/dnLjZFC
X-Gm-Gg: AZFdTZep4HoYciHbxADkeySKrdYHfoDzZfBkZ7ANuREkVqlg7mF3q4oN6uYWTVRDZHC
	JQFApaUefIwM2WtEJpynub747H66/nzrB3vRUvaYJYutI0B/hb9a/EAJtzYXPyPDppK6PJgml8t
	btHNJ9ISWlGXLUGEQWekm0HbKShoEtMEyrykCuGo8t9jOmG+y0T7xdhoZlJ8qelw58fdg3rwQmS
	7z+PHy6oHOBNUfBUWMARZKpX+TOq3jiFawQjV+HIjIJ1mmDvdOaPb05wK+C3hhMHWlZiVfdfHlz
	bTkrsyZHCX6/0T9nd/L5Aoyj4iBw1yIkciQ69nb7CGqUI/JNKSzEyzQ3nMCveeTFp1wiwy+EQzg
	+Z+tQZhBffKSJW6bZqTxJosLf4XgMumUAicSUtiUPb6J84bIt2Y6ZLrfhXov7JKncRa+Br/C8r1
	bK++qQWCx02m8plmsWXszq+ZBUaSTlvoFqXNcNhtnMh8/jiUGB7Q8YqxfLha9YQJTMyMeclPQMA
	++hsgJYkJfhxjq269279k6Onntbkd7OVcxuqkv5BKLQ7hOded+OiJcUAYZATcTfRRBSmSPw6D6i
	ZJ1gl3f5Tq5plS76B1bQzBJ9brydXGZ+t/QG2tJbLLA2Tu1LcgJ2jhfVmracJols/sVSvY59MS+
	4mP5cH8svYZOnq8veW2TBRb43lksVNBkJYG1szrifSYHRc79hGk1vP6Ukk7Y=
X-Received: by 2002:a17:903:98f:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f590d44603mr5484175ad.16.1797660872929;
        Fri, 18 Dec 2026 22:14:32 -0800 (PST)
Received: from r2fuzz.b903.lab ([75.127.12.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm482207b3a.7.2026.12.18.22.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:14:32 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] ocfs2: JBD2 credit exhaustion in ocfs2_add_refcount_flag() aborts journal on copy_file_range()
Date: Sat, 19 Dec 2026 14:14:26 +0800
Message-Id: <20261219061426.3847801-1-cucdylandeng@gmail.com>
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

We found a reproducible JBD2 transaction credit under-allocation in
ocfs2_add_refcount_flag() (fs/ocfs2/refcounttree.c:3706-3781). On a
clean mkfs.ocfs2 volume with refcount enabled and zero fault injection
or on-disk corruption, splitting an extent via copy_file_range() /
FICLONERANGE when the data extent tree needs to grow triggers
WARN_ON_ONCE(jbd2_handle_buffer_credits(handle) <= 0), fails with
errcode -28 (-ENOSPC), aborts the journal, and forces the filesystem
read-only.

Root Cause Analysis (Mainline 7.4.0-rc6-g07aa4b02beee)
------------------------------------------------------

In ocfs2_add_refcount_flag() (fs/ocfs2/refcounttree.c:3716-3756):

    int credits = 1, ref_blocks = 0;
    ...
    /* We need to be able to handle at least an extent tree split. */
    ref_blocks = ocfs2_extend_meta_needed(data_et->et_root_el);

    ret = ocfs2_calc_refcount_meta_credits(inode->i_sb,
                                           ref_ci, ref_root_bh,
                                           p_cluster, num_clusters,
                                           &ref_blocks, &credits);
    ...
    handle = ocfs2_start_trans(osb, credits);
    ...
    ret = ocfs2_mark_extent_refcounted(inode, data_et, handle,
                                       cpos, num_clusters, p_cluster,
                                       meta_ac, dealloc);

Line 3721 properly reserves metadata blocks via
ocfs2_extend_meta_needed(data_et->et_root_el) in case
ocfs2_mark_extent_refcounted() splits an extent and grows `data_et`.
However, unlike ocfs2_lock_refcount_allocators() (line 2914),
ocfs2_add_refcount_flag() never adds
ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el) to `credits`.

It starts a transaction with only 3 credits (`credits = 1` plus 2 credits
from ocfs2_calc_refcount_meta_credits() for a newly attached refcount
tree). In a fresh JBD2 transaction where `jh->b_modified` is 0 on the
metadata buffers, once splitting `data_et` reaches a full extent list
(l_next_free_rec == l_count) and enters ocfs2_grow_tree()
(ocfs2_shift_tree_depth() at l_tree_depth == 0 or ocfs2_add_branch() at
l_tree_depth >= 1), claiming a metadata block and dirtying the new extent
block plus the modified tree blocks consumes >= 4 credits, triggering
jbd2_journal_dirty_metadata() WARNING and aborting the journal.

Reproduction (Mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
----------------------------------------------------------

1. Format a clean 32M volume with blocksize 1024 and refcount enabled:
   mkfs.ocfs2 -F -b 1024 -C 4K -N 1 -J size=4M -M local \
     --fs-features=local,refcount,xattr img.raw
   mount -o heartbeat=none /dev/loop0 /mnt
2. Create `src` with 51 non-adjacent extents (= ocfs2_extent_recs_per_inode(1024)
   at l_tree_depth == 0): 8192 bytes at offset 0 (rec[0], 2 clusters) plus
   50 non-contiguous 4096-byte writes at offsets (2*i + 1) * 4096, i = 1..50;
   fsync(src).
3. Clone rec[1] (offset 3*4096, 4096 bytes) into `dst` at offset 0 via
   copy_file_range() to attach a shared refcount tree without splitting an
   extent.
4. Call syncfs(src) to commit the running JBD2 transaction so `b_modified`
   resets on metadata buffers.
5. Call copy_file_range(src, 0, dst, 4096, 4096, 0) to split rec[0].
   `copy_file_range()` fails with -30 (EROFS) and logs:

[   12.238587] ------------[ cut here ]------------
[   12.238591] WARNING: fs/jbd2/transaction.c:1598 at jbd2_journal_dirty_metadata+0xa4e/0xe80, CPU#0: repro_case33/344
[   12.245182] Modules linked in:
[   12.246540] CPU: 0 UID: 0 PID: 344 Comm: repro_case33 Not tainted 7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
[   12.253670] RIP: 0010:jbd2_journal_dirty_metadata (fs/jbd2/transaction.c:1598 (discriminator 1))
[   12.289247]  <TASK>
[   12.290245]  ocfs2_journal_dirty (fs/ocfs2/journal.c:846)
[   12.297775]  ocfs2_grow_tree (fs/ocfs2/alloc.c:1476 fs/ocfs2/alloc.c:1608)
[   12.300704]  ocfs2_split_and_insert (fs/ocfs2/alloc.c:4990)
[   12.330256]  ocfs2_split_extent (fs/ocfs2/alloc.c:5172)
[   12.342631]  ocfs2_change_extent_flag (fs/ocfs2/alloc.c:5269)
[   12.350740]  ocfs2_add_refcount_flag (fs/ocfs2/refcounttree.c:2410 fs/ocfs2/refcounttree.c:3753)
[   12.358840]  ocfs2_reflink_remap_extent (fs/ocfs2/refcounttree.c:4613)
[   12.371621]  ocfs2_reflink_remap_blocks (fs/ocfs2/refcounttree.c:4740)
[   12.379893]  ocfs2_remap_file_range (fs/ocfs2/file.c:2788)
[   12.385910]  vfs_copy_file_range (fs/read_write.c:1581)
[   12.391168]  __do_sys_copy_file_range (fs/read_write.c:1664)
[   12.400676]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   12.402285]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   12.430767]  </TASK>
[   12.431739] ---[ end trace 0000000000000000 ]---
[   12.433683] (repro_case33,344,0):ocfs2_journal_dirty:852 ERROR: jbd2_journal_dirty_metadata failed: handle type 0 started at line 0, credits 3/0 errcode -28. Aborting transaction and journal.
[   12.433691] Aborting journal on device loop0-19.
[   12.433871] (repro_case33,344,0):__ocfs2_journal_access:738 ERROR: Error -30 getting 1 access to buffer!
...
[   12.434110] OCFS2: File system is now read-only.

(Also observed in linux-next fuzzing hitting ocfs2_add_branch() via
ocfs2_grow_tree() with the exact same `credits 3/0 errcode -28` failure.)

Fix Discussion
--------------

Initialize `credits = ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el)`
in ocfs2_add_refcount_flag() instead of `credits = 1` (since
ocfs2_calc_extend_credits() already accounts for the root_el / dinode
update as well as suballocator and extent-block updates), or use
ocfs2_lock_refcount_allocators(..., &meta_ac, NULL, &credits) with
`credits = 0` as ocfs2_add_refcounted_extent() (line 3932) does.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
