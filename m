Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239615;
	b=5ALEjtwEzfkoPkjCTCj9IoT4jnbmCbV5qjwGP4BUMxTtuwP0ZhXJFprnJTof8ripRLbq
	 SXITh9cY2cEc631jnTnxw8y63bY/aatqbm/7YLfFzmBy2QCSZYr2IIQFbNRkASkCezuzB
	 /MvKotO3lHGtf1f2zV6OoEG+YYd7nI3NkgBXkInd+LSs3luEg7BH4jsN37plDQ/4abR3c
	 8JL+9zZLm5jWu8t1Ci+pryxsVFnd+9nqC6Iw434tgbr9GpvuIGdr3fJAGakTKssBmjmRA
	 aANRhyxsr8L636jpe+UFrt1PRUB0rGIuN/HC/0HEohlP1uZZqkc/Si9OVuo68P06O7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239615;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4zZdHq1UT7CkUH1CDIQt9QZhZzmQO/ygjy3B4eGMHJw=;
	b=tXAcR3FsIO+QcN9gG/Ag/uSMFkZoayQ/bZC93rz6KePQalQKen9M3Khsc3IqkNywimSP
	 FlaiIUysXhpmYXn9zQwXzLu1/5XKe9IZy8EXPEOyCnJsHsVZrv9ANjFHa4xsRtvXoelkK
	 sxUcZl7qFB74jY1IWsxhRLM0YxGOjdW/mV40BhRDrkTqHNyauyqfaY3pQHK0yqmzxXubQ
	 r1piwN2nuKTV+WT7Oy5hJHDoJTa8Kn8Ld4+o1/M3cIDL2K1ZxlLw1MxGuJMu281X8/u64
	 GGMa818JDZamOnYq+8T+/x4GOhoG32ju6n2CEubIK+xl7Rt3jpqsdDjJ3fKqkIRTMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=ME+XSvEu;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ACA606A322
	for <ocfs2-devel@lists.linux.dev>; Wed,  2 Dec 2026 19:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2ACA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=ME+XSvEu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796239609; x=1796498809;
	bh=4zZdHq1UT7CkUH1CDIQt9QZhZzmQO/ygjy3B4eGMHJw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ME+XSvEukvXa74BGmA02nJrq7jgJ0fUwZcb3N6w3x0+ov6dA2IL7hcFmhSw7a62bk
	 9lqrrqEmDhVlKhUh4XumBO7wFhxnZpngqaN4QNrhokCJRwmHW9XMAYyP+pK8FKZvia
	 jgW1i4zLQtNLKqZKQa7CB/SCV1dAQ4FQ/RktrlUVszuSy+p0CzF4hTWwf5amIIu6W1
	 GZq0dW3bLkujBugXFM12rKupvNQtQrs4nQfrcZ9P8QCKpf8Wk305q1ZroDYX2vue3K
	 S4oMJcciYvVjP0pODnDNgEIE8HtVfMO6rLfv8A5/Acv8+d+JA9Kf0ifHVgRev7GXg4
	 4gst7q6Y83Z1Q==
Date: Wed, 02 Dec 2026 19:26:39 +0000
To: "joseph.qi@linux.alibaba.com" <joseph.qi@linux.alibaba.com>
From: Nico Schmidt <nico.schmidt@pegaprox.com>
Cc: "akpm@linux-foundation.org" <akpm@linux-foundation.org>, "hch@lst.de" <hch@lst.de>, "heming.zhao@suse.com" <heming.zhao@suse.com>, "jlbec@evilplan.org" <jlbec@evilplan.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "mark@fasheh.com" <mark@fasheh.com>, "ocfs2-devel@lists.linux.dev" <ocfs2-devel@lists.linux.dev>
Subject: Re: [RFC PATCH v14 00/10] migrate ocfs2 DIO from buffer_head to iomap
Message-ID: <XvWUYQJNxCY7Tr8fJbQxT7oIAti_xMh1UlG85gH5_Yt9z70Lu21lVvsFdYSlQRgseote3jTXPnFgxH_m-9IC7Q-uznbqUjd570dn5FGdOR8=@pegaprox.com>
Feedback-ID: 208290179:user:proton
X-Pm-Message-ID: 14ad8f2917ecbbe3c45e7497b39603552d2a6a14
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Joseph,

thanks for the quick answer. As offered, I ran v14 on our multipath SAN
lab. In short: no data errors, the two-node and crash runs passed, and
one small issue with error logging on misaligned reads (below).

Setup:
- next-20261127, with and without v14, x86_64, Debian 13 userspace,
  the nodes are KVM guests
- one TrueNAS iSCSI LUN (100 GiB, 512 byte logical blocks) over two
  paths, dm-multipath with two path groups
- mkfs.ocfs2 -b 4K -C 1M -T vmstore -N 4, o2cb, local heartbeat
- the second node ran a 7.0 distribution kernel (Proxmox 7.0.6), so the
  domain had the old and the new DIO path side by side

Results:
1. One node, base and v14: qemu-io growing a qcow2 with aio=3Dio_uring,
   native and threads; fio O_DIRECT extending writes with io_uring at
   iodepth 1 and 16, libaio and pvsync2; RWF_NOWAIT; local mode; ext4
   on the same map as a control. No errors on either kernel.
2. Two nodes writing at the same time (v14 with io_uring, 7.0 with
   libaio): per node a 1 GiB extending sequential file and 512 MiB of
   random writes into its own half of one shared sparse file, 64k
   blocks, crc32c verify. Then each node verified the data of the
   other with the page cache dropped. No errors.
3. Crash: SysRq-b on the v14 node while both were writing. The other
   node evicted it after the idle timeout, became recovery master and
   replayed slot 0. Its verified writer saw no error; the longest
   single write took 12.5 s.

The issue: ocfs2_dio_end_io_r_pr() logs every error it gets, and with
iomap an O_DIRECT read into a misaligned user buffer, which correctly
fails with EINVAL, now reaches it:

  (qemu-io,6254,1):ocfs2_dio_end_io_r_pr:3980 ERROR: Direct IO failed, byte=
s =3D 0 errno:-22

Reproducer: preadv() of 4096 bytes at offset 0 on an O_DIRECT fd, into
a buffer at a page address + 1. A misaligned length (1 byte) does not
log, an aligned read does not log. QEMU probes the buffer alignment
exactly like this when it opens an image with cache.direct=3Don
(raw_probe_alignment() in block/file-posix.c), so with v14 every VM
start on OCFS2 logs this line. The buffer_head path returned the EINVAL
without logging. Maybe leave -EINVAL out there, or do not log on the
read side at all, as ext4 and xfs do. I did not test the same on the
write side.

Tested-by: Nico Schmidt <nico.schmidt@pegaprox.com>

About the io_uring EIO from my first mail: it is not in the DIO code
this series replaces, and it is fixed in mainline since 7.1. Up to 7.0,
fs/direct-io.c set REQ_NOWAIT on write bios for IOCB_NOWAIT. ocfs2 sets
FMODE_NOWAIT, so io_uring tries each write nonblocking first, and
dm-multipath does not support REQ_NOWAIT: submit_bio_noacct() ends the
bio with BLK_STS_NOTSUPP, dio_bio_complete() turns that into -EIO, and
io_uring gets no -EAGAIN to retry with. Christoph's 38273e7b153d
("direct-io: remove IOCB_NOWAIT support") removed that code, with the
note that no filesystem on the legacy path sets FMODE_NOWAIT; ocfs2
does. The commit has no stable tag, so 6.1 to 6.18 still fail. I will
ask stable for it in a separate mail, with you on Cc.

The testing and the analysis were done with the help of an AI coding
assistant (Claude); I went through the results.

Best regards,
Nico
