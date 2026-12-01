Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119659;
	b=JkwH4gBbWp6JV7mwxp6JaM1mGMiTgUPvaSyHBp1NRuE33pkBakWhQ+VBYTLFl9EQSM+f
	 8TdldAg+A4ddsO2TpdSMyCN/kN7ZuBa6zlheZR5csecXuc5H8IJbFc0IlUTH3s0Z2YPHV
	 eOF8mx90epGOnethS9O9rdrUZnIni9CW138rNtRBL2UYG0NEwtT+KAU9MWbJXZCz8v2Ey
	 xJxlJDgcFCeL8hwTeGgUBTTuLZ59rhS9vtH13M5cXlEuepux0gzOYXMX3ObrjR4/JUaLj
	 zzupw5zG30StfOnbLmd9gx5bHWLXs2wGKWmAcswZzoFz5SOcoOlo1YEEjFICCaGErng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119659;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=seCz8ZwJYsJC+2DIhImcs1HmJRl7+YxzE2UTKDlM8ss=;
	b=Nd3AHXBtbj9Jv9R2DyHXrLhq7K6w2whCw8b16GpFJzfYR0xYJdf4SmkwFdD4rrKfhrpM
	 mh8XY7Gq4RYkWuSjdVaMz4fERZfnt3Lb0o/4zEjr3kDXhgo24/hkUHXqg3Hjg55oXHvVT
	 eyYsOIqZBAU2cbuCvm88KOqQIAXFTUD3lJwRlQVPTBFBMmpzAYkJuOMEwZtHeoap28JvT
	 oZKhcDDE9blWxS3bc0nr+bEwVUFloNxZ5yBZsH/t+GoIm3YQUW9nm8l1afSsWoGhiuFgi
	 T4Qi+eLXKkjWu3/jta58xWYA4Rfeyn+nlkMdbr6t57tnGGNynW+F/5OHl0dlaZd9cIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=iRf+16kX;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A02606A325
	for <ocfs2-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A02606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=iRf+16kX
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796119653; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=seCz8ZwJYsJC+2DIhImcs1HmJRl7+YxzE2UTKDlM8ss=;
	b=iRf+16kXm/2N7suTTbb4Tk6RwWkh/hkxzgW4BzZNEADi2PWbc3f2X1QCcPGn0bqA3R1Dknr78Cz/tPTA5j1EvAbJMeO9vRn4WkvsL3vhj0dJIpONqT7o7u89HkPgc/EfZn8QzDKwp1J8RW6QOCV27atScOGYKZSuG7pR7GL+Bek=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R341e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XFycgXy_1796119652;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XFycgXy_1796119652 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 18:07:32 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: hch@lst.de,
	Heming Zhao <heming.zhao@suse.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [RFC PATCH v14 00/10] migrate ocfs2 DIO from buffer_head to iomap
Date: Tue,  1 Dec 2026 18:07:14 +0800
Message-Id: <20261201100724.2909559-1-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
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

This patch set migrates ocfs2 Direct I/O (DIO) from the legacy buffer_head
path to iomap, so ocfs2 stops being a user of __blockdev_direct_IO() and
LEGACY_DIRECT_IO can be dropped.

Reads are served by ocfs2_iomap_begin() over ocfs2_map_blocks().  Writes
get a mapping of as many clusters as one struct iomap can describe,
allocate their whole contiguous range with a single ocfs2_add_inode_data()
call, and convert the unwritten extents at completion.  The kiocb is the
identity of the I/O across ->iomap_begin() and ->end_io(), so the unwritten
records and the append-DIO orphan entry belong to a specific write instead
of to a buffer_head.

It is based on commit e5aad2bdbbee (next-20261127).

v14 changelog:

Rebased onto next-20261127.  The rest are fixes from review of v13:

patch 2/10: the DIO read path calls __iomap_dio_rw() directly and so
bypassed generic_file_read_iter(), which updates atime for DIO.  Add
file_accessed() so relatime's 24h rule and strictatime's per-read update
are not lost, matching ext4 and xfs.

patch 7/10: a write that errors no longer converts its unwritten extents.
iomap keeps dio->size counting bios that failed at completion, and a short
write can leave the cluster tail unzeroed, so converting exposed stale
disk blocks and swallowed the error.  Leave the extents unwritten, drop
the zeroed folios and return the error, as ext4 and xfs do.  The orphan
pid is now a strict ownership token: every path that leaves the entry
zeroes it, and ocfs2_dio_clear_orphan() only removes the entry once i_size
covers the write or nothing is allocated beyond i_size, so a later write
cannot strand a failed write's excess clusters.

patch 8/10: the sub-page probe only checks the ends that are not page
aligned (a page-aligned end is fully covered) and skips the tail lookup
when it shares the head's block.  The rw_lock upgrade re-runs
ocfs2_prepare_inode_for_write() to refresh the inode and redo CoW across
the lock drop.  A demoted IOCB_NOWAIT write returns -EAGAIN before
kiocb_modified() dirties the inode.

patch 9/10: clear the folio dirty bit once the zeroed buffers are written
out, so a RWF_NOWAIT read does not see a clean folio as needing writeback.
The failure path still refreshes i_blocks and records the fsync
transaction.

patch 10/10: the buffered wait starts at min(pos, i_size), so an extending
write also waits on the cluster containing i_size, which
ocfs2_zero_extend() skips as unwritten while a dio is in flight.

patch 1/10, 3/10, 4/10, 5/10, 6/10: no functional change.

The overall design is as in v13:

patch 6/10 reworks the write context, the folio preparation and the
unwritten extent tracking for multi-cluster mappings.  Unwritten extents
become a range with an owner instead of one entry per cluster carrying a
physical address; the physical cluster is looked up at conversion time
with ocfs2_get_clusters_uncached().  The buffer_head path is ported onto
this and still maps one cluster per call, so behaviour is unchanged.

patch 7/10 switches the write path to iomap.
ocfs2_dio_wr_map_blocks() replaces ocfs2_dio_wr_get_block() and hands out
a mapping of as many clusters as one struct iomap can describe, up to
16MB, stopped at the first cluster of a different kind.  Completion
converts the recorded ranges and updates i_size.  The orphan add and
remove and the EOF gap zeroing move to ocfs2_file_write_iter(), where
inode_lock() serializes the writers and IOMAP_DIO_FORCE_WAIT makes an
extending write complete before the function returns.  The kiocb passed in
iomap_iter.private is the identity of the I/O, so the unwritten records
belong to a specific write.  ocfs2 no longer needs LEGACY_DIRECT_IO.

The mapping waits for unwritten records belonging to another dio before it
takes the re-write fast path, and the unwritten check distinguishes its own
records from a foreign one.  Those two arrive together: a completion that
fails part way has already converted clusters and dropped the locks but
still owns the records and is about to write the zeroed head/tail buffers
over them, so the fast path must not hand them out first.

Every path that falls back to generic_perform_write() upgrades the rw lock
to EX, including the -ENOTBLK / zero-length bounce inside the direct
branch.  Under coherency=buffered a PR lock lets another node write the
same range directly while this node does a read-modify-write in the page
cache.  The upgrade releases PR and takes EX as two requests, because a
single upgrade can deadlock in the cluster lock manager when two nodes
upgrade at once; the inode is re-prepared after the drop.

patch 8/10 keeps sub-page O_DIRECT overwrites of already-written blocks
direct.  v12.1 demoted every non-page-aligned write when
i_blocksize(inode) < PAGE_SIZE, which on 16K and 64K page kernels is every
ocfs2 volume, so all sub-page overwrites took an exclusive rw lock and
failed IOCB_NOWAIT.  Probe the partial blocks at the unaligned ends with a
no-create lookup and demote only for a hole, an unwritten extent, or an
extending write.  The probe runs after generic_write_checks() has resolved
O_APPEND and clamped the length and ocfs2_prepare_inode_for_write() has
refreshed the inode.

patch 9/10 writes the zeroed head/tail buffers out at mapping time.  They
can be wholly beyond i_size until completion, and
__block_write_full_folio() clears their dirty bit without submitting them,
so the zeroes never reach the disk and the converted cluster exposes stale
blocks.  Submit every buffer first and wait in a second pass, so a cluster
spanning many folios does not cost one round trip per folio.

patch 10/10 makes buffered writes wait for in-flight direct writes before
deferring zeroing and unwritten conversion to them.  A dio that fails or
ends short leaves the cluster unwritten while the buffered data sits in a
dirty folio, and it reads back as zeroes once that folio is evicted.

Two windows are left open deliberately:

 - ocfs2_page_mkwrite() still defers zeroing and unwritten conversion to an
   in-flight dio without waiting for it.  It holds no i_rwsem, and it is
   reachable through get_user_pages() from bio_iov_iter_get_pages() when
   the dio source buffer is an mmap of the same file, so a plain wait there
   would match the dio's own records and deadlock against itself.  Closing
   it needs a way to exclude the current task's own in-flight dio first.
 - a failed extending dio still leaves its orphan entry and the clusters it
   allocated beyond i_size for recovery.  The in-memory marker is kept so
   the next extending write recovers them, but an unlink before that still
   strands the inode until an unclean recovery.

--------------
# test report

Single node, o2cb cluster stack.

## ocfs2 testsuite

single_run-WIP.sh -d /dev/vdb (40G), mkfs -b 4k -C 16k -N 4
--fs-features=usrquota,grpquota, on this revision (next-20261127).

79 PASSED, 3 FAILED, total runtime 5963 seconds.  Two failures are
buildkernel data=writeback and data=ordered, both failing in 0-1 seconds
on a missing buildkernel log file, unrelated to the filesystem, as in the
pre-series baseline.  The third, xattr_test, fails identically on the base
next-20261127 kernel with this series removed (flistxattr ERANGE in the
-b 512 -C 4096 case), so it is not introduced by this series.

## xfstests

./check -E ocfs2.exclude <90 generic DIO tests>
mkfs -b 4k -C 16k -N 4 --fs-features=usrquota,grpquota

52 pass, 10 fail, 28 not run.  Per-test verdicts identical to the
pre-conversion baseline.  Failures: generic/091 generic/094 generic/219
generic/263 generic/326 generic/328 generic/521 generic/587 generic/617
generic/733 - all pre-existing.

Also run on a 1M cluster volume, so clustersize > PAGE_SIZE and the
head/tail folio paths actually execute: sub-cluster O_DIRECT zeroing reads
back from disk correctly, and four concurrent O_DIRECT writers over a
shared region complete without corruption.  A sub-page test on a 1K block
volume confirms written-block sub-page O_DIRECT overwrites stay direct and
a demoted IOCB_NOWAIT write returns -EAGAIN without touching mtime.

No WARNING, BUG or hung task in any run.  One lockdep report is seen during
generic/113, a mmap_lock -> ocfs2 inode cluster lock chain via
ocfs2_mmap_prepare()/ocfs2_fiemap(); it does not fail the test and is in
code this series does not change.

The DIO xfstests, 1M cluster and sub-page runs were done on the revision
carrying the write-path fixes, whose ocfs2 write code is identical to this
version; the ocfs2 testsuite above was run on this exact revision.

-------------
patchset history

v1 patch set:
https://lore.kernel.org/ocfs2-devel/20260724052559.15409-1-heming.zhao@suse.com/
v2 patch set:
https://lore.kernel.org/ocfs2-devel/20260727061802.18485-1-heming.zhao@suse.com/
v3 patch set:
https://lore.kernel.org/ocfs2-devel/20261018143319.22329-1-heming.zhao@suse.com/
v4 patch set:
https://lore.kernel.org/ocfs2-devel/20261103135605.22943-1-heming.zhao@suse.com/
v5 patch set:
https://lore.kernel.org/ocfs2-devel/20261105071930.16399-1-heming.zhao@suse.com/
v6 patch set:
https://lore.kernel.org/ocfs2-devel/20261115154013.9379-1-heming.zhao@suse.com/
v7 patch set:
https://lore.kernel.org/ocfs2-devel/20261118002050.9019-1-heming.zhao@suse.com/
v8 patch set:
https://lore.kernel.org/ocfs2-devel/20261119064029.11910-1-heming.zhao@suse.com/
v9 patch set:
https://lore.kernel.org/ocfs2-devel/20261120060014.12087-1-heming.zhao@suse.com/
v10 patch set:
https://lore.kernel.org/ocfs2-devel/20261124045501.10281-1-heming.zhao@suse.com/
v11 patch set:
https://lore.kernel.org/ocfs2-devel/20261124152623.7838-1-heming.zhao@suse.com/
v12 patch set:
https://lore.kernel.org/ocfs2-devel/20261125154626.22335-1-heming.zhao@suse.com/
v12.1 patch set:
https://lore.kernel.org/ocfs2-devel/20261127033313.9169-1-heming.zhao@suse.com/
v13 patch set:
https://lore.kernel.org/ocfs2-devel/20261130100203.383093-1-joseph.qi@linux.alibaba.com/

Heming Zhao (7):
  ocfs2: Add new ocfs2_map_blocks() to introduce iomap feature
  ocfs2: switch DIO read path from buffer_head to iomap
  ocfs2: add ocfs2_get_clusters_uncached()
  ocfs2: refactor ocfs2_lock_allocators() and add a dio variant
  ocfs2: record the fsync transaction when CoW makes clusters writable
  ocfs2: rework the direct write context for multi-cluster mappings
  ocfs2: switch dio write path from buffer_head to iomap

Joseph Qi (3):
  ocfs2: keep sub-page overwrites of written blocks on direct I/O
  ocfs2: write the dio zeroed head/tail buffers out before completion
  ocfs2: make buffered writes wait for in-flight direct writes

 fs/ocfs2/Kconfig        |    2 +-
 fs/ocfs2/aops.c         | 2262 ++++++++++++++++++++++++++++++++-------
 fs/ocfs2/aops.h         |   45 +-
 fs/ocfs2/extent_map.c   |   34 +-
 fs/ocfs2/extent_map.h   |    3 +
 fs/ocfs2/file.c         |  381 ++++++-
 fs/ocfs2/inode.h        |    8 +
 fs/ocfs2/mmap.c         |    3 +-
 fs/ocfs2/ocfs2.h        |   25 +-
 fs/ocfs2/refcounttree.c |    2 +
 fs/ocfs2/suballoc.c     |   50 +-
 fs/ocfs2/suballoc.h     |    5 +
 fs/ocfs2/super.c        |    3 +
 13 files changed, 2374 insertions(+), 449 deletions(-)

-- 
2.39.3

