Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646122;
	b=dVFthVbmEruZI0NQ7DYnNi6TRihynp/tdNvItEouj49rLo+k/z2XNq0XzqIZtxridWNY
	 ktxfvzHwtbVQ8n8xSqhv8F2fVt2JHC0UZMKVdX7pBC8Xa43AerrpJJ3dNxBN6MjXg+zhq
	 NxP/i1RpndrW71PaW/snbx8x7DLDGYi7LCaNKJNtT6NkG/I+s06dsk7wVjRzOebV/Hmox
	 yvkfUlhetgJlXuyNnHb2Yni4tq7vGUCyIUFkjb8zKzo1N0DD0LO1JM/aiDs99gGYv2Vxb
	 rCzcso4YcSaLbs0x5UPinX3mz6W9pyA7HOUXG/SDgvdijVtM+I42g2gde21Hprmtxyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AIZzsHjXL1JE+Ukqli022WZWB9QmWSZkiComD9+cR/c=;
	b=BjupESe3rsWMzbOXLciGk1kpcUaynA3lAs8tSb40Pql9/FjUaPxqjFyvjrYGpf8hp/Ep
	 zCpoNLYuqhT2ZaaBlmySunCfRzx1LHkD6NU3GXHa43NzNOBOsyVSP4tTjTAzg6JRn6FH6
	 TLydY0KszKotr4XpZ7l3F28FoViq1WLNOTzV8X/l8hIyWIvHUSQY3EadUPw3lF5qFMlR1
	 blNVKYga0FKTBhJaZ8OvwguDHC+7c+TlvL6sxYJuc7NUgk8wzZ72PSCp3YHYttD4RdYi9
	 DTcH5QbzjtQ341CcN1TYiDREny/ntHzPcWN49JnP+Vy1kbkjXxejfk/cq4D+UGqbIiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwI2jyTk;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D0F606A683
	for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 15:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D0F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwI2jyTk
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3bcb3fd35bcso1547863a91.0
        for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 07:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646122; x=1799250922; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIZzsHjXL1JE+Ukqli022WZWB9QmWSZkiComD9+cR/c=;
        b=gwI2jyTkiH0Nctd5Ogqqt3msu0yTB3eMly33t+8LSfWt3jVX3uW4kSaFszxtsQwbrt
         IlEYUl1ESbzloirMp8Xcr6Hn74H8WMQNMW8rt0NZVJWVsUEg8tjavW8l2K5+7ZewDr1L
         OdQHNR9Z69yd6Lk0aIiNQiHFrY+alwKQsQ1YONCuJQQ4HhD4rKIw47RucBNuLAVdbIl5
         AAxI2Xo6u/i9JnGMmLN8SvcJujDy/mwrSoptaTiYlGPKt+DZMiUILtHNt+CIkzGxYz8Z
         bymhobOq3VE2+/ti6bFy3RExMN91P1X67ahSUnrqpPWKwVUZUay1XzeBDzebV32bhkKV
         K4cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646122; x=1799250922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIZzsHjXL1JE+Ukqli022WZWB9QmWSZkiComD9+cR/c=;
        b=kDMcI0EZMcBAD1WohnPmIHFldXnacMCOhgu92Hh0dDqvfhGS4q2k8tHiR6wQR4X/Aq
         NT+LsV4W0LFtLlc+XxvJ/QR1jR5btcpOTk/fIXFLgxxUJqzGD+KR1u0sjP2w/6JXoNku
         w0R3JS24cWfEtO/LOAjtgLapYHsxl8HY32haOIfQBMeVvIzEJ51xcH3BPDjT8bzHW/J4
         BolFXn/nAtFg+NY4FYax5pp4nSRltxVvbZJPRd/PJ9nOFGuGtksRuPuhp/qb8DOOzbI3
         J8pL5eEWuqapIM4TbwH0CUmlOmObNT2Bgf2t+rsHuyQFlyfKDfUXVDtdfYn07hgp6oq4
         yBWQ==
X-Gm-Message-State: AB4q+uFMnHLPNNPJlSsU4MOCGsh4Sy4887YWBN7Qc6WPKUCwR3i8iBOV
	Glf+9Y5Uq6I7pMJVc8cVj4CHyOGhUWiS/o3c/2VdTjzYcJm3yhyHEU+Ez3gHN3yFnIxfr84t
X-Gm-Gg: AZFdTZdEqzE2es0A1qIucYM6ymJ+XXp2FsMmuUxZcVr/Pn3zX3o0WQ7y4/0PE7+9Tbs
	IzbZ+NSeYpjP2YFUA4egq7ypW8DEl/3cRxQFCMQahbrBO7JZov6aMX0j6COMqRDHyPKf8PNvLZ/
	b64OjZJDS7Xdcu8cicQQyqbCRFxphUdR73oBz7BdtcLUmGwfqUE0J6dnojhl3cSveDLiXAIDfjj
	I98R7jC3CyW84TRYk9i6H1JGE/cEtsygtLWCqlqcmAkxEEupuPYVtEmMgDIgTFRl+dPwwA4zwtu
	9KCxoEmC3ajiHPtEC9F3pMU4Dijh7gTBlX+sYqmw+wREVRooQunCEj/4QiVCAkbb3GrlMQ+6kl4
	wniwZ3IUhjjs48+OohC9fQGw/PZq7qhUQxVcvZC6fpoCjXM1HODgNo8jsPkP+Vch82mHI+ZcNvD
	8xM+/b4lkoIJtRbN8sZ3qLb+6oOvgNkMl49eKLXj94Svr1r9oV+RxmDvH8o2eAA+lco3ivlOwV8
	yK7QjiSVKiixSZvOM9D0IIvCD41R/qg4ljkin9mf+XTQhUrQEIJTe94GZNwtvXWoXo6MSD0erYl
	pq0LHUXEoGF40fZQi96qaeDZUHUck7Z2KIl2wj6W12wgAlol86MlW+vq5zeFRIO9GNz2Xb8dB1O
	pw6Ozg5M5nNtsR/kzFw5m7ftj/ew5oGZBg6zO5LygWufkPwYPlA3Z+ZmhdCghY+pCsxeXBG0M2+
	eARxmTUZqLe4xnj1LM2UdRl8Yw+Uza
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr14524334a91.30.1798646121080;
        Wed, 30 Dec 2026 07:55:21 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm55615192a91.17.2026.12.30.07.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:55:20 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] ocfs2: BUG_ON in ocfs2_claim_suballoc_bits() due to missing ctxt->set_abort checks in indexed xattr paths
Date: Wed, 30 Dec 2026 23:55:12 +0800
Message-Id: <20261230155512.2852332-1-cucdylandeng@gmail.com>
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
kernel BUG in ocfs2_claim_suballoc_bits() (fs/ocfs2/suballoc.c:2084),
and verified it on unmodified mainline Linux 7.4.0-gf69035c81d74
(zero fault injection, clean mkfs.ocfs2 image, single-threaded, Not
tainted; also observed on linux-next 7.4.0-rc6-next-20261211).

Root Cause
----------
In fs/ocfs2/xattr.c, when growing an external xattr value fails in
ocfs2_xa_prepare_entry() (lines 2555-2561), it sets ctxt->set_abort = 1,
calls ocfs2_xa_cleanup_value_truncate() to remove the incomplete entry,
and propagates the error (such as -ENOSPC) back to its callers:

  rc = ocfs2_xa_value_truncate(loc, xi->xi_value_len, ctxt);
  if (rc < 0) {
          ctxt->set_abort = 1;
          ocfs2_xa_cleanup_value_truncate(loc, "growing",
                                          orig_clusters);
          ...
  }

Both ocfs2_xattr_block_set() (line 3376) and __ocfs2_xattr_set_handle()
(line 3776) check ctxt->set_abort before treating -ENOSPC as a layout
space shortage and retrying. However, the indexed xattr bucket helpers
omit this check:

1. ocfs2_xattr_set_entry_bucket() (fs/ocfs2/xattr.c:6134-6142) checks
   only `if (ret != -ENOSPC)` after the first ocfs2_xa_set().
2. ocfs2_xattr_set_entry_index_block() (fs/ocfs2/xattr.c:6214-6220)
   likewise checks only `if (ret != -ENOSPC)` after
   ocfs2_xattr_set_entry_bucket().

When an external xattr value allocation partially consumes ctxt->data_ac
and then hits -ENOSPC (for example, when ocfs2_reserve_clusters()
triggers ocfs2_try_to_free_truncate_log(), leaving freshly freed
clusters visible in global_bitmap but still busy in jbd2
b_committed_data), the sequence is:

1. ocfs2_xattr_set() reserves 6 clusters in ctxt->data_ac (4 for a
   16 KiB user.big value with 4 KiB clusters, plus 2 for bucket
   extension on an indexed xattr tree).
2. The first ocfs2_xa_set() -> ocfs2_xattr_extend_allocation(4) claims
   the 3 truly allocatable clusters (ac_bits_given becomes 3) and then
   returns -ENOSPC because the remaining freed clusters are still busy
   in b_committed_data.
3. ocfs2_xa_prepare_entry() sets ctxt->set_abort = 1, logs
   "Leaking 3 clusters and removing the entry", and returns -ENOSPC.
4. ocfs2_xattr_set_entry_bucket() ignores ctxt->set_abort, runs
   ocfs2_defrag_xattr_bucket(), and calls ocfs2_xa_set() a second time
   at line 6175 with the same partially consumed ctxt->data_ac.
5. The second allocation requests bits_wanted = 4 while only
   (ac_bits_wanted - ac_bits_given) = 6 - 3 = 3 bits remain, triggering
   BUG_ON(bits_wanted > (ac->ac_bits_wanted - ac->ac_bits_given)) at
   fs/ocfs2/suballoc.c:2084.

Note: even if defragmentation did not retry,
ocfs2_xattr_set_entry_index_block() at line 6217 would also ignore
ctxt->set_abort and attempt ocfs2_add_new_xattr_bucket() followed by a
second ocfs2_xattr_set_entry_bucket() call. (Also, if the first
ocfs2_xa_set() consumed all 6 bits or returned -ENOSPC with
ac_bits_given >= ac_bits_wanted, line 2083 would hit similarly.)

Suggested Fix Direction
-----------------------
Check ctxt->set_abort alongside -ENOSPC in both indexed xattr helpers,
matching ocfs2_xattr_block_set() (line 3376) and
__ocfs2_xattr_set_handle() (line 3776):

- In ocfs2_xattr_set_entry_bucket() (fs/ocfs2/xattr.c:6139):
    if (ret != -ENOSPC || ctxt->set_abort) {
- In ocfs2_xattr_set_entry_index_block() (fs/ocfs2/xattr.c:6217):
    if (ret != -ENOSPC || ctxt->set_abort) {

Also check whether the post-retry path in ocfs2_xattr_set_entry_bucket()
(lines 6175-6180) and ocfs2_xattr_set_entry_index_block() (line 6261)
can propagate ctxt->set_abort safely (returning -ENOSPC directly once
ctxt->set_abort is checked at lines 6139 and 6217 prevents entering the
bucket-split retry).

Reproducer (zero fault injection)
---------------------------------
1. Create a clean 32 MiB OCFS2 image:
   truncate -s 32M c57.img
   mkfs.ocfs2 -F -b 4096 -C 4096 -N 1 -J size=4M -M local --fs-features=local,xattr c57.img

2. Compile and run as root (inside a disposable VM):
   gcc -O2 -Wall -o repro_c57 repro_ocfs2_xattr_set_abort_bug.c
   DEV=$(losetup --find --show c57.img)
   ./repro_c57 "$DEV" /mnt/ocfs2_c57

repro_ocfs2_xattr_set_abort_bug.c:
---
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/xattr.h>
#include <unistd.h>

static void die(const char *msg)
{
	perror(msg);
	exit(1);
}

static void write_clusters(const char *path, int clusters, size_t csize)
{
	int fd = open(path, O_CREAT | O_TRUNC | O_WRONLY, 0644);
	char *buf;
	int i;

	if (fd < 0)
		die(path);
	buf = malloc(csize);
	if (!buf)
		die("malloc");
	memset(buf, 0x41, csize);
	for (i = 0; i < clusters; i++) {
		ssize_t n = write(fd, buf, csize);
		if (n != (ssize_t)csize) {
			free(buf);
			close(fd);
			die("write_clusters");
		}
	}
	free(buf);
	if (fsync(fd) < 0)
		die("fsync");
	close(fd);
}

int main(int argc, char **argv)
{
	const char *dev = (argc > 1) ? argv[1] : "/dev/loop0";
	const char *mnt = (argc > 2) ? argv[2] : "/mnt/ocfs2_c57";
	const char *opts = "heartbeat=none,localalloc=0";
	const size_t csize = 4096;
	char target[256], freeme[256], fill[256];
	char name[64], val[64], big[4 * 4096];
	char *zbuf;
	int fd, i, ret;
	off_t fill_sz = 0;

	if (mkdir(mnt, 0755) < 0 && errno != EEXIST)
		die("mkdir mnt");
	if (mount(dev, mnt, "ocfs2", 0, opts) < 0)
		die("mount 1");

	snprintf(target, sizeof(target), "%s/target", mnt);
	snprintf(freeme, sizeof(freeme), "%s/freeme", mnt);
	snprintf(fill, sizeof(fill), "%s/fill", mnt);

	fd = open(target, O_CREAT | O_TRUNC | O_RDWR, 0644);
	if (fd < 0)
		die("open target");
	close(fd);

	memset(val, 'v', sizeof(val));
	for (i = 0; i < 160; i++) {
		snprintf(name, sizeof(name), "user.k%04d", i);
		if (setxattr(target, name, val, 32, 0) < 0) {
			fprintf(stderr, "setxattr %s failed: %s\n",
				name, strerror(errno));
			if (i < 40)
				return 1;
			break;
		}
	}
	printf("Added %d small xattrs to %s\n", i, target);

	write_clusters(freeme, 8, csize);

	fd = open(fill, O_CREAT | O_TRUNC | O_WRONLY, 0644);
	if (fd < 0)
		die("open fill");
	zbuf = malloc(csize);
	if (!zbuf)
		die("malloc");
	memset(zbuf, 0x42, csize);
	while (1) {
		ssize_t n = write(fd, zbuf, csize);
		if (n == (ssize_t)csize) {
			fill_sz += csize;
			continue;
		}
		if (n < 0 && errno == ENOSPC)
			break;
		if (n > 0) {
			fill_sz += n;
			break;
		}
		die("write fill");
	}
	free(zbuf);
	printf("Filled %lld bytes (%lld clusters)\n",
	       (long long)fill_sz, (long long)(fill_sz / (off_t)csize));

	if (fill_sz < 4 * (off_t)csize) {
		fprintf(stderr, "fill too small\n");
		return 1;
	}
	if (ftruncate(fd, fill_sz - 3 * (off_t)csize) < 0)
		die("ftruncate fill");
	close(fd);

	if (umount(mnt) < 0)
		die("umount");
	if (mount(dev, mnt, "ocfs2", 0, opts) < 0)
		die("mount 2");

	if (unlink(freeme) < 0)
		die("unlink freeme");

	memset(big, 'B', sizeof(big));
	ret = setxattr(target, "user.big", big, sizeof(big), 0);
	printf("setxattr user.big returned %d (errno=%d: %s)\n",
	       ret, errno, strerror(errno));
	return 0;
}
---

Decoded Dmesg (unmodified mainline 7.4.0-gf69035c81d74, Not tainted)
--------------------------------------------------------------------
[   44.151348] ocfs2: Mounting device (7,0) on (node local, slot 0) with ordered data mode.
[   44.154014] (repro_c57,393,2):ocfs2_xa_cleanup_value_truncate:2386 ERROR: Unable to allocate an external value for xattr big safely.  Leaking 3 clusters and removing the entry
[   44.154376] ------------[ cut here ]------------
[   44.154380] kernel BUG at fs/ocfs2/suballoc.c:2084!
[   44.154460] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[   44.155205] CPU: 2 UID: 0 PID: 393 Comm: repro_c57 Not tainted 7.4.0-gf69035c81d74 #2 PREEMPT(full)
[   44.155205] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   44.155205] RIP: 0010:ocfs2_claim_suballoc_bits (fs/ocfs2/suballoc.c:2084 (discriminator 1))
[   44.155205] RSP: 0018:ff110001098ee900 EFLAGS: 00010297
[   44.155205] RAX: 0000000000000003 RBX: 0000000000000003 RCX: 0000000000000001
[   44.155205] RDX: 0000000000000000 RSI: ff11000107aecd10 RDI: ff1100010b8c9714
[   44.155205] RBP: 1fe220002131dd50 R08: ff110001098eead0 R09: 0000000000000000
[   44.155205] R10: ff1100010b8c9718 R11: ff11000107aecd10 R12: ff1100010b8c9700
[   44.155205] R13: 0000000000000004 R14: ff110001098eebf0 R15: ff1100010c74c000
[   44.155205] Call Trace:
[   44.155205]  <TASK>
[   44.155205]  __ocfs2_claim_clusters (fs/ocfs2/suballoc.c:2568)
[   44.155205]  ocfs2_add_clusters_in_btree (fs/ocfs2/alloc.c:4873)
[   44.155205]  ocfs2_xattr_value_truncate (fs/ocfs2/xattr.c:864 fs/ocfs2/xattr.c:1007)
[   44.155205]  ocfs2_xa_value_truncate (fs/ocfs2/xattr.c:2298)
[   44.155205]  ocfs2_xa_set (fs/ocfs2/xattr.c:2557 fs/ocfs2/xattr.c:2635)
[   44.155205]  ocfs2_xattr_set_entry_bucket (fs/ocfs2/xattr.c:6175)
[   44.155205]  ocfs2_xattr_set_entry_index_block (fs/ocfs2/xattr.c:6214)
[   44.155205]  ocfs2_xattr_block_set (fs/ocfs2/xattr.c:3386)
[   44.155205]  __ocfs2_xattr_set_handle (fs/ocfs2/xattr.c:3810)
[   44.155205]  ocfs2_xattr_set (fs/ocfs2/xattr.c:4100)
[   44.155205]  __vfs_setxattr (fs/xattr.c:245)
[   44.155205]  __vfs_setxattr_noperm (fs/xattr.c:279)
[   44.155205]  vfs_setxattr (fs/xattr.c:366)
[   44.155205]  filename_setxattr (fs/xattr.c:726)
[   44.155205]  path_setxattrat (fs/xattr.c:770)
[   44.155205]  __x64_sys_setxattr (fs/xattr.c:804 fs/xattr.c:800 fs/xattr.c:800)
[   44.155205]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   44.155205]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   44.155205]  </TASK>
[   44.155205] ---[ end trace 0000000000000000 ]---
[   44.355062] Kernel panic - not syncing: Fatal exception

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
