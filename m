Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796576573;
	b=OwxXTNlDHF2JTBlhUc2JmIBqC3woDVKLwcX+ktI/r6GVJus2CCOEygWdYJOhetn1grH6
	 em7jGoRM3QmECnjFmLgnpB29k4ls6glFgYV11JMtsLeEm5xTCCy9u6eUnjlLsZ7vtGIoV
	 C4L/f+s/POPkRsOsRQKXap526mbbgnxZ+n+eg9xXwshY9pW12aE2Z8l5Usff9XqbhprIn
	 zIcI6/y88VWGIhr7iZThiRne5/qUooz7MMRepcGqCR+bHqvURZcxkYYSMV9Zh7NQmWOma
	 4MGxoZIO5vnMh6GiM6iRuAlui3f/Tm/9AwYvaJVkFTu4bQI3XaK+ZppsgH7U2PyI3Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=++4qm+5N9ijHch0eIRJngAvcrT01wdZs+PkJvCnje94=;
	b=CrkkbxLEbhNdFBAfff9zfnD6OSaxqHJeiKURuIEyc3iTjKpyBF2rcX9IaW0TtXs8eaF3
	 git0k/muojU1F8HkmpXMXY0CJOj6RP7ZXtMowAFYa4KKkOutzr9ICfs70CAc3UzexmiYj
	 Ort4XLhtzGoMfl97LzqjCHwsL696YZaZiWpFsaUKnmxexQNE/xx1fX0mZEZvnDR6GzW7U
	 QWHoNUyiHrohzOyQpL+m9JyIIKmmIPqgfUm8TvFuhpFkA7ylH2a6obA5UqDyas9LkRdIq
	 Eg5H7FEtgpyjvx1JCaXYCLZETyNApkOf2O+XLdFGy/hJGpbko+DVuH89d1TULq4oFSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeKcb6kk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD32C606A31F
	for <ocfs2-devel@lists.linux.dev>; Sun,  6 Dec 2026 17:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD32C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeKcb6kk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so25816835e9.2
        for <ocfs2-devel@lists.linux.dev>; Sun, 06 Dec 2026 09:02:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796576571; cv=none;
        d=google.com; s=arc-20260327;
        b=bpy4uwydXyyFVj1qqEf9vCN7acT47Z4rCpxkroK6kDlqJQkDaKtWiJ4dyxoLEh3qjI
         wn/thwjSoSYHPYJB2W4VzoC9cjNf3xyQofnFHwyZwP8HPbPIX7vusYQ1V6OduEGYA7ma
         QmgUTkNVoMoScWlbLVhOpn8pi9L5J0ed1FOmNQ0T+Gn10h1dh+ScksT66cohHxPRw6tF
         QM5WW/jE+7fkiR6wDfoQxnEf2z/7acUPq0ujafMlJKBkcZSS1T/g6uA9sP9pQ0hopabm
         H6KySMWWhCG1ypoEyPVn2xZ6zT+ZVo/iMXH1/2chaWmixFVmD5zKOWUSR1kewnBfRsZg
         FwlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=++4qm+5N9ijHch0eIRJngAvcrT01wdZs+PkJvCnje94=;
        fh=muHN/+lknAEmbUItwfEKA8udxPRPhqP9BQDbNJFSihI=;
        b=kmkmOxCcFC/wjIjRYLVNmxnZwLES6goi3Sj+W7OsGsWLJTIglRnjltjGkQheC6D+vW
         Xvzxb9pNARU6cBhypPZG9/Gje9OH0MdkY4gC+/pYh/5/re3BX/bB6/tOyJqoV3++kdsV
         KxQ/OgeLJcssPL472nGNNee93ultGy1/MuYGNfUFGbBUxx5MlzC/FS+dmUpJL2y+Qyx1
         SUB77UQ/7HFApeCw/IEtOqo+iFNlc36m5GQTyUMKRIZ7Qn6d+R2eZO7zWd8Qxa1lbnBf
         xwawvE7su/JZqh0KIV6R2HtIaINA5sVmZ30rl3R6H6vUCOPLZE67XA/zvd7wVrnHT6hx
         PLRw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576571; x=1797181371; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=++4qm+5N9ijHch0eIRJngAvcrT01wdZs+PkJvCnje94=;
        b=eeKcb6kk21AQRLHfm2zfG10WLDzX1UgjwTtvxeMT6MUxbUIpqY/rKGK9FwSvwiKaBH
         3HQ3qkY6r716nKOyRH2hhkeUxbAZTXCztZur9aDN2EVfaaadJ7PYDCdxi5MjRT07VPJ6
         Ds+e58JHnIBQMLz6D3CNUb5eECToSz0R59BkT5iRov2Z6xYHNppaennabV6x+cPQvLSK
         m+502TD1RgzuDCkPQArt8AbqBnfQ1K0quKInlWaQwej7Q8fzPHfW3GKCCxnFXp5UrP49
         B9I531mXsweJsOHEhi89ZDx0tDJ8CSh8Qe8OGWa+PF055C3b/sTVZP5VJac0NP2mITPI
         0Q0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576571; x=1797181371;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++4qm+5N9ijHch0eIRJngAvcrT01wdZs+PkJvCnje94=;
        b=d4+iXCgu8KOdCfgBr1YDbv29cru11a7I8C4Gwwc75KAJnUvNvNSEPbp2e7OJ0+mZQH
         1k7clpLKyscNFu4HULimS/yQRNjUBL1rXZfT0CTqlfgr7z17cJ13y/bW5IEGGaNGRjOu
         aHLUE8y2weSMQ/lby6sp9zD2iKKwENsJpUC+YbWpghNcdXCehVQv5kk3pYTxC7HZ2tVV
         /MS7ssFZYBHtflgMJRs+kz4zxwDAkxIyWHg0QljL9ngUMOsv0ihyuizETA4VyP5pDRqe
         G4JhmgUvRQ3oF7ZfyFYvcszjo/x5FhfiWmaXvnA+Sx2DAI3TxAuVk9mnaB3AsrE1ByK3
         BNhw==
X-Gm-Message-State: APuU4Z+foWA2txdW8VZJ/91g5ggWVXD3k0ALwCgqGcZTdSWwED8pmjt4
	6BsT9gyXhnKPH8KlKg/vHWqXkk2mHwft8VNhPCsu6hTiLQ9X2D63iwBSKWp3B2Mp5mnljyTCHYb
	xU4lRPbyMgEKtuxkJVrUAfwaQDXnRwOFrvvTKnKYI6Jf9
X-Gm-Gg: AZFdTZczaw17pGE3rWzHtrf5GY7tuKR/BfD7Pa011sgbxPVLzk9eZWaRbGlNNj1dSwc
	us++gFMSy+P62VQIt5bNY41BonJ1zPCxeoz2Xj8g05SCtqobOGXtm7OtnC9Sx5ut/MB9ghcnu7U
	0TxfeHi+4STibxxgCMAI0K/ncvYsgP20N34OSw3TbwT9SVzYPdK9bgoPfr4FHOEAlJJgYfsL68U
	2Z1GpwvRLrz0+eHgOIqkmwuybf/Q4RFXIXFsPvLO3ZQgUSSSMNT0BNVsJXKng4JnPmMBkRuO0We
	G3xHDDUzS5g/a8Vd8P1r98SknHFvf7qjE9prVBPkGZK2qHrG6j8qu+pkKYNE7XM9d6g3nVd7EJe
	GJFMuiwTHJH2Gutuggts5fZ4ey7G5X7yBYbxXoJBOovKGeO7Ogdw6uwtoIXY=
X-Received: by 2002:a05:600c:4595:b0:4a1:e00b:a10b with SMTP id
 5b1f17b1804b1-4bbeb851335mr152690735e9.7.1796576570838; Sun, 06 Dec 2026
 09:02:50 -0800 (PST)
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Gilberto Ferreira <gilberto.nunes32@gmail.com>
Date: Sun, 6 Dec 2026 14:02:14 -0300
X-Gm-Features: Aa3M54rzvAPjKBfWMqZr0T2vAL9tOzewLyOvPz_k01qC0ZH_pamzXj1lUrbVaJI
Message-ID: <CAOKSTBsSXM=fxGOnH6hTmZYn5CS4DE40hJwdrrzNxr_pb+UGhQ@mail.gmail.com>
Subject: =?UTF-8?Q?OCFS2_with_QEMU_io=5Furing_on_Linux_7=2E3=2B_=E2=80=94_successfu?=
	=?UTF-8?Q?l_testing_with_DRBD_and_NVMe=2DoF?=
To: ocfs2-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello Nico and OCFS2 developers,

Following the recent discussions regarding OCFS2, QEMU, io_uring and
the removal of IOCB_NOWAIT support from the legacy direct I/O
implementation (commit 38273e7b153d), I would like to share some
independent test results from my laboratory.

I have been working with Proxmox VE since 2011 and am currently
developing a highly available software-defined storage solution called
KonnStor.

Previously, in my OCFS2-based virtualization environments, I had to
change the QEMU asynchronous I/O mode to threads to avoid I/O issues.

With Linux 7.3+, I have now successfully run virtual machines on OCFS2
using io_uring, without applying the experimental OCFS2 iomap patches.

Test environment
- Two Proxmox VE nodes.
- Two Debian Forky-based storage nodes.
- DRBD synchronous replication.
- Pacemaker and Corosync.
- Fencing infrastructure.
- NVMe over Fabrics (NVMe-oF).
- Shared OCFS2 filesystem.
- RAW virtual disk images.
- QEMU asynchronous I/O configured as io_uring.
- Linux 7.3 series kernel.
Initial workload test

A fio workload was executed for 180 seconds using a virtual machine
backed by a RAW image on OCFS2.

The results were:
Metric Result
Write operations 77,075
fsync operations 77,074
Write IOPS 428
Write bandwidth 1,713 KiB/s
Average write latency 1.145 ms
Average fsync latency 1.181 ms
P99 write latency 3.195 ms
P99 fsync latency 3.752 ms
Maximum write latency 99.742 ms
Maximum fsync latency 34.743 ms
Reported I/O errors 0The purpose of this workload was to evaluate
synchronous write behavior and stability rather than maximum storage
throughput.

High availability testing

I also performed an abrupt failure of one of the storage nodes
(STG200). No issues were observed during this initial test.

Additional testing is underway, including abrupt shutdown of a Proxmox
compute node and VM recovery through the Proxmox HA stack.

Initial observations
- QEMU io_uring is working with OCFS2 on Linux 7.3+ in my test environment.
- Switching to threads or native is no longer necessary in the tested
configuration.
- The experimental OCFS2 iomap patch series was not required to
achieve these results.
- The initial storage failure test was successful.
- Further testing is needed to validate long-term stability,
concurrent workloads, fencing and data integrity after repeated
failures.
These results appear consistent with Nico's findings regarding the
legacy direct I/O implementation and IOCB_NOWAIT.

My storage architecture differs from the previously reported
TrueNAS/iSCSI/dm-multipath environment, particularly because it uses
DRBD synchronous replication and NVMe-oF.

I am also following the ongoing OCFS2 iomap development with great
interest. Once the implementation becomes available, I intend to
compare its performance and behavior against the current stable kernel
under virtualization and storage failover workloads.

Thank you all for your continued work on OCFS2.

I would be happy to contribute further testing results, particularly
involving Proxmox VE, DRBD, NVMe-oF and highly available shared
storage.

Best regards,

Gilberto Nunes Ferreira
+55 (47) 99676-7530 - Whatsapp / Telegram
+55 (47) 98471-6879 - Whatsapp / Telegram
