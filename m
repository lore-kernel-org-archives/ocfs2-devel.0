Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222120;
	b=5gfptsqbA42Sb+JYBtscIEtcjCVfDkREjO4c9kzwreZWgf6aFZzHZJXR6Ez9g9zmcKbP
	 WkG8ot/EzHfZ7X6AA9PSwV+W81RB0oJcOGCJN+5C6/wT2mRiL945pQAlCjYcOtVCxWW7G
	 i1NhtoaqYf2ZYRXCx2j9zorit6B/J0If4dqyOkWiqiUrc2KMt5gmqz8cF/Ag9KsP30Sp5
	 4ucc6WyO+u1zbEQC7YIIjJ7xJd7VPdVYngAQWb2LNRShWsLvJwRjeyERkOixWbL/vQrVt
	 c6lkN7885uCQJ+tmVTba/wKg53pctcl9i1pEvq9MYK9Gt3TP8+tyMmkszCD8TYhQGQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222120;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rP1X86lc5nwNyIzsppJyQP7RFmbCp/mEU1iM9DNi690=;
	b=nMO+hCUt/f6u6APVgELAWHRvbQaYdjeKGbG7mBOWiYUPRxIUkRFdwumWLEoKigbsiWZn
	 1Z23kYf333ddPaTqWQU+s35VMkuzfapuO7RKW5/XXgxkXM2vW/Q6ogCyoP64yW9qaPd7P
	 1UB52sDXDLGnPImdl7AsTfkgTbM6n9i0tFPo3Id2ctrRTjRDXdqCBFvrFKWz590EoeLmn
	 JQIuw7PV+8CYUUv7iuxjJvleEHkZuozps7QPu4ZboiUSzhzHE43P7FfDCb/dfIs2wf7xU
	 bKZ0tFkIr1Mgpv5y7ycygWrBudaUdgWbwSF9a2e/n7rhDWs29f6cNJP5SriDl/fRf6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UNCt1CjW;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00549606A32E
	for <ocfs2-devel@lists.linux.dev>; Wed,  2 Dec 2026 14:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00549606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UNCt1CjW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796222110; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=rP1X86lc5nwNyIzsppJyQP7RFmbCp/mEU1iM9DNi690=;
	b=UNCt1CjWsER7Sp9p+ACWS6sgitbQBHsswC4NOT3yf9fdA4MxRZ/+BqvZWam1B1KcCeQWwAwMbyMSX/LlNRI4Qy9f6tDja9WwJ36RjRx56qELUNqjOPoerDlgZg/J7QRdQqfaCQzXZX2pZxAJVWzSOwlIMzmD85aLggjoLf626w0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGBGYsy_1796222109;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGBGYsy_1796222109 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 22:35:09 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: hch@lst.de,
	Heming Zhao <heming.zhao@suse.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [RFC PATCH v15 00/10] migrate ocfs2 DIO from buffer_head to iomap
Date: Wed,  2 Dec 2026 22:34:57 +0800
Message-Id: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com>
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

v15 changelog:

Fixes from review of v14:

patch 5/10: record the fsync transaction unconditionally at the commit
point, not only when !ret.  A CoW that errors after earlier iterations
already changed the extent tree still commits those changes, so
i_sync_tid/i_datasync_tid must be updated or a later fsync/O_DSYNC can
skip waiting for them.

patch 6/10: on the error path, refresh i_blocks and record the fsync
transaction for the clusters that were actually added, since the
transaction commits them even on error.  Reset *touched_end at try_again
so a retry does not carry a stale range.

patch 7/10: free the data/meta allocator contexts before
ocfs2_free_write_ctxt() runs the cached deallocs, which take inode_lock()
on the same EXTENT_ALLOC_SYSTEM_INODE the meta context still holds, to
avoid a self-deadlock.  ocfs2_dio_clear_orphan() now trusts only
i_size >= end: di->i_clusters counts physical clusters and is smaller
than the logical index at i_size on a sparse file, so the old test could
drop the entry while clusters still hang past i_size.  The async error
path only zeroes ip_dio_orphan_pid when this task owns it, so a failing
in-place async write cannot clobber a concurrent extending write's
marker.

patch 8/10: the sub-page probe always checks the head block.  A
page-aligned pos with count <= blocksize still leaves a partial block in
the page, and skipping it kept a single-block write into a hole or
unwritten extent on direct I/O, exposing stale blocks once the cluster is
converted.  Re-evaluate use_dio after the rw-lock upgrade and
re-prepare, so an inode another node turned into inline data falls back
to buffered I/O instead of failing with -ERANGE.

patch 9/10: pair folio_clear_dirty_for_io() with folio_start_writeback()
and folio_end_writeback() around the buffer submit/wait.  The bare clear
left PAGECACHE_TAG_DIRTY set on the clean folio (only start_writeback
clears it), so RWF_NOWAIT reads kept seeing it as needing writeback and
I_DIRTY_PAGES never cleared; running mkclean after the buffers were
written could also strand BH_Dirty buffers on a clean folio.

patch 10/10: ocfs2_dio_zero_eof() waits for in-flight dios on the
unwritten cluster containing i_size before zeroing the gap [i_size, pos).
ocfs2_zero_extend() skips unwritten clusters, so without the wait the
owning dio later converts the cluster with its tail past i_size never
zeroed, exposing stale blocks once this write extends i_size past it.

patch 1/10, 2/10, 3/10, 4/10: no functional change.

The overall design is as in v14:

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
failed IOCB_NOWAIT.  Probe the partial blocks at both ends with a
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
--fs-features=usrquota,grpquota, on next-20261127.

79 PASSED, 3 FAILED, total runtime 5970 seconds.  Two failures are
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

All runs above were done on this v15 revision (53ca210634d7): the ocfs2
testsuite 79 PASSED / 3 FAILED in 5970 seconds, the 90-test DIO xfstests
52 pass / 10 fail / 28 not run in about 3690 seconds (both matching the
pre-series baseline), and the 1M-cluster sub-cluster zeroing readback and
four-concurrent-writer tests and the 1K-block sub-page tests all PASS,
with no WARNING, BUG or hung task.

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
v14 patch set:
https://lore.kernel.org/ocfs2-devel/20261201100724.2909559-1-joseph.qi@linux.alibaba.com/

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
 fs/ocfs2/aops.c         | 2331 ++++++++++++++++++++++++++++++++-------
 fs/ocfs2/aops.h         |   45 +-
 fs/ocfs2/extent_map.c   |   34 +-
 fs/ocfs2/extent_map.h   |    3 +
 fs/ocfs2/file.c         |  389 ++++++-
 fs/ocfs2/inode.h        |    8 +
 fs/ocfs2/mmap.c         |    3 +-
 fs/ocfs2/ocfs2.h        |   25 +-
 fs/ocfs2/refcounttree.c |    1 +
 fs/ocfs2/suballoc.c     |   50 +-
 fs/ocfs2/suballoc.h     |    5 +
 fs/ocfs2/super.c        |    3 +
 13 files changed, 2434 insertions(+), 465 deletions(-)

-- 
2.39.3

