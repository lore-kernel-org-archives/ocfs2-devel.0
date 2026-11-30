Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032940;
	b=txDw+fXhz1aZI6Tzj4mOd4CsyepsDaIDBXwefyL3cpOZ02DLJoGC88Abqo8RiENI6AcZ
	 wOVU6T3Nv+AK+SHb8xIt33/ukL9A8wp7KuHM9GZQQO+OHrzuO4sU2oRY3sKC9WAcJnl8C
	 Wo6F3zNme4ljvZDKnbd18c5bJhNh4yq29Ge+9w7vo7+w76JwXe2UvlElEKmm9zUtsbNIU
	 Whv2OsGcM7WGxKrh8cUJckmeyk4X8piOWTbv6+7C4T/CJS5+aui2qi/bvvPqHGhiMWXu1
	 SEvRYVCLwNTmnMbg5StUPsybWxuA+ED1WAVJivLwm2b0ytoXxoNhWLOb+0JDQn5CnkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032940;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P7YvyYmUFdrBT7eoNWL5U6Ya/4mjovQ/ElFC5aU+Z7U=;
	b=OkSgiRJsNLufNzTaH5vbznBQRc2DlcchKkLw8KRdI09zAnLYrNsxEC3zbG+cfvXTykFG
	 3OL3R/DSIJDzcs74A9M83GV0V3B1OeU76NqfxxbH3T3d4xMZwmao2AoGgXnrM8viYKKC5
	 zMVk+RnUcbVi/xOdXxYTe51q4QURDrY9zQwVvqdtBQstsvFkaRA4flAvCdapPP8Q/0lnY
	 JlEUVNq8kuhzAALqYEsMAvclo6OYC9JnEE5uLeEYhy1AuJ+hoUlbPyKv/hQWcdTJGfNJL
	 kQ7CZsAY8RuY2B0x+JyGFI10AqDJjbAp1ODwMoWYKDsOmm5jBe786lxjumXc2DNFR4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NeLLiO+v;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F19606A31C
	for <ocfs2-devel@lists.linux.dev>; Mon, 30 Nov 2026 10:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F19606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NeLLiO+v
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796032935; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=P7YvyYmUFdrBT7eoNWL5U6Ya/4mjovQ/ElFC5aU+Z7U=;
	b=NeLLiO+vctzEmpkkO/KmbXjnxvQWxi9DCvRohCNuBb6bMNMmhgM4IQsJzfmqvkGg9+i592EjJq1+QHONn4v65i13u/OJjMRhCetIcID59JG5YEQSU3GfdsdcQgowqjP66tOrzIW92cbiVIlJleFeFVfjJfP7vlTn9vwbVp5F+RY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XFjd6Zp_1796032934;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XFjd6Zp_1796032934 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 18:02:14 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Heming Zhao <heming.zhao@suse.com>,
	hch@lst.de
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [RFC PATCH v13 00/10] migrate ocfs2 DIO from buffer_head to iomap
Date: Mon, 30 Nov 2026 18:01:53 +0800
Message-Id: <20261130100203.383093-1-joseph.qi@linux.alibaba.com>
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

It is based on commit a9c48428cbd8 (next-20261126).

v13 changelog:

The write conversion is split so it can be reviewed in pieces.  v12.1's
three patches become ten: 1-2 are unchanged, 3-5 are preparation split out
of the write patch, 6 reworks the write context while still on buffer_head,
7 is the iomap switch, and 8-10 are three design changes kept separate.

patch 1/10, 2/10: no change

patch 3/10, 4/10, 5/10: split out of v12.1's patch 3/3, no functional
change.  ocfs2_get_clusters_uncached(), the ocfs2_lock_allocators()
refactor, and recording the fsync transaction when CoW makes clusters
writable.

patch 6/10: new.  Rework the write context, the folio preparation and the
unwritten extent tracking for multi-cluster mappings.  Unwritten extents
become a range with an owner instead of one entry per cluster carrying a
physical address; the physical cluster is looked up at conversion time
with ocfs2_get_clusters_uncached().  The buffer_head path is ported onto
this and still maps one cluster per call, so behaviour is unchanged.

The buffer_head path keeps its own concurrency behaviour here.  The
unwritten check still just defers to whichever write recorded the cluster,
without distinguishing an owner, because the wait for foreign records
arrives with the iomap mapping in patch 7.  And the orphan entry
get_block() adds is removed in ocfs2_dio_bh_end_io(), as the old
ocfs2_dio_end_io_write() did.  Both halves have to be in the same patch:
leaving the entry set makes the next extending write recover it by
truncating to i_size, which frees clusters another write has just
allocated, and warning about a foreign record that nothing waits for
fires under concurrent DIO.

patch 7/10: new.  Switch the write path to iomap.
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
cache.  This reinstates ocfs2_dio_upgrade_rw_lock(), which v12.1 removed
over the stale inode state after the lock drop.  The drop is deliberate:
PR is released and EX taken as two requests, because a single upgrade can
deadlock in the cluster lock manager when two nodes upgrade at once, and
no state is validated across the drop - the buffered write re-checks under
the inode cluster lock in ocfs2_write_begin().

A write that errors after completing a prefix converts that prefix and
returns the byte count, as the buffer_head path did, instead of returning
only an errno; the zeroed folios are only dropped when nothing is
converted.  ip_dio_orphan_pid is reset in ocfs2_alloc_inode(), so a reused
slab object plus a reused pid cannot make an unrelated write delete a
crash-left orphan entry without the truncate recovery.  IOCB_NOWAIT skips
ocfs2_dio_clear_orphan(), which takes a blocking cluster lock, and leaves
the marker for a later write.  ocfs2_free_write_ctxt() runs the cached
deallocs after unlocking the folios, so the error paths do not lose
extents queued for deletion.

patch 8/10: new.  Sub-page O_DIRECT overwrites of already-written blocks
stay direct.  v12.1 demoted every non-page-aligned write when
i_blocksize(inode) < PAGE_SIZE, which on 16K and 64K page kernels is every
ocfs2 volume, so all sub-page overwrites took an exclusive rw lock and
failed IOCB_NOWAIT.  Probe the partial blocks at both ends with a no-create
lookup and demote only for a hole, an unwritten extent, or an extending
write.  The probe runs at a second ocfs2_should_use_dio() call site, after
generic_write_checks() has resolved O_APPEND and clamped the length and
ocfs2_prepare_inode_for_write() has refreshed the inode.

patch 9/10: new.  Write the zeroed head/tail buffers out at mapping time.
They can be wholly beyond i_size until completion, and
__block_write_full_folio() clears their dirty bit without submitting them,
so the zeroes never reach the disk and the converted cluster exposes stale
blocks.  Flushing at completion is too late: the buffers may already have
been cleaned or the folio reclaimed.  Submit every buffer first and wait
in a second pass, so a cluster spanning many folios does not cost one round
trip per folio.

patch 10/10: new.  Buffered writes wait for in-flight direct writes before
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

Tested on next-20261126, single node, o2cb cluster stack.

## ocfs2 testsuite

single_run-WIP.sh -d /dev/vdb (40G), mkfs -b 4k -C 16k -N 4
--fs-features=usrquota,grpquota

80 PASSED, 2 FAILED, total runtime 7706 seconds.  Identical to the
pre-series baseline (80 PASSED, 2 FAILED, 7707 seconds).  The two failures
are buildkernel data=writeback and data=ordered, both failing in 0 seconds
on a missing buildkernel log file, unrelated to the filesystem.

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
shared region complete without corruption.

No WARNING, BUG or hung task in any run.  One lockdep report is seen during
generic/113, a sb_writers -> i_rwsem -> ocfs2 rw lock chain against
aio_write() in io_submit_one().  It does not fail the test and is not yet
attributed; it is reported here rather than left out.

The intermediate commit 6/10 was verified separately, since it is a live
buffer_head path on the reworked write context: the ocfs2 directio_test
basic, append and fill-hole modes each with four concurrent processes, the
1M cluster test above, and a 24 test DIO xfstests subset.  All match the
final revision on the same tests; the only failure is the pre-existing
generic/263.

All of the above was run on this revision.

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

-------------------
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
 fs/ocfs2/aops.c         | 2183 ++++++++++++++++++++++++++++++++-------
 fs/ocfs2/aops.h         |   45 +-
 fs/ocfs2/extent_map.c   |   34 +-
 fs/ocfs2/extent_map.h   |    3 +
 fs/ocfs2/file.c         |  348 ++++++-
 fs/ocfs2/inode.h        |    8 +
 fs/ocfs2/mmap.c         |    3 +-
 fs/ocfs2/ocfs2.h        |   25 +-
 fs/ocfs2/refcounttree.c |    2 +
 fs/ocfs2/suballoc.c     |   50 +-
 fs/ocfs2/suballoc.h     |    5 +
 fs/ocfs2/super.c        |    3 +
 13 files changed, 2260 insertions(+), 451 deletions(-)

-- 
2.39.3

