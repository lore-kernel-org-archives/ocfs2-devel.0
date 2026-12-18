Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593120;
	b=vxQeUtQhHXxEUPEQBuQYxMnOcqTLsnTxQS96a1vQ+4R99+6ScLJTaP78jjzD1rBvwv1k
	 CIWKhUASkytqBGj1f3PZjXNr3uoeok7jbSYFV3Xje+I05TE5JHwRQA7zqK3UKAsFvDXtK
	 DJKk+nGZkHuvOgHQYl21SXcN2CCOjZeugRdkV9OqnT47/rqlOR1YCnELTYt2MGBJG7Lqx
	 nKgEEFOOcyPLY4wpc9+l0I6G06kOsztI3qM09XQ5cdK9GwrR4//30c/ZqvKTAROjJr5Wf
	 iO26+ZpXDTA+reDMmq3hLJ/3rWNCgTLJIdRJS8TEawFPh6c3rdYymO+32qN+kr/JSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593120;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=arO01aD8N67L6PVhnPvuLHLMYw6ujFs+nWOlTRAX2ck=;
	b=VkjnkNqrWHb6XEpkt6DI1AZP6yvC189W93VXLD3QYOLM95tIInjeI3V8FuqubjOQZ30Y
	 owpqEUChdaWIKJPcFmGM73a06aWQYt7Wa9JfKJYnY9dpWryNURMxbWB2Erid0IiKE0332
	 EoRzjO7NGVi6nxQwjYPB5ydN8pbtHcSyKZuBYxoaRS71weVm2ca+EmL4XFV03N3wmHKiY
	 HfyGuRV3Nq1TwcMXCc3vTteBEnmFH4Uy4bxDGzuGNySurw3EnIIpXXWhracqh+W/Wl6Ws
	 9s/SUkKduyLiJymsGUI/F+ZQ+egQh93DkJBttm/DxHkuuTWEzcxzga9Xhjs71zfbb6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=r+LwU3k0;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19C0606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 11:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=r+LwU3k0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1797593117; x=1797852317;
	bh=arO01aD8N67L6PVhnPvuLHLMYw6ujFs+nWOlTRAX2ck=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=r+LwU3k04lzw9rotaM7qhvv2k007wDOHXBHK9FG5kfkpVSw2jsQ64bePuRumFceKl
	 +xEBk3iNCiWbQqhb0QMnIaMGjA63wIKcKjPCo65+30DZF5nM37mf4zvfqHIhvTK3VY
	 Q+PJDafOwZuPOpcCB/zePy+Qa1l9blvRKEycCRtkzKGIVzUt+K1atL1PGK+sbJN0Rq
	 mVejOHEtHUVlUVuRg9ZGXMYiEZN+wpe7x3dqO/0NBpJmOpuGiM8h6LX5P30ePyJhfm
	 cHJANY20jHIbmBGDg29wIZ67P6lKqX9W5XMU8hNm9dCNlbj5EAIFjoLnxu5LTT8+oJ
	 RjAgCVk0pxuJw==
X-Pm-Submission-Id: 4jrQLD4CW4z1DDrM
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH 0/2] ocfs2: synced O_DIRECT writes lost on a node crash
Date: Fri, 18 Dec 2026 12:23:43 +0100
Message-ID: <20261218112309.901334-0-nico.schmidt@pegaprox.com>
X-Mailer: git-send-email 2.43.0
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

These two patches fix two ways in which an O_DIRECT write that the
application was told is stable can be lost when the node crashes before
the next journal commit.

1/2: fdatasync()/fsync() after an O_DIRECT write into a hole or an
unwritten extent inside i_size does not commit the transactions that
allocate and convert the cluster, because neither records itself in
i_datasync_tid/i_sync_tid. After the journal replay the range is a hole
again, or still unwritten, and reads back as zeroes.

2/2: a synchronous O_DIRECT write with O_DSYNC or O_SYNC (or RWF_DSYNC)
is not synced at all: ocfs2_file_write_iter() uses
__generic_file_write_iter(), handles O_DSYNC only for buffered writes,
and the legacy direct I/O code calls generic_write_sync() only for an
async completion. That loses the same writes as 1/2, plus the new size
of writes that extend the file.

Overwrites of written blocks lose nothing in either case.

How we found it: on a three-node Proxmox VE cluster (kernel 7.0.14, o2cb
with global heartbeat, OCFS2 on an iSCSI LUN, 4K blocks, 1M clusters),
qemu-io wrote 64 KiB at fresh 1 MiB offsets into qcow2 images with
cache=directsync and aio=native (O_DIRECT, an fdatasync() after every
write) and sent an acknowledgement to another host after each write.
After SysRq-b of that node and the journal replay by the other nodes,
the last acknowledged write was gone on the image created with
preallocation=metadata (its host range a hole again) and on the one
created with preallocation=falloc (still an unwritten extent); a
preallocation=full image lost nothing. Other writers on that node
(file creates and appends, each synced) forced journal commits every few
tens of milliseconds, so only one write fell into the window.

Reproduction on v7.4-rc5 (fe6ff8d5d675), QEMU guest, local mode volume
(mkfs.ocfs2 -M local -b 4K -C 1M -T vmstore -N 1), default mount options
unless noted, ocfs2.ko built from the same tree with and without the
patches. A small test program writes 64 KiB at offset seq * 1 MiB into
several files in turn, every 100 ms, and sends "acked <file> <seq>" over
TCP to the host after each write and its sync returned: a sparse file
(ftruncate()), a fallocated file, a fully written file (overwrite in
place) and an empty file (every write extends it), with O_DSYNC, with
fdatasync() or with fsync(). The host resets the guest (QEMU
system_reset) 15 to 45 s after the start. After the reboot the volume is
mounted (journal replay), every slot is read with O_DIRECT and its
extent state taken from FIEMAP. fsck.ocfs2 -fn was clean after every
run, with and without the patches.

Without the patches (acknowledged writes lost / acknowledged, per file):

  fdatasync and fsync, no other writer, default commit interval:
    sparse 48/85 and 47/84, fallocated 48/85 and 47/84, full 0/84
    lost writes were acknowledged 0.0-4.7 s before the reset, the
    newest surviving one 4.8 s before it; sparse ranges read as holes,
    fallocated ones as unwritten
  the same with commit=1: 9-10 lost of 134-135, all acknowledged in the
    last 0.92 s, the newest surviving one 0.93-1.02 s before the reset
  commit=30 (sparse with O_DSYNC, fallocated with fdatasync, 45 s):
    109/297 and 109/296 lost, acknowledged 0.1-15.3 s before the reset,
    the newest surviving one 15.3-15.4 s before it; full 0/296
  with an extending writer (fdatasync) first in every tick, which forces
    a commit each time: sparse 1/152, fallocated 1/152 (both the last
    write), full 0/152, the extending writer 0/152 (the lab pattern)
  O_DSYNC, no other writer: sparse 5/14, fallocated 6/14, full 0/14,
    extending 5/13 (the file's size went back with them)

With 1/2 only: fdatasync and fsync 0 lost (of 80 per file); O_DSYNC
still 7/20 sparse, 6/19 fallocated, 7/19 extending, 0/19 full.
With both patches: 0 lost in all of the above (fdatasync/fsync 0/648,
O_DSYNC 0/51, with the extending writer 0/585, commit=1 0/735).

xfstests generic/311 (fsync-tester with dm-flakey) fails without the
patches: "test 6 direct, nolockfs" (fallocate, random O_DIRECT writes
with fsync) gives a different md5 after the simulated crash. It passes
with 1/2 alone and with both patches.

Regression check: the set of 28 generic xfstests we use for ocfs2 plus
generic/311, on a local mode volume (-b 4096 -C 1M -T vmstore -J
block64), with both patches on v7.4-rc5 and on v7.4-rc5 with our pending
"ocfs2: write out the folios zeroed for a direct write": apart from
generic/311, no test changed its result compared with the same kernels
without these patches. No new kernel messages.

The iomap DIO series (v14, "migrate ocfs2 DIO from buffer_head to
iomap") already does both: patch 06 records the fsync transaction in
ocfs2_write_end_nolock() and in each handle of ocfs2_dio_end_io_write(),
patch 07 sets IOMAP_F_DIRTY while i_datasync_tid is not committed, and
iomap_dio_complete() calls generic_write_sync() for O_DSYNC also on a
synchronous completion. With the same test program on next-20261127,
next's own ocfs2 lost acknowledged writes in both modes (2 or 3 per
file; on that kernel the journal happened to commit every 0.2-0.3 s
under this load), and the v14 modules lost none (0 of 600 with O_DSYNC,
0 of 761 with fdatasync/fsync). These two patches are meant for the
current code and for the stable trees; they conflict with v14 only
textually (v14 rewrites both places).

Related, not changed here:
- With coherency=buffered, two async direct writes can be in flight in
  the same unwritten cluster; the second leaves the conversion to the
  first, so its fdatasync() can return before the cluster is converted.
  v14 waits for such "foreign" records; the legacy path does not. Not
  tested.
- A buffered write with RWF_DSYNC on a file opened without O_DSYNC is
  not synced either: the buffered branch tests file->f_flags & O_DSYNC,
  not IOCB_DSYNC. Seen in the code only, not tested.
- With 2/2 an O_DSYNC direct overwrite now also flushes the device cache
  (blkdev_issue_flush() in ocfs2_sync_file()), which it did not before;
  power loss was not part of our tests.

Stable: 1/2 applies to v7.1 and later. Older trees lack the batching
in ocfs2_dio_end_io_write() (d647c5b2fbf8), and patch applies the hunk
there with fuzz into ocfs2_write_end_nolock() instead, without
complaint; the line belongs right after the error check of
ocfs2_mark_extent_written() in the conversion loop. 2/2 applies with
offsets to v5.4 through v7.3. Neither was built or run on a stable tree.

Not tested: o2cb cluster mode on the bench (the lab was cluster mode,
the replay was done by another node there), real hardware, other cluster
sizes, 64K pages. No sparse or smatch run (not installed); a W=1 build
of the two files gave no warnings.

The bug was found in our lab tests. The analysis, the reproduction on
v7.4-rc5 and the patches were done with Claude Code (an AI coding
assistant, model Claude Opus 5.5); it read the ocfs2, jbd2 and direct
I/O code, wrote the test program, ran the QEMU bench and xfstests. The
test program and the logs are available if you want them.

Best regards,
Nico

Nico Schmidt (2):
  ocfs2: make fsync wait for the extent conversion of a direct write
  ocfs2: sync O_DSYNC and O_SYNC direct writes

 fs/ocfs2/aops.c | 1 +
 fs/ocfs2/file.c | 7 +++++++
 2 files changed, 8 insertions(+)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
