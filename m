Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699847;
	b=wgvUBnObyMl0beWHHuSvxQsChLxQ4+0dN2Cq6gditjIxMn+zu1JSLhMTClSL7h2Xvbwy
	 L2fLlvfw/iM9lWdEXUqTZ5jy7acBJdHK78I6zDJJyJv/83r2CxgiNh53UIxWyVRPehXpf
	 i4RQuHeO1r74WXKbYNVeZ/+MEeAf63qn8nXRYF1+KXYyfLsBh34XB19lv2yiMuvIz6nlq
	 x5zZQHa1RuLCeK6YJHODwtanGYYWI8Eob3GXWjIT22G9zD3KIkWroIdD6Znz+GLUbm8cb
	 y6vqYV6Pp12TlgLv+FRT6FyY62DQvFV9gJPhq/sT096bUuicbBbAF/zn2puOr8SJpzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WPlao2DdDe9HfpMmfKc907YvrS00LSfwOLkfuHjkN5U=;
	b=kDstUCf/hwfPi93qIZpgGowJxv3xmERaFHuboz9z1nbfIrj+00/nzB+u1Pge+fLU6tRt
	 Bj3bHE6fFHduSyxk6mDCaMWp8cRizOuEjD3j9RB68g+TFdXJY4CLBc1rXkCkb8zJlpXbm
	 AulP8A1AdaKqU82ZPnK+rqhJ6FJCHynRtZ4OmnW5nLK8Zsg3WntCLq/bHXxCFpPaxqarM
	 dPkJyMgsO/mtNteUJni3lCWEfFAp7bT5JgTOGZA+BLJ9yNbjtEVyExOIK2yzT5+sZEFb6
	 KFC8BwZ6CdqhkJP4ceW/UwmPSyhHqE1lEk7/MwJiNab4J0P7m0t0iOYFLeZch3XfVjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGa9Raoe;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7A6606A698
	for <ocfs2-devel@lists.linux.dev>; Thu, 31 Dec 2026 06:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7A6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGa9Raoe
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f59ea0afa4so34824085ad.0
        for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 22:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798699846; x=1799304646; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WPlao2DdDe9HfpMmfKc907YvrS00LSfwOLkfuHjkN5U=;
        b=GGa9Raoe0vg6DYRHllctAlGQx/gI/l3cwC8Rzqx8ufgAR/EBE7Tsp9uyL2nfi6u8hs
         dWuHtRfxF6z0zqYZ+La+3nyhcFwDPIkh9896BTzx6cWSk1FeZFgltScf6WtGXRHwIdVV
         f3s+kqq/bHxp051ZvHBSGAFZL04BCF5+0dAXwgnDy0acrqa8ZXVWqVM4+QjGzPWcIzwD
         Bp5eiLsIxq8Ij76cQqKcwLhq/g52bnMprW8ctXHdI0O7qdAa2h34i2VrCtWZI4vQNugZ
         I/8w7IgDrwLRbUV1UH5sMp27H1SWXOBEJDQC6WA/e9YMQ0RqQUyS6+RMIVyoXYXXU2nt
         oTpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699846; x=1799304646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPlao2DdDe9HfpMmfKc907YvrS00LSfwOLkfuHjkN5U=;
        b=IQAqJ8sRvx/2tHckf6gO55LyArm3MHBs8b631vv6HXFHzmh1lYkwyX7Y/bw5t2mcLj
         xkMf42GVuPiUvWX+dSA+04DyEWP+73A6fjUhBUymciJ5z1Hw/K97+KtV3HMJGqSv2zTk
         wGxyJ+Ip+aHJpHuI5MN4lsBOAsfP/du/K40VT42fjWIvTT/y0JxhRxlroM0I4ADZsDxJ
         nuzoUO9fpwglh2rjoFBrhgSdbrqv7jg5vF42PcNb3ghfD7W5tXF4IdW+RoKdRcUvlP77
         l63sSjXoUK8Jd04crW7gZT4QQLiUu9CcihiTOaNwX4bsZ3UFWqJZ+Ck4O3ggKmqRC/mv
         SjWw==
X-Gm-Message-State: AB4q+uHOPgO3rq0v49Y527mfgof1t2lGHPUhyq1GzviPO0mt/4cfgw5z
	LcOX5ZmJ4a/GeoNHBImBkSK2wFBgnUZEIXbkhmlww8yyZLXG3hjTpiTxqRC0uNmNLmgvntrI
X-Gm-Gg: AZFdTZfi7KpCWVEM5hFYx5gftQtbK2uKXUGsci2IJP8UNJrxdAihIdRHssvSTPcXm/O
	+FLoKmgG5kJnpTJp1buQduRkcsQmmRGFZVeqI28nioQXpz/uxmwrhLGYLHFDALy8rkTbal6YyyY
	NY8uzl6a76nR0rXD0t7dj+uhdpSkVt9whVfqrBZa1xygyyxPjRx7JIr4L7f2R/f35sMVHGsakBA
	YK55BLBqRU13nk/KXdSEriJ9ixfoD+wOS273xrGGIBuJb7rMGfjyEJFLZ+NMhAMEvLP91ewnKdz
	IBFjgV3vfM7/HJmfEnzWnM45ctPeejIAPro4L7+GLkpJfcfcmIvZ5Cd6+OR6IzOvRR2QO2i96Yp
	cd41Hn7poyU6ZaI+70wQfmIiHu0gn76gsF1piiUf/ajNbeRTheFVl5hroSeF6GkSdIdNqfKVi60
	ojgUkkmP+t0C6TvNnuS7wwWIgUmzPlbL6XrieuAbpgCZ7Cyguvm0TtJuZGlGohvkLzmVjyTn7lc
	f3vx3WKaHj3bqbTXn+odXgxgcRBKaEbjq0CRSnltu/A+nxVbgMjapHU8ttPAr3WI0ZaesI2OaTO
	3LkhiOwA1jKV2LmsKd089d041NMmC9Cd6IH5hj2TiNh6dRhPDp1a4rTw9IWVNUSDseoIRNLLdTg
	H9onZRNa7mJ9x+YFowunr6Moz7qEuCp4fZq7yr2TFaFFbgbvW8f8UW8qb8JGfoL6u085c7oECey
	NjTM0g6TmNH9ivKP6FqlcbA+pO2Lbc
X-Received: by 2002:a17:903:244f:b0:2f5:3650:b60b with SMTP id d9443c01a7336-2f772325ebdmr236688315ad.26.1798699845343;
        Wed, 30 Dec 2026 22:50:45 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm243664095ad.25.2026.12.30.22.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:50:44 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] ocfs2: WARNING in mark_buffer_dirty() due to non-uptodate buffer journaled after validation failure
Date: Thu, 31 Dec 2026 14:50:40 +0800
Message-Id: <20261231065040.3157498-1-cucdylandeng@gmail.com>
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

Using our customized syzkaller-based fuzzer, we found a reproducible
WARNING in mark_buffer_dirty() (fs/buffer.c:1001, WARN_ON_ONCE(!buffer_uptodate(bh))),
and verified it on unmodified mainline Linux 7.4.0-gf69035c81d74
(zero fault injection, default -o heartbeat=none, Not tainted; also
observed on linux-next 7.4.0-rc6-next-20261211).

Root Cause
----------
Two issues combine to allow a non-uptodate metadata buffer_head to be
journaled as BH_JBDDirty and later passed to mark_buffer_dirty() by
kjournald2:

1. In fs/ocfs2/buffer_head_io.c:376-381, ocfs2_read_blocks() clears
   BH_Uptodate on the shared block-device buffer_head whenever
   validate(sb, bh) fails:

     status = validate(sb, bh);
     if (status) {
             if (buffer_uptodate(bh))
                     clear_buffer_uptodate(bh);
             goto read_failure;
     }

   When a corrupted metadata cross-reference causes one allocator
   (e.g., inode_alloc:0000) to read an active dinode block as a group
   descriptor, ocfs2_validate_gd_self() rejects it ("bad signature
   INODE01") and ocfs2_read_blocks() clears BH_Uptodate on that shared
   buffer_head even if another thread already holds a valid reference to
   it (e.g., as di_bh inside pwrite()/ocfs2_zero_extend()).

2. In fs/ocfs2/journal.c:685-689, __ocfs2_journal_access() detects
   !buffer_uptodate(bh) but only logs an error and continues without
   returning an error:

     if (!buffer_uptodate(bh)) {
             mlog(ML_ERROR, "giving me a buffer that's not uptodate!\n");
             mlog(ML_ERROR, "b_blocknr=%llu, b_state=0x%lx\n",
                  (unsigned long long)bh->b_blocknr, bh->b_state);
     }

   (Additionally, ocfs2_handle_error() in fs/ocfs2/super.c:2542-2543
   only switches the filesystem to soft read-only without aborting the
   jbd2 journal, and ocfs2_start_trans() in fs/ocfs2/journal.c:367-368
   only checks ocfs2_is_hard_readonly().)

As a result, on our mainline reproduction (b_blocknr=2583), the
concurrent writer calls __ocfs2_journal_access() ->
jbd2_journal_get_write_access() -> ocfs2_journal_dirty() on the
!buffer_uptodate(bh) buffer, transitioning b_state from:

  0x000018 (BH_Req | BH_Mapped)
  -> 0x220018 (BH_Req | BH_Mapped | BH_JBD | BH_RevokeValid)
  -> 0x620018 (BH_Req | BH_Mapped | BH_JBD | BH_RevokeValid | BH_JBDDirty)

When kjournald2 subsequently commits the transaction,
jbd2_journal_commit_transaction() -> __jbd2_journal_refile_buffer() ->
__jbd2_journal_unfile_buffer() -> __jbd2_journal_temp_unlink_buffer()
(fs/jbd2/transaction.c:2128) calls mark_buffer_dirty(bh) on that
!buffer_uptodate(bh) buffer, triggering WARN_ON_ONCE(!buffer_uptodate(bh))
at fs/buffer.c:1001.

Suggested Fix Direction
-----------------------
1. In __ocfs2_journal_access() (fs/ocfs2/journal.c:685-689), return an
   error (e.g., -EIO) instead of continuing to call
   jbd2_journal_get_write_access() on a !buffer_uptodate(bh) buffer.
2. Consider whether ocfs2_read_blocks() (fs/ocfs2/buffer_head_io.c:378)
   should avoid unconditionally clearing BH_Uptodate when validation
   fails on a buffer that is already uptodate and may be held/shared by
   another metadata owner (or report corruption without invalidating a
   live dinode buffer underneath a concurrent holder).

Reproducer (zero fault injection, single u64 metadata cross-reference)
----------------------------------------------------------------------
1. Create a clean 32 MiB OCFS2 image:
   truncate -s 32M c59.img
   mkfs.ocfs2 -F -b 4096 -C 4096 -N 1 -J size=4M -M local --fs-features=local,nosparse,noinline-data c59.img

2. Compile the reproducer and run as root inside a disposable VM:
   gcc -O2 -Wall -pthread -o repro_c59 repro_ocfs2_non_uptodate_jbd2_warn.c
   DEV=$(losetup --find --show c59.img)
   ./repro_c59 prep "$DEV" /mnt/ocfs2_c59
   losetup -d "$DEV"
   cp c59.img c59_patched.img
   for R in $(seq 0 49); do
     SP=$((10000 + R * 3000))
     cp c59_patched.img c59_run.img
     DEV=$(losetup --find --show c59_run.img)
     ./repro_c59 run "$DEV" /mnt/ocfs2_c59 "heartbeat=none" "$SP"
     losetup -d "$DEV"
     test "$(cat /proc/sys/kernel/tainted)" != "0" && echo "HIT at R=$R spins=$SP" && break
   done

   (On our 4-vCPU QEMU VM running unmodified mainline 7.4.0-gf69035c81d74,
   it reproduced at R=2, spins=16000 with default -o heartbeat=none.)

repro_ocfs2_non_uptodate_jbd2_warn.c:
---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <unistd.h>

static volatile int go_flag;
static char g_npath[320];
static int g_fd = -1;
static volatile int g_writer_spins;

static void die(const char *msg)
{
	perror(msg);
	exit(1);
}

static uint64_t read_le64(const uint8_t *p)
{
	uint64_t v = 0;
	int i;

	for (i = 0; i < 8; i++)
		v |= (uint64_t)p[i] << (i * 8);
	return v;
}

static void write_le64(uint8_t *p, uint64_t v)
{
	int i;

	for (i = 0; i < 8; i++)
		p[i] = (uint8_t)((v >> (i * 8)) & 0xff);
}

static int patch_inode_alloc_c_blkno(const char *dev, uint64_t new_blk)
{
	uint8_t buf[4096];
	int fd = open(dev, O_RDWR);

	if (fd < 0)
		die("open dev for patch");
	if (pread(fd, buf, sizeof(buf), 14 * 4096) != (ssize_t)sizeof(buf))
		die("pread block 14");
	if (memcmp(buf, "INODE01", 7) != 0) {
		fprintf(stderr, "block 14 is not INODE01\n");
		close(fd);
		return -1;
	}
	printf("Original cl_recs[0].c_blkno = %llu -> %llu\n",
	       (unsigned long long)read_le64(buf + 0xd8),
	       (unsigned long long)new_blk);
	write_le64(buf + 0xd8, new_blk);
	if (pwrite(fd, buf, sizeof(buf), 14 * 4096) != (ssize_t)sizeof(buf))
		die("pwrite block 14");
	if (fsync(fd) < 0)
		die("fsync dev");
	close(fd);
	return 0;
}

static void *trigger_thread(void *arg)
{
	int fd;

	(void)arg;
	while (!go_flag)
		;
	fd = open(g_npath, O_CREAT | O_RDWR, 0644);
	if (fd >= 0)
		close(fd);
	return NULL;
}

static void *writer_thread(void *arg)
{
	static char buf[4096];
	int spins = g_writer_spins;
	ssize_t r;

	(void)arg;
	memset(buf, 'W', sizeof(buf));
	while (!go_flag)
		;
	for (volatile int s = 0; s < spins; s++)
		;
	r = pwrite(g_fd, buf, sizeof(buf), 4 * 1024 * 1024);
	(void)r;
	return NULL;
}

int main(int argc, char **argv)
{
	const char *cmd = (argc > 1) ? argv[1] : "run";
	const char *dev = (argc > 2) ? argv[2] : "/dev/loop0";
	const char *mnt = (argc > 3) ? argv[3] : "/mnt/ocfs2_c59";
	char vpath[320];
	struct stat st;
	uint64_t victim_blk;

	snprintf(vpath, sizeof(vpath), "%s/testfile", mnt);
	snprintf(g_npath, sizeof(g_npath), "%s/newfile", mnt);
	if (mkdir(mnt, 0755) < 0 && errno != EEXIST)
		die("mkdir mnt");

	if (strcmp(cmd, "prep") == 0) {
		if (mount(dev, mnt, "ocfs2", 0, "heartbeat=none") < 0)
			die("mount prep");
		g_fd = open(vpath, O_CREAT | O_RDWR | O_TRUNC, 0644);
		if (g_fd < 0)
			die("create testfile");
		if (fstat(g_fd, &st) < 0)
			die("fstat testfile");
		victim_blk = (uint64_t)st.st_ino;
		fsync(g_fd);
		close(g_fd);
		if (umount(mnt) < 0)
			die("umount prep");
		printf("testfile inode/block=%llu\n", (unsigned long long)victim_blk);
		if (patch_inode_alloc_c_blkno(dev, victim_blk) < 0)
			return 1;
		return 0;
	}

	const char *opts = (argc > 4) ? argv[4] : "heartbeat=none";
	pthread_t tt, tw;

	g_writer_spins = (argc > 5) ? atoi(argv[5]) : 0;
	if (mount(dev, mnt, "ocfs2", MS_NOATIME, opts) < 0)
		die("mount run");
	g_fd = open(vpath, O_RDWR);
	if (g_fd < 0) {
		perror("open testfile");
		umount(mnt);
		return 1;
	}
	go_flag = 0;
	if (pthread_create(&tt, NULL, trigger_thread, NULL) != 0)
		die("pthread trigger");
	if (pthread_create(&tw, NULL, writer_thread, NULL) != 0)
		die("pthread writer");
	usleep(1000);
	go_flag = 1;
	pthread_join(tt, NULL);
	pthread_join(tw, NULL);
	syncfs(g_fd);
	usleep(200000);
	close(g_fd);
	umount(mnt);
	return 0;
}
---

Decoded Dmesg (unmodified mainline 7.4.0-gf69035c81d74, Not tainted)
--------------------------------------------------------------------
[ 5932.200937] ocfs2: Mounting device (7,1) on (node local, slot 0) with ordered data mode.
[ 5932.203028] OCFS2: ERROR (device loop1): ocfs2_validate_gd_self: Group descriptor #2583 has bad signature INODE01
[ 5932.203036] On-disk corruption discovered. Please run fsck.ocfs2 once the filesystem is unmounted.
[ 5932.203038] OCFS2: File system is now read-only.
[ 5932.203040] (repro_c59_cal,1657,2):ocfs2_search_chain:1941 ERROR: status = -30
[ 5932.203044] (repro_c59_cal,1657,2):ocfs2_search_chain:2064 ERROR: status = -30
[ 5932.203047] (repro_c59_cal,1657,2):ocfs2_claim_suballoc_bits:2151 ERROR: status = -30
[ 5932.203049] (repro_c59_cal,1657,2):ocfs2_claim_suballoc_bits:2204 ERROR: status = -30
[ 5932.203052] (repro_c59_cal,1657,2):ocfs2_claim_new_inode:2445 ERROR: status = -30
[ 5932.203054] (repro_c59_cal,1657,2):ocfs2_claim_new_inode:2460 ERROR: status = -30
[ 5932.203098] (repro_c59_cal,1657,2):ocfs2_mknod_locked:650 ERROR: status = -30
[ 5932.203100] (repro_c59_cal,1657,2):ocfs2_mknod:395 ERROR: status = -30
[ 5932.203122] (repro_c59_cal,1657,2):ocfs2_mknod:514 ERROR: status = -30
[ 5932.203125] (repro_c59_cal,1657,2):ocfs2_create:686 ERROR: status = -30
[ 5932.203498] (repro_c59_cal,1658,1):__ocfs2_journal_access:686 ERROR: giving me a buffer that's not uptodate!
[ 5932.203520] (repro_c59_cal,1658,1):__ocfs2_journal_access:687 ERROR: b_blocknr=2583, b_state=0x18
[ 5932.203836] (repro_c59_cal,1658,1):__ocfs2_journal_access:686 ERROR: giving me a buffer that's not uptodate!
[ 5932.203840] (repro_c59_cal,1658,1):__ocfs2_journal_access:687 ERROR: b_blocknr=2583, b_state=0x220018
[ 5932.203845] (repro_c59_cal,1658,1):__ocfs2_journal_access:686 ERROR: giving me a buffer that's not uptodate!
[ 5932.203848] (repro_c59_cal,1658,1):__ocfs2_journal_access:687 ERROR: b_blocknr=2583, b_state=0x220018
[ 5932.203865] (repro_c59_cal,1658,1):__ocfs2_journal_access:686 ERROR: giving me a buffer that's not uptodate!
[ 5932.203868] (repro_c59_cal,1658,1):__ocfs2_journal_access:687 ERROR: b_blocknr=2583, b_state=0x620018
[ ... 1025 additional identical __ocfs2_journal_access:686/687 lines omitted ... ]
[ 5932.431032] ------------[ cut here ]------------
[ 5932.431058] WARNING: fs/buffer.c:1001 at mark_buffer_dirty+0x201/0x270, CPU#2: jbd2/loop1-15/1656
[ 5937.163831] Modules linked in:
[ 5937.164718] CPU: 2 UID: 0 PID: 1656 Comm: jbd2/loop1-15 Not tainted 7.4.0-gf69035c81d74 #2 PREEMPT(full)
[ 5937.166877] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[ 5937.168798] RIP: 0010:mark_buffer_dirty+0x201/0x270
[ 5937.174107] RSP: 0018:ff1100010c11f980 EFLAGS: 00010246
[ 5937.175379] RAX: 0000000000000001 RBX: ff1100000e559480 RCX: ffffffff81b29fa5
[ 5937.177005] RDX: ffe21c0001cab291 RSI: 0000000000000008 RDI: ff1100000e559480
[ 5937.178699] RBP: ff110001004357b8 R08: 0000000000000000 R09: ffe21c0001cab290
[ 5937.180329] R10: ff1100000e559487 R11: 000005654069678a R12: 0000000000000001
[ 5937.181976] R13: ff1100010f7d0404 R14: ff110001004357c0 R15: ff1100010f7d0404
[ 5937.183582] FS:  0000000000000000(0000) GS:ff11000194f71000(0000) knlGS:0000000000000000
[ 5937.185576] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[ 5937.186870] CR2: 00007f79ecaf4000 CR3: 00000001057c5006 CR4: 0000000000771ef0
[ 5937.188535] PKRU: 55555554
[ 5937.189192] Call Trace:
[ 5937.189813]  <TASK>
[ 5937.190325]  __jbd2_journal_unfile_buffer (fs/jbd2/transaction.c:2142 (discriminator 2))
[ 5937.191538]  __jbd2_journal_refile_buffer (fs/jbd2/transaction.c:2636)
[ 5937.192782]  jbd2_journal_commit_transaction (fs/jbd2/commit.c:1067)
[ 5937.200011]  kjournald2 (fs/jbd2/journal.c:201 (discriminator 3))
[ 5937.207979]  kthread (kernel/kthread.c:436)
[ 5937.209719]  ret_from_fork (arch/x86/kernel/process.c:158)
[ 5937.214715]  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
[ 5937.215687]  </TASK>
[ 5937.216218] ---[ end trace 0000000000000000 ]---
[ 5937.218294] ocfs2: Unmounting device (7,1) on (node local)

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
