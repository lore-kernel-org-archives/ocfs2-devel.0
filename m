Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458775;
	b=cDWbdawTIln0rogel4jNRi/jTroNey0UgsvD/tuigik6o0T7KkaOsDro+Gs4LTGwKsH6
	 V69CJF/Y0JzbggAPAxQsjwPw1vojlKFaoJFxVxfm0kIMYLPomOYyKnh5fwFbwsnLHDw01
	 4y+4Nam/uc1TnL8MDGEajT7qsB0B7YYbsqYhUlEjvdQsz+EadIFpfN1vciZQ1t5Ilv79x
	 /3RuUCEAYx6/Qc86YThF55k8XCiP8kRJBygOV3K4H8wAXUh/A6HocEZJ/rWJsZvK20DqV
	 jzH7GRhx++TzRnsWm5FEdXR71wqGCQPrqaCblHd4xW0PiNZCMrYP/ChnqLP2CpkWdUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458775;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3P7IMbyHZbAe4yGJddpAEfehJyqK+/Gp3R3yzzbcdGI=;
	b=c11MM7WHE54IF45kWb88hYoRqJKTCSDB82a3Z1HS97V39o6fgp7l6j6pEqBGvgcrWZyK
	 7v0F/pDMZGuhMOtmJZLQUcmIY3pb0nvJ6WhMap4C1elF3CNFSBwzrQ99uiFz3CGAs/72h
	 +w3Lawh8BeK/sScveIWvEjQz0K9kgMTFMupp8noS3ikqve8OUUVDxDMgYV3kF/G0oABGZ
	 xIjV17Yy7njB3Ske2PmQI+j/2+FO7vGguWZsaMXTKZKx6xq6WS/mPU8nbq+QfDw1czYO3
	 38Fki6qGovyuNHlHcTyk4YQybpF8Dtk04DP0ckszOzOowCGzpdXj9uJFjASQlfWKl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="YtrGF/mL";
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99F9606A336
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 08:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99F9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YtrGF/mL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796458766; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=3P7IMbyHZbAe4yGJddpAEfehJyqK+/Gp3R3yzzbcdGI=;
	b=YtrGF/mLZG2c4T7WH0gVAiFrQX/SG5kZwTNLvyk5JdQfwgNgZvJTsOHGbUXjWgV3dzZAeM3ooOEaje16p8Tgk6otRpdsZo5zG3psedTFn4r7RkkoQoSyzYUkhaSU8zSVQbc9yoslWYXeckO68X7OUJFaF13hHAHTG5+Xuow4Uug=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGJEckq_1796458764;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGJEckq_1796458764 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 16:19:25 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>,
	hch@lst.de
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [PATCH v17 00/10] migrate ocfs2 DIO from buffer_head to iomap
Date: Sat,  5 Dec 2026 16:19:13 +0800
Message-Id: <20261205081923.4097763-1-joseph.qi@linux.alibaba.com>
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

It is based on commit 799dd9365531 (next-20261202).

v17 changelog:

Fixes from review of v16:

patch 2/10: a direct read straddling s_maxbytes failed with -EINVAL
instead of returning a short read.  ocfs2_iomap_begin() now reports
IOMAP_HOLE past the last possible block on reads, so iomap reverts the
iterator and returns the short read up to i_size, as __blockdev_direct_IO()
did.

patch 6/10: ocfs2_get_clusters() is looked up in ocfs2_write_cluster()
again, so a lookup failure exits without running ocfs2_write_failure() on
folios that were never prepared.  On a direct-write window error, commit
the prepared head/tail folios over their whole range regardless of c_new,
so mapped !uptodate buffers are not left exposed to a concurrent reader.
The IOMAP_NOWAIT trylock change is documented.

patch 7/10: on direct-write error cleanup, drop only the zeroed head/tail
gaps, never the user range, so dirty folios of other writers (a concurrent
page_mkwrite) sharing the cluster are not discarded.  Commit the head/tail
folios when ocfs2_write_end_nolock() fails in ocfs2_journal_access_di(),
before they are unlocked.  The orphan-recovery comment is corrected.

patch 8/10: an unaligned O_DIRECT | IOCB_NOWAIT write demoted by the
sub-page probe returned -EAGAIN, treating a permanent alignment error as
transient.  Check dio_align first so it returns -EINVAL.

patch 1/10, 5/10, 10/10: commit-message and comment corrections.  patch 1:
the ocfs2_map_blocks() create-path comment (the write probe allocates, it
does not report IOMAP_HOLE).  patch 5: the fsync transaction is recorded at
out_commit, not only on success, and Fixes cites the commit that introduced
i_datasync_tid.  patch 10: the page_mkwrite explanation (a direct write's
source buffer is pinned without FOLL_WRITE, so page_mkwrite is not
reachable from it; a wait there is unsafe because it holds the inode
cluster lock and ip_alloc_sem that end_io needs, and no i_rwsem), and the
message now describes the ocfs2_dio_zero_eof() wait and the cstart
widening.

patch 3/10, 4/10, 9/10: no functional change.  The v16 fixes are retained.

The overall design is as in v16:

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

Known limitations left open deliberately:

 - ocfs2_page_mkwrite() still defers zeroing and unwritten conversion to an
   in-flight dio without waiting for it.  A plain wait cannot be added
   there: it holds the inode cluster lock and ip_alloc_sem that
   ocfs2_dio_end_io_write() needs to convert, so waiting would deadlock
   against any in-flight dio's completion, and it holds no i_rwsem, so the
   unwritten set can grow while waiting.  It is also reachable through
   get_user_pages() from bio_iov_iter_get_pages() when a direct read's
   destination buffer is an mmap of the same file.
 - a failed extending dio still leaves its orphan entry
   (OCFS2_DIO_ORPHANED_FL) and the clusters it allocated beyond i_size for
   recovery.  The in-memory ownership marker is given up, so the next
   extending write recovers the entry through ocfs2_add_inode_to_orphan(),
   which truncates to i_size.  An unlink before that still strands the
   inode, since ocfs2_delete_inode() refuses to wipe an inode with the flag
   set, until an unclean recovery.
 - a direct write into a large hole on fragmented free space still allocates
   a per-cluster descriptor array for the whole requested span before
   trimming it to a single extent, and re-scans the remaining clusters on
   each shortened mapping (up to 16MB, 4096 clusters with 4K clusters).
   This is a performance limitation, not a correctness one; see the TODO in
   ocfs2_alloc_write_ctxt().

--------------
# test report

Single node, o2cb cluster stack, on next-20261202.

## ocfs2 testsuite

single_run-WIP.sh -d /dev/vdb (40G), mkfs -b 4k -C 16k -N 4
--fs-features=usrquota,grpquota.

79 PASSED, 3 FAILED, total runtime 5934 seconds.  Two failures are
buildkernel data=writeback and data=ordered, both failing in 0-1 seconds
on a missing buildkernel log file, unrelated to the filesystem, as in the
pre-series baseline.  The third, xattr_test, fails identically on the base
kernel with this series removed (flistxattr ERANGE in the -b 512 -C 4096
case), so it is not introduced by this series.

## xfstests

./check -E ocfs2.exclude <90 generic DIO tests>
mkfs -b 4k -C 16k -N 4 --fs-features=usrquota,grpquota

52 pass, 10 fail, 28 not run, about 3690 seconds.  Per-test verdicts
identical to the pre-conversion baseline.  Failures: generic/091
generic/094 generic/219 generic/263 generic/326 generic/328 generic/521
generic/587 generic/617 generic/733 - all pre-existing.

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

Nico Schmidt also ran v14 on a two-node dm-multipath iSCSI SAN (mixed old
and new DIO kernels): single-node fio/qemu-io O_DIRECT, two-node concurrent
writes with crc32c cross-verification, and a SysRq-b crash/recovery test
all passed with no data errors.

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
v15 patch set:
https://lore.kernel.org/ocfs2-devel/20261202143507.1754776-1-joseph.qi@linux.alibaba.com/
v16 patch set:
https://lore.kernel.org/ocfs2-devel/20261203124037.4112319-1-joseph.qi@linux.alibaba.com/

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
 fs/ocfs2/aops.c         | 2414 +++++++++++++++++++++++++++++++++------
 fs/ocfs2/aops.h         |   45 +-
 fs/ocfs2/extent_map.c   |   34 +-
 fs/ocfs2/extent_map.h   |    3 +
 fs/ocfs2/file.c         |  399 ++++++-
 fs/ocfs2/inode.h        |    8 +
 fs/ocfs2/mmap.c         |    3 +-
 fs/ocfs2/ocfs2.h        |   25 +-
 fs/ocfs2/refcounttree.c |    1 +
 fs/ocfs2/suballoc.c     |   50 +-
 fs/ocfs2/suballoc.h     |    5 +
 fs/ocfs2/super.c        |    3 +
 13 files changed, 2532 insertions(+), 460 deletions(-)

-- 
2.39.3

