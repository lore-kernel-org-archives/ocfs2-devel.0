Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240261;
	b=KkX/qFMFAR5rIkzEnzDbjaRpSTRHSL/TEo7z4UqC2uOvPBxqqAIY64pZikPg3iMB7Og3
	 Ps/M6gYbHKotpnybo+bpImmbBTZ1uBjPKy0EMO2PWaiemSEP31ZSl8WzxKw7K1jY+yMWA
	 oteHgaiVA7GbIxmyJcwK6a73iVatH83QdSosbMb/4i50JPJTDprT8y6IIxoQkagFcmEZ2
	 5ObecXInZBrjisUnR6gITgXaxxy8OWOUn9/qe1kxIzmRJ2xBC49UFXpwoYMYi0iAO+kJO
	 fzQS8cwDUAstwiVW6n8A5AAGx7rw+yAso0ALGTaC7oejEOBBi7DNSENCH9n1dxazjAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240261;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TNWJkqbMWzBnk/OODCbrk/72frTUH/9RDAZ+nQXJTS8=;
	b=CqWMZK8iqPwmAICJyuZB5PSqq19hJaQXxt+o10OBDQejRUUIZDsdNo2WAUsurmpC5LHR
	 DDkuOitLk+UibuskmquNU89FmS8d7APPUkrOveko7oGC3qnasSaEi+qKYiWAM8XHnzvm7
	 gyBv7Il8vJojXkgFGCDUOPAu8jUm45683/6E6Qj/CHnOY0n87gKPdU6rMC1e88r3Nu0Sd
	 x1KJMOIlU5WJTnHYq/gy/vHEwv4r2RrGOc68/SpzPCmY/wAEDsYBwsT/1iFDyGaIEVHp7
	 8/QchMeUQ6RrwmOXTQpHtsKKRNq/XrqE4hcL9+DGXnnp5MEfj5MOXzqIpWIfDugvGPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=Fb+451Ou;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D56606A32C
	for <ocfs2-devel@lists.linux.dev>; Wed,  2 Dec 2026 19:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D56606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=Fb+451Ou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796240256; x=1796499456;
	bh=TNWJkqbMWzBnk/OODCbrk/72frTUH/9RDAZ+nQXJTS8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Fb+451Oud8BWpRLp+rvtcYQrdwHqcTz3cnWyNFEa8anJgsJxDzilBsfcAVOU5R0Um
	 BZwycXeL5LY8g80GZOf8VWXogSlThj4zWuvauDe62rBdlgaEi+kd4rHQC1ialgIj5o
	 56w1rd4UyFL5GVVFYjYcQOe7X+RPx0AkOd63ye89SmYNvhh5pP8JlUK86nngsMo8QU
	 4e4avjagv54e2c39ggvbMrjy6csxyzWmsSd5oBCs/BhiDe6ASeWVMLw7zUoFiVTZp+
	 fvifICT4dUEQvh0u7ttBhxiN9gCIR6bMDtv9QJmA6QkQm3yB+PwOi80S34sYQj77Lo
	 Mfb29aC7O3XUA==
Date: Wed, 02 Dec 2026 19:37:32 +0000
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
From: Nico Schmidt <nico.schmidt@pegaprox.com>
Cc: "hch@lst.de" <hch@lst.de>, "axboe@kernel.dk" <axboe@kernel.dk>, "joseph.qi@linux.alibaba.com" <joseph.qi@linux.alibaba.com>, "heming.zhao@suse.com" <heming.zhao@suse.com>, "ocfs2-devel@lists.linux.dev" <ocfs2-devel@lists.linux.dev>
Subject: Request: 38273e7b153d ("direct-io: remove IOCB_NOWAIT support") for 6.1, 6.6, 6.12 and 6.18
Message-ID: <a6_KAB8dr0nt5Rr12p7PC4oQGAoMGRbPSMJtzv8LX1g0lNo9wUL4uPv_6TIcs6K3-Rwu494KFDwYk9kSlrd0eNrSmnrfr83BPAsX4hUBoww=@pegaprox.com>
Feedback-ID: 208290179:user:proton
X-Pm-Message-ID: c2ab6fdc979ca4bd60335193dc7db1d25c703e29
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

Hi,

please consider 38273e7b153d ("direct-io: remove IOCB_NOWAIT support")
for the 6.1, 6.6, 6.12 and 6.18 trees. It went into 7.1 as a dead code
removal, but it also fixes a real bug: O_DIRECT writes through io_uring
fail with EIO on ocfs2 when the device is dm-multipath.

How it happens on the trees above:
- ocfs2_file_open() sets FMODE_NOWAIT, so io_uring first issues each
  write with IOCB_NOWAIT.
- ocfs2 uses the legacy fs/direct-io.c, which sets REQ_NOWAIT on write
  bios when IOCB_NOWAIT is set.
- dm-multipath does not support REQ_NOWAIT, so submit_bio_noacct() ends
  the bio with BLK_STS_NOTSUPP.
- dio_bio_complete() maps every status except BLK_STS_AGAIN to -EIO, so
  the write fails with EIO ("ocfs2_dio_end_io ... Direct IO failed,
  bytes =3D -5") instead of returning -EAGAIN for io_uring to retry.

Writes that need new clusters return -EAGAIN earlier in ocfs2 and are
fine; writes into already allocated space fail. In practice this hits
QEMU guests whose qcow2 images sit on ocfs2 over multipath with
aio=3Dio_uring, which Proxmox VE uses by default for directory storages.
The guest sees write errors and remounts read-only. A plain SCSI path
supports REQ_NOWAIT and is not affected.

The commit message says that no filesystem using the legacy direct I/O
code sets FMODE_NOWAIT; ocfs2 does (since 4.17), which is how the
removal fixed this.

Reproducer, any ocfs2 volume (cluster or local mode) on a dm-multipath
map:

  fio --name=3Dt --filename=3D/mnt/ocfs2/f --ioengine=3Dio_uring --direct=
=3D1 \
      --rw=3Dwrite --bs=3D64k --size=3D64m --iodepth=3D1 --fallocate=3Dnone

fails with EIO at offset 65536. With --force_async=3D1, or with libaio
or pvsync2, it passes.

Tested on a two-path iSCSI LUN with dm-multipath:
- Proxmox VE kernel 7.0.14 (7.0 based): fails
- next-20261127 (contains the commit): passes
- 6.18.66: fails (qemu-io growing a qcow2 with aio=3Dio_uring, cluster
  and local mode, and the fio run above)
- 6.18.66 + 38273e7b153d: passes, same runs; libaio, pvsync2 and
  RWF_NOWAIT behave as before (RWF_NOWAIT still gets EAGAIN)

The commit applies cleanly to 6.1.y, 6.6.y, 6.12.y and 6.18.y.

The testing and the analysis were done with the help of an AI coding
assistant (Claude); I reviewed the analysis and checked the results
myself.

Regards,
Nico Schmidt
